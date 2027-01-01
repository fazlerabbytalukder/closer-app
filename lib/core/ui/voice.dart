import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/services/chat_media_cache.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/loader.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

/// A finished recording.
typedef VoiceClip = ({String path, int durationMs});

/// Records voice notes to an .m4a file (AAC), with a live level meter.
class VoiceRecorder {
  final _rec = AudioRecorder();
  final _levels = StreamController<double>.broadcast();
  StreamSubscription<Amplitude>? _ampSub;
  DateTime? _startedAt;

  /// 0..1 loudness, about 10 times a second while recording.
  Stream<double> get levels => _levels.stream;

  bool get isRecording => _startedAt != null;

  Duration get elapsed => _startedAt == null ? Duration.zero : DateTime.now().difference(_startedAt!);

  /// Returns false when the microphone permission is refused.
  Future<bool> start() async {
    if (!await _rec.hasPermission()) return false;
    final dir = await getTemporaryDirectory();
    final path = '${dir.path}/voice_${DateTime.now().millisecondsSinceEpoch}.m4a';
    await _rec.start(const RecordConfig(numChannels: 1, bitRate: 64000), path: path);
    _startedAt = DateTime.now();
    _ampSub = _rec.onAmplitudeChanged(const Duration(milliseconds: 100)).listen((a) {
      // dBFS: about -45 is quiet, 0 is loud.
      _levels.add(((a.current + 45) / 45).clamp(0.0, 1.0));
    });
    return true;
  }

  Future<VoiceClip?> stop() async {
    final started = _startedAt;
    _startedAt = null;
    await _ampSub?.cancel();
    final path = await _rec.stop();
    if (path == null || started == null) return null;
    return (path: path, durationMs: DateTime.now().difference(started).inMilliseconds);
  }

  Future<void> cancel() async {
    _startedAt = null;
    await _ampSub?.cancel();
    await _rec.cancel();
  }

  Future<void> dispose() async {
    await _ampSub?.cancel();
    await _levels.close();
    await _rec.dispose();
  }
}

/// "1:05", in the language's own digits.
String formatDuration(Duration d, AppLocalizations l10n) =>
    '${l10n.digits(d.inMinutes)}:${l10n.twoDigits(d.inSeconds % 60)}';

/// The bar shown while recording: pulsing dot, timer, live levels, and
/// cancel / send.
class RecordingBar extends StatefulWidget {
  const RecordingBar({
    required this.recorder,
    required this.onCancel,
    required this.onDone,
    super.key,
    this.maxDuration = const Duration(minutes: 5),
  });

  final VoiceRecorder recorder;
  final VoidCallback onCancel;
  final VoidCallback onDone;
  final Duration maxDuration;

  @override
  State<RecordingBar> createState() => _RecordingBarState();
}

class _RecordingBarState extends State<RecordingBar> {
  final _bars = List<double>.filled(28, 0.05, growable: true);
  StreamSubscription<double>? _sub;
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _sub = widget.recorder.levels.listen((v) {
      if (!mounted) return;
      setState(() {
        _bars
          ..removeAt(0)
          ..add(math.max(0.05, v));
      });
    });
    _tick = Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (!mounted) return;
      if (widget.recorder.isRecording && widget.recorder.elapsed >= widget.maxDuration) widget.onDone();
      setState(() {});
    });
  }

  @override
  void dispose() {
    unawaited(_sub?.cancel());
    _tick?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(tooltip: context.l10n.voiceCancel, icon: const AppIcon(AppIcons.delete), onPressed: widget.onCancel),
        Container(
          width: 10,
          height: 10,
          decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
        ).animate(onPlay: loopUnlessStill(context, reverse: true)).fade(begin: 1, end: 0.2, duration: 600.ms),
        const SizedBox(width: 8),
        Text(
          formatDuration(widget.recorder.elapsed, context.l10n),
          style: context.tt.titleSmall?.copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: SizedBox(
            height: 32,
            child: Row(
              children: [
                for (final b in _bars)
                  Expanded(
                    child: Center(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 100),
                        width: 3,
                        height: 4 + 28 * b,
                        decoration: BoxDecoration(color: context.cc.accent, borderRadius: BorderRadius.circular(2)),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton.filled(
          tooltip: context.l10n.voiceSend,
          style: IconButton.styleFrom(shape: const CircleBorder(), fixedSize: const Size.square(46)),
          icon: const AppIcon(AppIcons.sendFilled, size: 22),
          onPressed: widget.onDone,
        ),
      ],
    );
  }
}

/// Plays a voice note (storage ref or local file). Starting one stops any
/// other that's playing.
class VoicePlayer extends ConsumerStatefulWidget {
  const VoicePlayer({
    required this.mediaPath,
    required this.durationMs,
    super.key,
    this.color,
    this.onDark = false,
    this.seed = 0,
    this.sending = false,
    this.waitForDownload = false,
    this.markPlayedId,
  });

  /// The partner's chat voice note to mark played when it starts ("after
  /// viewing" chats keep it until then).
  final String? markPlayedId;

  /// Still uploading on the sender's phone: a ring, nothing to play yet.
  final bool sending;

  /// Plays only from the phone's copy (downloaded as it arrived, see
  /// ChatMediaCache): until it's here, a ring shows how far it is, so a tap
  /// always plays at once.
  final bool waitForDownload;

  final String? mediaPath;
  final int durationMs;
  final Color? color;

  /// Light controls for coloured bubbles.
  final bool onDark;

  /// Varies the decorative waveform per message.
  final int seed;

  @override
  ConsumerState<VoicePlayer> createState() => _VoicePlayerState();
}

class _VoicePlayerState extends ConsumerState<VoicePlayer> {
  static _VoicePlayerState? _current;

  /// 1×, 1.5×, 2×: kept for the next voice message too (this session).
  static double _speed = 1;
  static const _speeds = [1.0, 1.5, 2.0];

  Future<void> _nextSpeed() async {
    final i = _speeds.indexOf(_speed);
    setState(() => _speed = _speeds[(i + 1) % _speeds.length]);
    await _player?.setSpeed(_speed);
  }

  static String _speedLabel(double s) => s == s.roundToDouble() ? '${s.toInt()}×' : '$s×';

  AudioPlayer? _player;
  StreamSubscription<PlayerState>? _stateSub;
  StreamSubscription<Duration>? _posSub;
  Duration _pos = Duration.zero;
  bool _playing = false;
  bool _loading = false;

  late final List<double> _wave = () {
    final r = math.Random(widget.seed);
    return List.generate(32, (i) => 0.25 + r.nextDouble() * 0.75);
  }();

  @override
  void dispose() {
    if (_current == this) _current = null;
    unawaited(_stateSub?.cancel());
    unawaited(_posSub?.cancel());
    unawaited(_player?.dispose());
    super.dispose();
  }

  Future<void> _stop() async {
    await _player?.pause();
    if (mounted) setState(() => _playing = false);
  }

  Future<void> _toggle() async {
    if (_playing) {
      await _stop();
      return;
    }
    if (_current != null && _current != this) await _current!._stop();
    _current = this;
    try {
      var player = _player;
      if (player == null) {
        final backend = ref.read(backendProvider);
        // Downloaded as it arrived (ChatMediaCache): plays from the phone at
        // once. Otherwise stream it now and keep a copy for next time.
        final saved = ChatMediaCache.cached(widget.mediaPath);
        final created = AudioPlayer();
        player = created;
        _player = created;
        if (saved != null) {
          await created.setFilePath(saved.path);
        } else {
          setState(() => _loading = true);
          final src = await backend.resolveImage(widget.mediaPath);
          if (src == null) throw const FileSystemException('missing');
          if (src.startsWith('http')) {
            await created.setUrl(src);
            unawaited(ChatMediaCache.fetch(backend, widget.mediaPath!));
          } else {
            await created.setFilePath(src);
          }
        }
        await created.setSpeed(_speed);
        _posSub = created.positionStream.listen((p) {
          if (mounted) setState(() => _pos = p);
        });
        _stateSub = created.playerStateStream.listen((s) async {
          if (s.processingState == ProcessingState.completed) {
            await created.pause();
            await created.seek(Duration.zero);
            if (mounted) setState(() => _playing = false);
          }
        });
      }
      setState(() {
        _loading = false;
        _playing = true;
      });
      // Another message may have changed the speed meanwhile.
      if (player.speed != _speed) await player.setSpeed(_speed);
      final id = widget.markPlayedId;
      if (id != null) unawaited(ref.read(backendProvider).markVoicePlayed(id));
      await player.play();
    } on Object catch (e) {
      debugPrint('Voice playback failed: $e');
      // Start again on the next tap (with the file or address it can get
      // then), not with a player that has nothing loaded.
      final broken = _player;
      _player = null;
      unawaited(_posSub?.cancel());
      unawaited(_stateSub?.cancel());
      _posSub = null;
      _stateSub = null;
      unawaited(broken?.dispose());
      if (_current == this) _current = null;
      if (mounted) {
        setState(() {
          _loading = false;
          _playing = false;
        });
        showToast(context, context.l10n.voiceFailed, icon: AppIcons.volumeOff);
      }
    }
  }

  Widget _playButton(Color fg) => IconButton(
    padding: EdgeInsets.zero,
    tooltip: _playing ? context.l10n.voicePause : context.l10n.voicePlay,
    icon: AppIcon(_playing ? AppIcons.pauseCircleFilled : AppIcons.playCircleFill, color: fg, size: 36),
    onPressed: widget.mediaPath == null ? null : _toggle,
  );

  @override
  Widget build(BuildContext context) {
    final total = Duration(milliseconds: widget.durationMs);
    final progress = total.inMilliseconds == 0 ? 0.0 : (_pos.inMilliseconds / total.inMilliseconds).clamp(0.0, 1.0);
    final fg = widget.onDark ? Colors.white : (widget.color ?? context.cc.accent);
    final dim = fg.withValues(alpha: 0.35);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 40,
          height: 40,
          child: widget.sending || (widget.waitForDownload && _player == null)
              ? ValueListenableBuilder<int>(
                  valueListenable: ChatMediaCache.changes,
                  builder: (context, _, _) {
                    final path = widget.mediaPath;
                    if (!widget.sending && ChatMediaCache.isReady(path)) return _playButton(fg);
                    final backend = ref.read(backendProvider);
                    if (!widget.sending && !ChatMediaCache.isLoading(path) && path != null) {
                      // Not on its way (a restart, older than the recent ones):
                      // now. After a failed try this waits a little.
                      WidgetsBinding.instance.addPostFrameCallback(
                        (_) => ChatMediaCache.ensure(backend, path, photo: false),
                      );
                    }
                    // No connection, or the download failed: a download
                    // button (it also downloads by itself once online).
                    if (!widget.sending && ChatMediaCache.waiting(path)) {
                      return IconButton(
                        padding: EdgeInsets.zero,
                        tooltip: context.l10n.chatDownload,
                        icon: AppIcon(AppIcons.download, color: fg, size: 28),
                        onPressed: () => ChatMediaCache.ensure(backend, path, photo: false, force: true),
                      );
                    }
                    final p = widget.sending ? null : ChatMediaCache.progressOf(path);
                    return Padding(
                      padding: const EdgeInsets.all(8),
                      child: CircularProgressIndicator(
                        value: p == null || p <= 0 ? null : p,
                        strokeWidth: 2.4,
                        color: fg,
                        backgroundColor: fg.withValues(alpha: 0.2),
                      ),
                    );
                  },
                )
              : _loading
              ? Center(child: AppLoader.small(color: fg))
              : _playButton(fg),
        ),
        const SizedBox(width: 6),
        SizedBox(
          width: 130,
          height: 28,
          child: Row(
            children: [
              for (var i = 0; i < _wave.length; i++)
                Expanded(
                  child: Center(
                    child: Container(
                      width: 2.5,
                      height: 4 + 22 * _wave[i],
                      decoration: BoxDecoration(
                        color: i / _wave.length <= progress ? fg : dim,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Text(
          formatDuration(_playing || _pos > Duration.zero ? total - _pos : total, context.l10n),
          style: context.tt.labelSmall?.copyWith(color: fg, fontFeatures: const [FontFeature.tabularFigures()]),
        ),
        // While it plays (or is paused part-way): 1× → 1.5× → 2×.
        if (_playing || _pos > Duration.zero) ...[
          const SizedBox(width: 6),
          Semantics(
            button: true,
            label: context.l10n.voiceSpeed(_speedLabel(_speed)),
            child: GestureDetector(
              onTap: () => unawaited(_nextSpeed()),
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(color: fg.withValues(alpha: 0.18), borderRadius: BorderRadius.circular(999)),
                child: Text(
                  _speedLabel(_speed),
                  style: context.tt.labelSmall?.copyWith(color: fg, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
