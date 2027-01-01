import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:camera/camera.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/loader.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

/// Films a video snap in the app's own camera, so every phone gets the same
/// thing: tap to record, a 15-second countdown, and it stops by itself at
/// the limit (a phone's own camera app may ignore the limit and show no
/// countdown). Pops with the video's path, or null.
class SnapCamera extends StatefulWidget {
  const SnapCamera({super.key});

  static Future<String?> open(BuildContext context) =>
      Navigator.of(context).push<String>(MaterialPageRoute(fullscreenDialog: true, builder: (_) => const SnapCamera()));

  @override
  State<SnapCamera> createState() => _SnapCameraState();
}

class _SnapCameraState extends State<SnapCamera> with WidgetsBindingObserver {
  static const _limit = Duration(seconds: ChatMessage.maxVideoSeconds);

  List<CameraDescription> _cameras = const [];
  int _index = 0;
  CameraController? _camera;
  String? _error;

  /// The error is a permission the user has to turn on in Settings.
  bool _needsSettings = false;

  bool _recording = false;

  /// Tapped record and the camera is getting ready (can take a second or
  /// two): the button already shows it, and back means "never mind".
  bool _starting = false;
  bool _cancelStart = false;

  bool get _busy => _starting || _recording;

  /// A camera is being opened (asking for permission sends the app to the
  /// background and back, which mustn't open a second one).
  bool _opening = false;
  bool _stopping = false;
  final _clock = Stopwatch();
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_start());
  }

  Future<void> _start() async {
    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        if (mounted) setState(() => _error = context.l10n.snapNoCamera);
        return;
      }
      // The back camera first, like a camera app.
      final back = _cameras.indexWhere((c) => c.lensDirection == CameraLensDirection.back);
      _index = back < 0 ? 0 : back;
      await _open();
    } on CameraException catch (e) {
      _failed(e);
    }
  }

  Future<void> _open() async {
    if (_opening) return;
    _opening = true;
    try {
      await _openNow();
    } finally {
      _opening = false;
    }
  }

  Future<void> _openNow() async {
    final old = _camera;
    _camera = null;
    if (mounted) setState(() {});
    await old?.dispose();
    final camera = CameraController(_cameras[_index], ResolutionPreset.high);
    try {
      await camera.initialize();
    } on CameraException catch (e) {
      await camera.dispose();
      _failed(e);
      return;
    }
    if (!mounted) {
      await camera.dispose();
      return;
    }
    // The app is upright only: so is the video, however the phone is held.
    try {
      await camera.lockCaptureOrientation(DeviceOrientation.portraitUp);
    } on CameraException catch (e) {
      debugPrint('Snap camera orientation: ${e.code}');
    }
    if (!mounted) {
      await camera.dispose();
      return;
    }
    setState(() {
      _camera = camera;
      _error = null;
      _needsSettings = false;
    });
  }

  void _failed(CameraException e) {
    debugPrint('Snap camera: ${e.code} ${e.description}');
    if (!mounted) return;
    setState(() {
      _needsSettings = e.code.startsWith('CameraAccess') || e.code.startsWith('AudioAccess');
      _error = switch (e.code) {
        'CameraAccessDenied' ||
        'CameraAccessDeniedWithoutPrompt' ||
        'CameraAccessRestricted' => context.l10n.snapAllowCamera,
        'AudioAccessDenied' || 'AudioAccessDeniedWithoutPrompt' || 'AudioAccessRestricted' => context.l10n.snapAllowMic,
        _ => context.l10n.snapCameraFailed,
      };
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // The camera is the system's while the app is away.
    if (state == AppLifecycleState.paused) {
      unawaited(_release());
    } else if (state == AppLifecycleState.resumed && _camera == null && _cameras.isNotEmpty) {
      unawaited(_open());
    }
  }

  /// Lets go of the camera (a recording in progress is thrown away).
  Future<void> _release() async {
    if (_starting) _cancelStart = true;
    if (_recording) await _stop(keep: false);
    final c = _camera;
    if (c == null) return;
    _camera = null;
    if (mounted) setState(() {});
    await c.dispose();
  }

  Future<void> _record() async {
    final camera = _camera;
    if (camera == null || _busy || _stopping) return;
    unawaited(HapticFeedback.mediumImpact());
    _clock.reset();
    setState(() {
      _starting = true;
      _cancelStart = false;
    });
    try {
      await camera.startVideoRecording();
    } on CameraException catch (e) {
      if (mounted) setState(() => _starting = false);
      _failed(e);
      return;
    }
    if (!mounted) return;
    _clock
      ..reset()
      ..start();
    setState(() {
      _starting = false;
      _recording = true;
    });
    if (_cancelStart) {
      unawaited(_stop(keep: false));
      return;
    }
    _tick = Timer.periodic(const Duration(milliseconds: 50), (_) {
      if (_clock.elapsed >= _limit) {
        unawaited(_stop());
      } else if (mounted) {
        setState(() {});
      }
    });
  }

  /// Stops filming; [keep] returns the video, otherwise it's thrown away.
  Future<void> _stop({bool keep = true}) async {
    final camera = _camera;
    if (!_recording || _stopping || camera == null) return;
    _stopping = true;
    _tick?.cancel();
    _clock.stop();
    try {
      final file = await camera.stopVideoRecording();
      if (!mounted) return;
      unawaited(HapticFeedback.lightImpact());
      // Under half a second is a slip of the finger, not a snap.
      if (keep && _clock.elapsedMilliseconds >= 500) {
        Navigator.of(context).pop(file.path);
        return;
      }
      // Not used: don't leave it in the phone's storage.
      unawaited(File(file.path).delete().then((_) {}, onError: (Object _) {}));
      if (keep) showToast(context, context.l10n.snapTapStart, icon: AppIcons.videocam);
    } on CameraException catch (e) {
      _failed(e);
    } finally {
      _stopping = false;
      if (mounted) setState(() => _recording = false);
    }
  }

  Future<void> _flip() async {
    if (_busy || _cameras.length < 2) return;
    final here = _cameras[_index].lensDirection;
    // The next camera facing the other way (some phones list several backs).
    final other = _cameras.indexWhere((c) => c.lensDirection != here);
    _index = other < 0 ? (_index + 1) % _cameras.length : other;
    await _open();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _tick?.cancel();
    unawaited(_camera?.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final camera = _camera;
    final ready = camera != null && camera.value.isInitialized;
    final left = _limit - _clock.elapsed;
    final secondsLeft = math.max(0, (left.inMilliseconds / 1000).ceil());
    final progress = (_clock.elapsedMilliseconds / _limit.inMilliseconds).clamp(0.0, 1.0);
    return PopScope(
      // Back while filming throws the recording away instead of leaving.
      canPop: !_busy,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_starting) _cancelStart = true;
        if (_recording) unawaited(_stop(keep: false));
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            fit: StackFit.expand,
            children: [
              if (ready)
                // Fills the screen, cropping the sides like a camera app.
                ClipRect(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      // The preview's size is landscape; the phone is upright.
                      width: camera.value.previewSize?.height ?? 1,
                      height: camera.value.previewSize?.width ?? 1,
                      child: CameraPreview(camera),
                    ),
                  ),
                )
              else
                Center(
                  child: _error == null
                      ? const AppLoader(size: 44, color: Colors.white)
                      : Padding(
                          padding: const EdgeInsets.all(32),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                _error!,
                                textAlign: TextAlign.center,
                                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                              if (_needsSettings) ...[
                                const SizedBox(height: 16),
                                FilledButton(
                                  onPressed: () => unawaited(Geolocator.openAppSettings()),
                                  child: Text(context.l10n.commonOpenSettings),
                                ),
                              ],
                            ],
                          ),
                        ),
                ),
              // Shade at the top and bottom so the white controls show on a
              // bright scene.
              const IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x80000000), Color(0x00000000), Color(0x00000000), Color(0x99000000)],
                      stops: [0, 0.18, 0.7, 1],
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
                      child: Row(
                        children: [
                          IconButton(
                            tooltip: context.l10n.commonClose,
                            onPressed: _busy ? null : () => Navigator.of(context).pop(),
                            icon: const AppIcon(AppIcons.close, color: Colors.white, size: 30),
                          ),
                          const Spacer(),
                          // The countdown, the same on every phone.
                          AnimatedOpacity(
                            opacity: _busy ? 1 : 0.85,
                            duration: const Duration(milliseconds: 150),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                              decoration: BoxDecoration(
                                color: _busy ? const Color(0xFFE5484D) : Colors.black45,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                _busy
                                    ? '${context.l10n.digits(0)}:${context.l10n.twoDigits(secondsLeft)}'
                                    : context.l10n.snapSeconds(context.l10n.digits(_limit.inSeconds)),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontFeatures: [FontFeature.tabularFigures()],
                                ),
                              ),
                            ),
                          ),
                          const Spacer(),
                          const SizedBox(width: 48),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(32, 0, 32, 28),
                      child: Row(
                        children: [
                          const SizedBox(width: 56),
                          const Spacer(),
                          Semantics(
                            button: true,
                            label: _busy ? context.l10n.snapStop : context.l10n.snapStart,
                            child: GestureDetector(
                              onTap: !ready || _starting ? null : (_recording ? _stop : _record),
                              child: _RecordButton(recording: _busy, progress: progress),
                            ),
                          ),
                          const Spacer(),
                          SizedBox(
                            width: 56,
                            child: _cameras.length < 2
                                ? null
                                : IconButton(
                                    tooltip: context.l10n.snapSwitch,
                                    onPressed: _busy || !ready ? null : _flip,
                                    icon: const AppIcon(AppIcons.flipCameraAndroid, color: Colors.white, size: 30),
                                  ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        _busy
                            ? context.l10n.snapTapStop
                            : context.l10n.snapTapRecord(context.l10n.digits(_limit.inSeconds)),
                        style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// White ring with a red centre; while recording the ring fills as the
/// 15 seconds run out.
class _RecordButton extends StatelessWidget {
  const _RecordButton({required this.recording, required this.progress});

  final bool recording;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 84,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: recording ? progress : 0,
              strokeWidth: 6,
              color: const Color(0xFFE5484D),
              backgroundColor: Colors.white,
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: recording ? 30 : 62,
            height: recording ? 30 : 62,
            decoration: BoxDecoration(
              color: const Color(0xFFE5484D),
              borderRadius: BorderRadius.circular(recording ? 8 : 31),
            ),
          ),
        ],
      ),
    );
  }
}
