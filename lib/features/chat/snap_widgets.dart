import 'dart:async';
import 'dart:io';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/chat_media_cache.dart';
import 'package:closer_app/core/services/screen_guard.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/loader.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/chat/chat_style.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gal/gal.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';

/// A chat photo or video (storage ref or local path) in memory. Uses the
/// copy already on the phone when there is one (chat media downloads as it
/// arrives), so saving or opening it needs no new download.
Future<Uint8List> loadChatMedia(CloserBackend backend, String? path) async {
  final kept = ChatMediaCache.cached(path);
  if (kept != null) return await kept.readAsBytes();
  final url = path == null ? null : await backend.resolveImage(path);
  if (url == null) throw const CloserException('This photo is gone');
  if (url.startsWith('http')) {
    try {
      // The image cache the chat shows photos from (downloads if missing).
      return await (await DefaultCacheManager().getSingleFile(url)).readAsBytes();
    } on Object catch (e) {
      debugPrint('chat media from cache: $e');
    }
    final res = await http.get(Uri.parse(url));
    if (res.statusCode != 200) throw const CloserException('Couldn’t load it. Check your connection.');
    return res.bodyBytes;
  }
  final file = File(url.startsWith('file://') ? Uri.parse(url).toFilePath() : url);
  if (!file.existsSync()) throw const CloserException('This photo is gone');
  return await file.readAsBytes();
}

/// Saves a chat photo to the phone's gallery.
Future<void> savePhotoToPhone(CloserBackend backend, String? path) async {
  if (!await Gal.hasPermission() && !await Gal.requestPermission()) {
    throw const CloserException('Allow photo access to save it');
  }
  final bytes = await loadChatMedia(backend, path);
  // Not a screenshot (older Android watches the gallery for those).
  await ScreenGuard.ignoreOwnMedia();
  try {
    await Gal.putImageBytes(bytes, album: 'Duosy', name: 'duosy_${DateTime.now().millisecondsSinceEpoch}');
  } on GalException catch (e) {
    throw CloserException('Couldn’t save the photo (${e.type.name})');
  }
}

/// Picked photo: how many times [name] may open it. 0 = no limit (a normal
/// photo that stays in the chat), 1 to 3 = it locks after that many
/// openings; null = cancelled.
Future<int?> showPhotoViewsSheet(BuildContext context, String localPath, String name) {
  var views = 0;
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setSheet) {
        Widget option(int n, IconData icon, SoftTone tone, String title) => Expanded(
          child: SoftOptionTile(
            icon: icon,
            tone: tone,
            title: title,
            selected: views == n,
            onTap: () => setSheet(() => views = n),
          ),
        );
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SoftSheetHeader(
                  icon: const AppIcon(AppIcons.image),
                  title: 'Send a photo',
                  subtitle: views == 0
                      ? 'It stays in your chat like any other message.'
                      : '$name can open it ${_times(views)}, then it locks. '
                            'They can’t save it, and you’ll know if they screenshot it.',
                ),
                const SizedBox(height: 16),
                _Preview(child: Image.file(File(localPath), fit: BoxFit.contain)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    option(0, AppIcons.allInclusive, SoftTone.yellow, 'No limit'),
                    const SizedBox(width: 10),
                    option(1, AppIcons.looksOne, SoftTone.violet, 'View once'),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    option(2, AppIcons.looksTwo, SoftTone.pink, 'View 2 times'),
                    const SizedBox(width: 10),
                    option(3, AppIcons.looks3, SoftTone.mint, 'View 3 times'),
                  ],
                ),
                const SizedBox(height: 20),
                PillButton(label: 'Send photo', icon: AppIcons.sendFilled, onPressed: () => Navigator.pop(ctx, views)),
              ],
            ),
          ),
        );
      },
    ),
  );
}

String _times(int n) => switch (n) {
  1 => 'once',
  2 => 'twice',
  _ => '$n times',
};

/// A recorded video snap, ready to send.
typedef VideoSnapChoice = ({int views, int durationMs});

/// Previews a recorded video snap and asks how many times it may be
/// opened; null = cancelled.
Future<VideoSnapChoice?> showSnapSendSheet(BuildContext context, String localPath, String name) {
  return showModalBottomSheet<VideoSnapChoice>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
    builder: (ctx) => _VideoSnapSheet(path: localPath, name: name),
  );
}

class _VideoSnapSheet extends StatefulWidget {
  const _VideoSnapSheet({required this.path, required this.name});

  final String path;
  final String name;

  @override
  State<_VideoSnapSheet> createState() => _VideoSnapSheetState();
}

class _VideoSnapSheetState extends State<_VideoSnapSheet> {
  late final VideoPlayerController _video = VideoPlayerController.file(File(widget.path));
  var _views = 1;
  var _ready = false;

  @override
  void initState() {
    super.initState();
    unawaited(_init());
  }

  Future<void> _init() async {
    try {
      await _video.initialize();
      await _video.setLooping(true);
      await _video.play();
      if (mounted) setState(() => _ready = true);
    } on Object catch (e) {
      debugPrint('Snap preview: $e');
    }
  }

  @override
  void dispose() {
    unawaited(_video.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ms = _video.value.duration.inMilliseconds;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SoftSheetHeader(
              icon: const SnapIcon(),
              tone: SoftTone.pink,
              title: 'Send a snap',
              subtitle:
                  '${widget.name} can watch it ${_times(_views)}, then it’s gone. '
                  'They can’t save it, and you’ll know if they screenshot it.',
            ),
            const SizedBox(height: 16),
            _Preview(
              child: _ready
                  ? AspectRatio(aspectRatio: _video.value.aspectRatio, child: VideoPlayer(_video))
                  : const SizedBox(height: 220, child: Center(child: AppLoader(size: 44))),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SoftOptionTile(
                    icon: AppIcons.looksOne,
                    title: 'Watch once',
                    selected: _views == 1,
                    onTap: () => setState(() => _views = 1),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SoftOptionTile(
                    icon: AppIcons.looksTwo,
                    tone: SoftTone.pink,
                    title: 'Watch twice',
                    selected: _views == 2,
                    onTap: () => setState(() => _views = 2),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            PillButton(
              label: 'Send snap',
              icon: AppIcons.sendFilled,
              onPressed: !_ready || ms <= 0 ? null : () => Navigator.pop(context, (views: _views, durationMs: ms)),
            ),
          ],
        ),
      ),
    );
  }
}

class _Preview extends StatelessWidget {
  const _Preview({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(24),
        boxShadow: Theme.of(context).brightness == Brightness.dark ? null : softCardShadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.4),
          child: Center(child: child),
        ),
      ),
    );
  }
}

/// Full-screen view of a snap: a video snap plays through once and closes;
/// a view-limited photo stays until tapped. Counts the opening first and
/// blocks screenshots (Android).
class SnapViewer extends ConsumerStatefulWidget {
  const SnapViewer({required this.message, required this.name, super.key});

  final ChatMessage message;
  final String name;

  /// The snap on screen now, so a screenshot notice can name it.
  static ChatMessage? showing;

  static Future<void> open(BuildContext context, ChatMessage message, String name) => Navigator.of(context).push(
    PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 180),
      pageBuilder: (_, _, _) => SnapViewer(message: message, name: name),
      transitionsBuilder: (_, a, _, child) => FadeTransition(opacity: a, child: child),
    ),
  );

  @override
  ConsumerState<SnapViewer> createState() => _SnapViewerState();
}

class _SnapViewerState extends ConsumerState<SnapViewer> {
  Uint8List? _bytes;
  VideoPlayerController? _video;
  File? _videoFile;
  String? _error;

  /// Opening is taking a while (not from the phone): show a spinner.
  bool _slow = false;
  Timer? _slowTimer;

  /// This opening counted (a view was used).
  bool _opened = false;

  bool get _isVideo => widget.message.isVideoSnap;

  @override
  void initState() {
    super.initState();
    SnapViewer.showing = widget.message;
    // Counting this view marks the snap used up; its copy must stay until
    // the viewer closes.
    final ref = widget.message.mediaPath;
    if (ref != null) ChatMediaCache.inUse.add(ref);
    unawaited(ScreenGuard.secure());
    unawaited(_load());
    // It opens from the phone at once: a spinner only if that takes a while.
    _slowTimer = Timer(const Duration(milliseconds: 600), () {
      if (mounted) setState(() => _slow = true);
    });
  }

  Future<void> _load() async {
    final backend = ref.read(backendProvider);
    // Downloaded as it arrived (ChatMediaCache): opens at once from the phone.
    final saved = ChatMediaCache.cached(widget.message.mediaPath);
    try {
      if (_isVideo) {
        final File file;
        if (saved != null) {
          file = saved;
        } else {
          // Fetch first: the last opening deletes the file.
          final bytes = await loadChatMedia(backend, widget.message.mediaPath);
          file = File('${(await getTemporaryDirectory()).path}/snap_${widget.message.id}.mp4');
          await file.writeAsBytes(bytes, flush: true);
          _videoFile = file;
        }
        final video = VideoPlayerController.file(file);
        try {
          await video.initialize();
          if (!mounted) throw StateError('closed');
          // The view is counted on the phone at once (the server follows),
          // so going offline can't replay a snap.
          await backend.openSnap(widget.message.id);
          _opened = true;
        } on Object {
          unawaited(video.dispose());
          if (!mounted) {
            // Closed while loading: nothing was shown, drop the temp copy
            // (the downloaded one stays for the next opening).
            if (_videoFile != null) unawaited(file.delete().then((_) {}, onError: (Object _) {}));
            return;
          }
          rethrow;
        }
        video.addListener(_onVideo);
        setState(() => _video = video);
        await video.play();
      } else {
        // Fetch first: the last opening deletes the file.
        final bytes = saved != null
            ? await saved.readAsBytes()
            : await loadChatMedia(backend, widget.message.mediaPath);
        // Closed before it loaded: they never saw it, so don't use a view.
        if (!mounted) return;
        await backend.openSnap(widget.message.id);
        _opened = true;
        if (mounted) setState(() => _bytes = bytes);
      }
    } on Object catch (e) {
      debugPrint('Snap open failed: $e');
      if (mounted) setState(() => _error = e is CloserException ? e.message : 'Couldn’t open this. Try again.');
    }
  }

  /// Closes when the video has played through.
  void _onVideo() {
    final v = _video?.value;
    if (v == null || !v.isInitialized || !mounted) return;
    if (v.position >= v.duration && !v.isPlaying) {
      _video?.removeListener(_onVideo);
      Navigator.of(context).maybePop();
    }
  }

  @override
  void dispose() {
    if (SnapViewer.showing?.id == widget.message.id) SnapViewer.showing = null;
    _slowTimer?.cancel();
    unawaited(ScreenGuard.release());
    _video?.removeListener(_onVideo);
    unawaited(_video?.dispose());
    final f = _videoFile;
    if (f != null) unawaited(f.delete().then((_) {}, onError: (Object _) {}));
    // That was its last view: the phone's copy goes too, like the original.
    final m = widget.message;
    ChatMediaCache.inUse.remove(m.mediaPath);
    if (_opened && m.snapViewsLeft <= 1) unawaited(ChatMediaCache.forget(m.mediaPath));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bytes = _bytes;
    final video = _video;
    final m = widget.message;
    // Views left once this opening counts.
    final left = (m.snapViewsLeft - 1).clamp(0, ChatMessage.maxSnapViews);
    final label = _isVideo ? '${ReplyRef.snap} from ${widget.name}' : '📷 Photo from ${widget.name}';
    final sub = left == 0
        ? (_isVideo ? 'Last time, then it’s gone' : 'Last view, then it locks 🔒')
        : '$left ${left == 1 ? 'view' : 'views'} left after this';
    return StatusBarIcons.onDark(
      child: Scaffold(
        backgroundColor: Colors.black,
        body: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => Navigator.of(context).pop(),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (video != null)
                Center(
                  child: AspectRatio(aspectRatio: video.value.aspectRatio, child: VideoPlayer(video)),
                )
              else if (bytes != null)
                Image.memory(bytes, fit: BoxFit.contain, gaplessPlayback: true)
              else
                Center(
                  child: _error == null
                      ? (_slow ? const AppLoader(size: 44, color: Colors.white) : const SizedBox.shrink())
                      : Padding(
                          padding: const EdgeInsets.all(Space.l),
                          child: Text(
                            _error!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(Space.m, Space.s, Space.m, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (video != null)
                        ValueListenableBuilder<VideoPlayerValue>(
                          valueListenable: video,
                          builder: (_, v, _) {
                            final total = v.duration.inMilliseconds;
                            return ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                // Fills left to right as it plays.
                                value: total <= 0 ? 0 : (v.position.inMilliseconds / total).clamp(0.0, 1.0),
                                minHeight: 3,
                                color: Colors.white,
                                backgroundColor: Colors.white24,
                              ),
                            );
                          },
                        ),
                      const SizedBox(height: Space.s),
                      Text(
                        label,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          shadows: [Shadow(blurRadius: 6)],
                        ),
                      ),
                      if (video != null || bytes != null)
                        Text(
                          _isVideo ? sub : '$sub · tap to close',
                          style: const TextStyle(color: Colors.white70, fontSize: 12, shadows: [Shadow(blurRadius: 6)]),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
