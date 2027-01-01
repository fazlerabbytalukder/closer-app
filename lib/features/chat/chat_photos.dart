import 'dart:math' as math;

import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/features/love/love_widgets.dart';
import 'package:material_ui/material_ui.dart';

/// Messenger-style photo layout for the chat: one photo keeps its own shape,
/// several sent together sit in one tight grid.

/// The widest a chat photo (or album grid) gets: about two thirds of the
/// screen, capped on big screens.
double chatPhotoMaxWidth(double screenWidth) => math.min(screenWidth * 0.68, 300);

/// The size of a single chat photo with [aspect] (width / height) inside a
/// [maxWidth] × 4:3-tall box, keeping its shape like Messenger. Very wide or
/// very tall photos are cropped to a sensible minimum, and an unknown shape
/// (an older photo without a preview) shows square.
Size chatPhotoSize(double? aspect, double maxWidth) {
  final maxHeight = maxWidth * 4 / 3;
  final a = (aspect == null || !aspect.isFinite || aspect <= 0) ? 1.0 : aspect;
  double w;
  double h;
  if (a >= maxWidth / maxHeight) {
    w = maxWidth;
    h = maxWidth / a;
  } else {
    h = maxHeight;
    w = maxHeight * a;
  }
  // A panorama or a long screenshot still gets a usable tile (cropped).
  return Size(math.max(w, maxWidth * 0.5), math.max(h, maxWidth * 0.45));
}

/// How many photos go in each row of an album grid, top to bottom, the way
/// Messenger lays them out: 2 side by side, 3 in a row, 4 as 2 × 2, and for
/// more, rows of three with the pairs (bigger tiles) on top.
List<int> albumRows(int count) {
  if (count <= 0) return const [];
  if (count <= 3) return [count];
  if (count == 4) return const [2, 2];
  final rows = <int>[];
  var rest = count;
  if (rest % 3 == 1) {
    rows.addAll(const [2, 2]);
    rest -= 4;
  } else if (rest % 3 == 2) {
    rows.add(2);
    rest -= 2;
  }
  while (rest > 0) {
    rows.add(3);
    rest -= 3;
  }
  return rows;
}

/// The album id of a draft's or message's `album` value (`<id>.<index>`).
String? albumIdOf(String? album) {
  if (album == null) return null;
  final dot = album.lastIndexOf('.');
  return dot <= 0 ? null : album.substring(0, dot);
}

/// Splits the chat (oldest first) into rows: one message each, except a run
/// of photos from one album by the same sender, which becomes one row (in
/// the order they were picked). A deleted photo breaks the run and shows on
/// its own.
List<List<ChatMessage>> groupChatAlbums(List<ChatMessage> messages) {
  final rows = <List<ChatMessage>>[];
  // A photo still uploading is part of its album already (one grid from
  // the start, like Messenger).
  bool hasPhoto(ChatMessage m) => !m.isDeleted && (m.mediaPath != null || m.uploading);
  for (final m in messages) {
    final id = hasPhoto(m) ? m.albumId : null;
    if (id != null && rows.isNotEmpty) {
      final head = rows.last.first;
      if (hasPhoto(head) && head.albumId == id && head.senderId == m.senderId) {
        rows.last.add(m);
        continue;
      }
    }
    rows.add([m]);
  }
  for (final r in rows) {
    if (r.length > 1) r.sort((a, b) => a.albumIndex.compareTo(b.albumIndex));
  }
  return rows;
}

/// A tight grid of [count] photos, [width] wide: rows from [albumRows],
/// square tiles, 2 px gaps, rounded outer corners.
class ChatPhotoGrid extends StatelessWidget {
  const ChatPhotoGrid({
    required this.count,
    required this.width,
    required this.tile,
    super.key,
    this.shape = const BorderRadius.all(Radius.circular(18)),
  });

  final int count;
  final double width;

  /// The outer corners.
  final BorderRadius shape;

  /// The photo at index i (fills its square, cropped).
  final Widget Function(BuildContext context, int i) tile;

  static const gap = 2.0;

  @override
  Widget build(BuildContext context) {
    var i = 0;
    final rows = <Widget>[];
    for (final (r, n) in albumRows(count).indexed) {
      final side = (width - gap * (n - 1)) / n;
      final start = i;
      rows.add(
        Padding(
          padding: EdgeInsets.only(top: r == 0 ? 0 : gap),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var k = 0; k < n; k++) ...[
                if (k > 0) const SizedBox(width: gap),
                SizedBox(width: side, height: side, child: tile(context, start + k)),
              ],
            ],
          ),
        ),
      );
      i += n;
    }
    return ClipRRect(
      borderRadius: shape,
      child: SizedBox(
        width: width,
        child: Column(mainAxisSize: MainAxisSize.min, children: rows),
      ),
    );
  }
}

/// Whether [me] has already told the sender about saving [photo] (a
/// "saved" line about it is in the chat): saving it again stays quiet.
bool savedNoticeSent(List<ChatMessage> messages, ChatMessage photo, String? me) =>
    messages.any((e) => e.event == ChatEvent.saved && e.senderId == me && e.replyTo?.id == photo.id);

/// The photo a "saved" / "screenshotted" [line] is about, when it can be
/// shown again: still in the chat, not deleted, a plain photo. Never a snap,
/// which would get round its view limit.
ChatMessage? photoBehindLine(List<ChatMessage> messages, ChatMessage line) {
  final id = line.replyTo?.id;
  if (id == null) return null;
  final photo = messages.where((p) => p.id == id).firstOrNull;
  if (photo == null || photo.type != MessageType.photo || photo.isDeleted || photo.mediaPath == null) return null;
  return photo;
}

/// Full-screen photos to swipe through (an album, or one photo), starting at
/// [initial]. Pinch to zoom. [onSave] adds a download button for the photo
/// on screen (the chat tells the sender, like a screenshot).
Future<void> openChatPhotos(
  BuildContext context,
  List<String> paths, {
  int initial = 0,
  Future<void> Function(int index)? onSave,
}) {
  if (paths.isEmpty) return Future.value();
  FocusManager.instance.primaryFocus?.unfocus();
  return Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => _PhotoGallery(paths: paths, initial: initial.clamp(0, paths.length - 1), onSave: onSave),
    ),
  );
}

class _PhotoGallery extends StatefulWidget {
  const _PhotoGallery({required this.paths, required this.initial, this.onSave});

  final List<String> paths;
  final int initial;
  final Future<void> Function(int index)? onSave;

  @override
  State<_PhotoGallery> createState() => _PhotoGalleryState();
}

class _PhotoGalleryState extends State<_PhotoGallery> {
  late final _pages = PageController(initialPage: widget.initial);
  late int _index = widget.initial;
  bool _saving = false;

  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      await widget.onSave!(_index);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final many = widget.paths.length > 1;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: many
            ? Text(
                '${context.l10n.digits(_index + 1)} / ${context.l10n.digits(widget.paths.length)}',
                // The app's title style is dark: white on this black bar.
                style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700),
              )
            : null,
        actions: [
          if (widget.onSave != null)
            IconButton(
              tooltip: context.l10n.chatSaveToPhone,
              // Dimmed while it saves (a second tap does nothing).
              onPressed: _saving ? null : _save,
              color: Colors.white,
              disabledColor: Colors.white38,
              icon: const AppIcon(AppIcons.download),
            ),
        ],
      ),
      body: PageView.builder(
        controller: _pages,
        itemCount: widget.paths.length,
        onPageChanged: (i) => setState(() => _index = i),
        itemBuilder: (_, i) => InteractiveViewer(
          child: Center(child: StoredImage(widget.paths[i], fit: BoxFit.contain)),
        ),
      ),
    );
  }
}
