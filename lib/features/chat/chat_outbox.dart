import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One chat photo, snap or voice message on its way out.
@immutable
class OutboxEntry {
  const OutboxEntry({
    required this.key,
    required this.draft,
    required this.control,
    required this.pairId,
    this.progress = 0,
    this.preparing = false,
    this.error,
    this.started = false,
  });

  final String key;
  final ChatDraft draft;
  final UploadControl control;

  /// The chat it was sent in (after re-pairing, an old one isn't shown).
  final String? pairId;

  /// 0..1 of the whole send (shrinking a video counts as the first half).
  final double progress;

  /// Shrinking the file before the upload starts.
  final bool preparing;

  /// Why it couldn't go out (null: still sending). The bubble stays with
  /// "Tap to retry" instead of vanishing.
  final String? error;

  bool get failed => error != null;

  /// Its turn has come (sends go one at a time); before that it waits.
  final bool started;

  OutboxEntry copyWith({
    double? progress,
    bool? preparing,
    String? error,
    bool clearError = false,
    UploadControl? control,
    bool? started,
  }) => OutboxEntry(
    key: key,
    draft: draft,
    control: control ?? this.control,
    pairId: pairId,
    progress: progress ?? this.progress,
    preparing: preparing ?? this.preparing,
    error: clearError ? null : (error ?? this.error),
    started: started ?? this.started,
  );
}

/// Chat uploads in progress. App-wide (not the chat screen's), so leaving
/// the chat and coming back still shows them, with their progress.
class ChatOutbox extends Notifier<List<OutboxEntry>> {
  var _seq = 0;

  /// Message id → the file it was sent from, so your own photo shows from
  /// the phone straight away instead of loading it back from the server.
  static final sentFiles = <String, String>{};

  @override
  List<OutboxEntry> build() => const [];

  /// Sends go out one after another, so photos picked together arrive in the
  /// order they were picked (and share the connection instead of racing).
  Future<void> _line = Future.value();

  void _enqueue(OutboxEntry entry, [Future<void>? ready]) {
    _line = _line.then((_) async {
      await ready;
      await _run(entry);
    });
  }

  void send(ChatDraft draft) => sendAll([draft]);

  /// Several at once (photos picked together): they're put in the chat
  /// together right away (one grid on the partner's phone, while they
  /// upload), then uploaded one after another.
  void sendAll(List<ChatDraft> drafts) {
    if (drafts.isEmpty) return;
    final pairId = ref.read(pairIdProvider);
    final entries = [
      for (final d in drafts) OutboxEntry(key: 'out${_seq++}', draft: d, control: UploadControl(), pairId: pairId),
    ];
    state = [...state, ...entries];
    final ready = _announce(entries);
    for (final e in entries) {
      _enqueue(e, ready);
    }
  }

  /// In the chat at once, marked as uploading (see announceMessages).
  Future<void> _announce(List<OutboxEntry> entries) async {
    try {
      final ids = await ref.read(backendProvider).announceMessages([for (final e in entries) e.draft]);
      if (ids.length != entries.length) return;
      for (final (i, e) in entries.indexed) {
        // ✕ tapped while it was being put in the chat: take it back.
        if (e.control.cancelled) {
          cancelledIds.add(ids[i]);
          unawaited(ref.read(backendProvider).discardAnnounced(ids[i]));
          continue;
        }
        e.control
          ..messageId = ids[i]
          ..announced = true;
        // Your own photo shows from the phone, not loaded back.
        final path = e.draft.localPath;
        if (path != null && e.draft.isImage) sentFiles[ids[i]] = path;
      }
    } on Object catch (e) {
      // They still go out, just without showing first.
      debugPrint('chat announce: $e');
    }
  }

  /// Tries a failed one again with the same file.
  void retry(String key) {
    final old = _find(key);
    if (old == null || !old.failed) return;
    // Paired with someone else since: it was meant for the old chat.
    if (old.pairId != ref.read(pairIdProvider)) return _remove(key);
    final again = old.copyWith(
      // The same message (already in the chat, uploading).
      control: UploadControl()
        ..messageId = old.control.announced ? old.control.messageId : null
        ..announced = old.control.announced,
      progress: 0,
      preparing: false,
      clearError: true,
      started: false,
    );
    _replace(again);
    _enqueue(again);
  }

  /// Stops an upload (nothing is sent) or drops a failed one.
  void cancel(String key) {
    final entry = _find(key);
    entry?.control.cancel();
    if (entry?.control.messageId case final id?) {
      cancelledIds.add(id);
      // Shown in the chat as uploading: take it back.
      if (entry!.control.announced) unawaited(ref.read(backendProvider).discardAnnounced(id));
    }
    _remove(key);
  }

  /// Message ids stopped with ✕ (hidden even while their queue copy is
  /// still being removed).
  static final cancelledIds = <String>{};

  Future<void> _run(OutboxEntry entry) async {
    final turn = _find(entry.key);
    if (turn != null && identical(turn.control, entry.control)) _replace(turn.copyWith(started: true));
    var shown = -1;
    entry.control.onProgress = (p, {required preparing}) {
      // Redraw at most once per percent.
      final pct = (p * 100).floor();
      if (pct == shown) return;
      shown = pct;
      final now = _find(entry.key);
      if (now != null && identical(now.control, entry.control)) {
        _replace(now.copyWith(progress: p, preparing: preparing));
      }
    };
    try {
      await ref.read(backendProvider).sendMessage(entry.draft, control: entry.control);
      final id = entry.control.messageId;
      final path = entry.draft.localPath;
      if (id != null && path != null && entry.draft.isImage) sentFiles[id] = path;
      _remove(entry.key);
    } on SendQueuedException {
      // Saved on the phone: the chat shows it from the queue ("waiting for
      // internet") and it goes out by itself.
      _remove(entry.key);
    } on SendCancelledException {
      _remove(entry.key);
    } on SendFailedKeptException {
      // Kept on the phone: the chat shows it from there with "Tap to retry"
      // (and still will after the app restarts).
      _remove(entry.key);
    } on CloserException catch (e) {
      _fail(entry, e.message);
    } on Object catch (e) {
      debugPrint('chat send: $e');
      _fail(entry, 'Couldn’t send');
    }
  }

  void _fail(OutboxEntry entry, String why) {
    // It never got going (nothing kept on the phone): its "uploading"
    // stand-in must not sit in your partner's chat meanwhile. A retry sends
    // it fresh.
    final c = entry.control;
    if (c.announced && c.messageId != null) {
      unawaited(ref.read(backendProvider).discardAnnounced(c.messageId!));
      c
        ..messageId = null
        ..announced = false;
    }
    final now = _find(entry.key);
    if (now != null && identical(now.control, entry.control)) _replace(now.copyWith(error: why));
  }

  OutboxEntry? _find(String key) => state.where((e) => e.key == key).firstOrNull;

  void _replace(OutboxEntry e) => state = [
    for (final x in state)
      if (x.key == e.key) e else x,
  ];

  void _remove(String key) => state = [
    for (final x in state)
      if (x.key != key) x,
  ];
}

final chatOutboxProvider = NotifierProvider<ChatOutbox, List<OutboxEntry>>(ChatOutbox.new);

/// Chat sends saved on the phone until there's a connection.
final queuedChatProvider = StreamProvider<List<QueuedChat>>((ref) {
  ref.watch(pairIdProvider);
  return ref.watch(backendProvider).watchQueuedChat();
});
