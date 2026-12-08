// Offline send queue: sends made without a connection wait here (on disk,
// so they survive the app being killed) and go out when the phone is back
// online. Three kinds:
// * item: a photo, note, doodle or location (sendItem is idempotent on the
//   item id, so a retry after a lost response can't create a duplicate);
// * chat: a chat photo, snap or voice message (fixed message id and upload
//   path, so a retry overwrites instead of duplicating);
// * tap: a heart tap or another quick tap.
// Plain text chat needs no queue: Firestore keeps offline writes itself.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:closer_app/core/models/models.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum QueuedKind { item, chat, tap }

/// One send waiting for a connection. [file] is the queue's own copy of the
/// image or audio, so it outlives the temp file the screen made.
@immutable
class QueuedSend {
  const QueuedSend({
    required this.itemId,
    required this.pairId,
    required this.uid,
    required this.queuedAt,
    this.kind = QueuedKind.item,
    this.file,
    this.request,
    this.data = const {},
  });

  factory QueuedSend.fromJson(Map<String, dynamic> j) {
    // Entries saved before chat and taps were queued have no kind: items.
    final kind = QueuedKind.values.firstWhere((k) => k.name == j['kind'], orElse: () => QueuedKind.item);
    final file = j['file'] as String?;
    return QueuedSend(
      itemId: j['itemId'] as String,
      pairId: j['pairId'] as String,
      uid: j['uid'] as String,
      queuedAt: DateTime.fromMillisecondsSinceEpoch(j['queuedAt'] as int),
      kind: kind,
      file: file,
      data: (j['data'] as Map?)?.cast<String, dynamic>() ?? const {},
      request: kind != QueuedKind.item
          ? null
          : SendRequest(
              type: ItemType.values.byName(j['type'] as String),
              imagePath: file!,
              caption: j['caption'] as String? ?? '',
              text: j['text'] as String?,
              noteStyle: j['noteStyle'] == null
                  ? null
                  : NoteStyle.fromJson((j['noteStyle'] as Map).cast<String, dynamic>()),
              geo: j['geo'] == null ? null : GeoTag.fromJson((j['geo'] as Map).cast<String, dynamic>()),
              saveToMemories: j['saveToMemories'] as bool? ?? true,
              secret: j['secret'] as bool? ?? false,
            ),
    );
  }

  /// The item id, chat message id or tap id (unique per entry).
  final String itemId;
  final String pairId;
  final String uid;
  final DateTime queuedAt;
  final QueuedKind kind;
  final String? file;

  /// For [QueuedKind.item].
  final SendRequest? request;

  /// For [QueuedKind.chat] (the draft) and [QueuedKind.tap] (`tapKind`).
  final Map<String, dynamic> data;

  /// For [QueuedKind.chat]: the draft, pointing at the queue's copy.
  ChatDraft get chatDraft => ChatDraft(
    type: MessageType.values.byName(data['type'] as String),
    text: data['text'] as String? ?? '',
    localPath: file,
    durationMs: data['durationMs'] as int? ?? 0,
    replyTo: data['replyTo'] == null ? null : ReplyRef.fromJson((data['replyTo'] as Map).cast<String, dynamic>()),
    viewLimit: data['viewLimit'] as int? ?? 0,
    event: data['event'] == null ? null : ChatEvent.values.byName(data['event'] as String),
    ttl: data['ttl'] == null ? null : ChatTtl.parse(data['ttl']),
    album: data['album'] as String?,
  );

  /// For [QueuedKind.tap].
  String get tapKind => data['tapKind'] as String? ?? 'heart';

  /// A chat send kept after it failed (why), waiting for "Tap to retry".
  String? get failedReason => data['failed'] as String?;

  /// What this is, in words for the user ("note", "voice message", ...).
  String get what => switch (kind) {
    QueuedKind.item => request?.type.name ?? 'message',
    QueuedKind.chat => switch (data['type']) {
      'voice' => 'voice message',
      'snap' => 'snap',
      _ => 'photo',
    },
    QueuedKind.tap => tapKind == 'heart' ? 'heart tap' : 'tap',
  };

  Map<String, dynamic> toJson() => {
    'itemId': itemId,
    'pairId': pairId,
    'uid': uid,
    'file': file,
    'queuedAt': queuedAt.millisecondsSinceEpoch,
    'kind': kind.name,
    'data': data,
    if (request case final r?) ...{
      'type': r.type.name,
      'caption': r.caption,
      'text': r.text,
      'noteStyle': r.noteStyle?.toJson(),
      'geo': r.geo?.toJson(),
      'saveToMemories': r.saveToMemories,
      'secret': r.secret,
    },
  };
}

/// Persistent FIFO of [QueuedSend]s.
class SendQueue {
  SendQueue({SharedPreferences? prefs, Future<Directory> Function()? dir})
    : _prefsOverride = prefs,
      _dir = dir ?? getApplicationSupportDirectory;

  static const _key = 'send_queue_v1';
  static const _failedKey = 'send_queue_failed_v1';

  /// Keep only the latest few "couldn't send" notes.
  static const _maxFailed = 20;

  final SharedPreferences? _prefsOverride;
  final Future<Directory> Function() _dir;
  final _changes = StreamController<int>.broadcast();
  final _failedChanges = StreamController<void>.broadcast();
  List<QueuedSend>? _items;

  static const _leaseKey = 'send_queue_lease_v1';

  /// How long a flush may hold the queue without renewing it (a crashed
  /// engine's lease runs out by itself).
  static const leaseFor = Duration(minutes: 2);

  /// This engine (the app, or the chat head's own) among those sharing the
  /// queue.
  final String _owner = '${DateTime.now().microsecondsSinceEpoch}-${identityHashCode(Object())}';

  /// Only one engine sends the queue at a time: the chat head and the app
  /// both woke up when the connection came back and uploaded the same
  /// photo twice. True when this engine may go ahead (taken or renewed).
  Future<bool> takeLease({DateTime? now}) async {
    final p = await _prefs;
    await p.reload();
    final at = (now ?? DateTime.now()).millisecondsSinceEpoch;
    final held = p.getString(_leaseKey)?.split('|');
    if (held != null && held.length == 2 && held[0] != _owner && (int.tryParse(held[1]) ?? 0) > at) return false;
    await p.setString(_leaseKey, '$_owner|${at + leaseFor.inMilliseconds}');
    return true;
  }

  Future<void> releaseLease() async {
    final p = await _prefs;
    await p.reload();
    if (p.getString(_leaseKey)?.split('|').first == _owner) await p.remove(_leaseKey);
  }

  Future<SharedPreferences> get _prefs {
    final p = _prefsOverride;
    return p != null ? Future.syncValue(p) : SharedPreferences.getInstance();
  }

  Future<List<QueuedSend>> _load() async {
    if (_items != null) return _items!;
    return _items = await _readDisk();
  }

  /// The queue as stored, re-read: the chat head runs its own engine (and
  /// SendQueue) on the same prefs, so a cached copy may be behind.
  Future<List<QueuedSend>> _readDisk() async {
    final prefs = await _prefs;
    try {
      await prefs.reload();
    } on Object catch (_) {}
    final raw = prefs.getStringList(_key) ?? const [];
    final items = <QueuedSend>[];
    for (final s in raw) {
      try {
        items.add(QueuedSend.fromJson((jsonDecode(s) as Map).cast<String, dynamic>()));
      } on Object catch (e) {
        debugPrint('SendQueue: dropping unreadable entry: $e');
      }
    }
    return items;
  }

  Future<void> _lock = Future.value();

  /// One change at a time, made to the stored list as it is now (another
  /// engine may have changed it), then saved.
  Future<T> _mutate<T>(FutureOr<T> Function(List<QueuedSend> items) change) {
    final run = _lock.then((_) async {
      final items = _items = await _readDisk();
      final out = await change(items);
      await _save();
      return out;
    });
    _lock = run.then((_) {}, onError: (Object _) {});
    return run;
  }

  Future<void> _save() async {
    final items = _items ?? const <QueuedSend>[];
    await (await _prefs).setStringList(_key, [for (final i in items) jsonEncode(i.toJson())]);
    _changes.add(items.length);
  }

  Future<void> _append(QueuedSend entry) => _mutate((items) => items.add(entry));

  /// Copies [source] into the queue's folder as `<id><ext>`.
  Future<String> _copy(String source, String id, {String fallbackExt = '.jpg'}) async {
    final folder = Directory('${(await _dir()).path}/send_queue');
    await folder.create(recursive: true);
    final dot = source.lastIndexOf('.');
    final slash = source.lastIndexOf(RegExp(r'[/\\]'));
    final ext = dot > slash && dot >= 0 ? source.substring(dot) : fallbackExt;
    return (await File(source).copy('${folder.path}/$id$ext')).path;
  }

  /// Keeps a chat send that can't go out as it is, marked failed: it stays
  /// (file and all) for "Tap to retry", and flushes skip it.
  Future<void> markFailed(String itemId, String reason) => _setFailed(itemId, reason);

  /// "Tap to retry": back to waiting, so the next flush sends it.
  Future<void> clearFailed(String itemId) => _setFailed(itemId, null);

  Future<void> _setFailed(String itemId, String? reason) => _mutate((items) {
    final i = items.indexWhere((e) => e.itemId == itemId);
    if (i < 0) return;
    final e = items[i];
    final data = {...e.data}..remove('failed');
    if (reason != null) data['failed'] = reason;
    items[i] = QueuedSend(
      itemId: e.itemId,
      pairId: e.pairId,
      uid: e.uid,
      queuedAt: e.queuedAt,
      kind: e.kind,
      file: e.file,
      request: e.request,
      data: data,
    );
  });

  /// [itemId] is still waiting (not sent, failed or thrown away).
  Future<bool> has(String itemId) async => (await _load()).any((e) => e.itemId == itemId);

  /// Waiting sends, oldest first (as stored now: the chat head may have
  /// added some).
  Future<List<QueuedSend>> items() async {
    await _lock;
    return List.unmodifiable(_items = await _readDisk());
  }

  /// Number of waiting sends for [uid]: now, then on every change.
  Stream<int> watchCount(String? uid) {
    // Failed chat sends wait for the user, not for a connection.
    int count(List<QueuedSend> l) => uid == null ? 0 : l.where((e) => e.uid == uid && e.failedReason == null).length;
    StreamSubscription<int>? changes;
    late final StreamController<int> out;
    out = StreamController<int>(
      onListen: () async {
        changes = _changes.stream.listen((_) => out.add(count(_items ?? const [])));
        final items = await _load();
        if (!out.isClosed) out.add(count(items));
      },
      onCancel: () => changes?.cancel(),
    );
    return out.stream;
  }

  /// [uid]'s waiting chat sends in [pairId], oldest first: now, then on
  /// every change.
  Stream<List<QueuedChat>> watchChat(String? uid, String? pairId) {
    List<QueuedChat> pick(List<QueuedSend> l) => [
      for (final e in l)
        if (uid != null && e.uid == uid && e.pairId == pairId && e.kind == QueuedKind.chat)
          (id: e.itemId, draft: e.chatDraft, queuedAt: e.queuedAt, error: e.failedReason),
    ];
    StreamSubscription<int>? changes;
    late final StreamController<List<QueuedChat>> out;
    out = StreamController<List<QueuedChat>>(
      onListen: () async {
        changes = _changes.stream.listen((_) => out.add(pick(_items ?? const [])));
        final items = await _load();
        if (!out.isClosed) out.add(pick(items));
      },
      onCancel: () => changes?.cancel(),
    );
    return out.stream;
  }

  /// Queues a photo, note, doodle or location (with a copy of its image).
  Future<QueuedSend> add({
    required String itemId,
    required String pairId,
    required String uid,
    required SendRequest request,
  }) async {
    final copy = await _copy(request.imagePath, itemId);
    final entry = QueuedSend(
      itemId: itemId,
      pairId: pairId,
      uid: uid,
      file: copy,
      // Retries upload the queue's copy, never the screen's temp render.
      request: SendRequest(
        type: request.type,
        imagePath: copy,
        caption: request.caption,
        text: request.text,
        noteStyle: request.noteStyle,
        geo: request.geo,
        saveToMemories: request.saveToMemories,
        secret: request.secret,
      ),
      queuedAt: DateTime.now(),
    );
    await _append(entry);
    return entry;
  }

  /// Queues a chat photo, snap or voice message with message id [messageId].
  Future<QueuedSend> addChat({
    required String messageId,
    required String pairId,
    required String uid,
    required ChatDraft draft,
  }) async {
    final source = draft.localPath;
    final entry = QueuedSend(
      itemId: messageId,
      pairId: pairId,
      uid: uid,
      kind: QueuedKind.chat,
      file: source == null
          ? null
          : await _copy(source, messageId, fallbackExt: draft.isImage ? '.jpg' : (draft.isVideo ? '.mp4' : '.m4a')),
      data: {
        'type': draft.type.name,
        'text': draft.text,
        'durationMs': draft.durationMs,
        'replyTo': draft.replyTo?.toJson(),
        'viewLimit': draft.viewLimit,
        'event': draft.event?.name,
        'ttl': draft.ttl?.name,
        'album': ?draft.album,
      },
      queuedAt: DateTime.now(),
    );
    await _append(entry);
    return entry;
  }

  /// Queues a tap of [tapKind] ('heart', 'love', ...).
  Future<QueuedSend> addTap({
    required String tapId,
    required String pairId,
    required String uid,
    required String tapKind,
  }) async {
    final entry = QueuedSend(
      itemId: tapId,
      pairId: pairId,
      uid: uid,
      kind: QueuedKind.tap,
      data: {'tapKind': tapKind},
      queuedAt: DateTime.now(),
    );
    await _append(entry);
    return entry;
  }

  // ------------------------------------------------- couldn't-send notes
  // Stored as {uid, failure} so each signed-in user sees only their own.

  Future<List<Map<String, dynamic>>> _loadFailed() async {
    final prefs = await _prefs;
    try {
      await prefs.reload();
    } on Object catch (_) {}
    final raw = prefs.getStringList(_failedKey) ?? const [];
    final out = <Map<String, dynamic>>[];
    for (final s in raw) {
      try {
        out.add((jsonDecode(s) as Map).cast<String, dynamic>());
      } on Object catch (_) {}
    }
    return out;
  }

  Future<void> _saveFailed(List<Map<String, dynamic>> list) async {
    await (await _prefs).setStringList(_failedKey, [for (final f in list) jsonEncode(f)]);
    _failedChanges.add(null);
  }

  /// Drops [entry] for good and remembers why, so the user can be told.
  Future<void> fail(QueuedSend entry, String reason) async {
    final list = await _loadFailed();
    list.add({
      'uid': entry.uid,
      'failure': FailedSend(id: entry.itemId, what: entry.what, reason: reason, at: DateTime.now()).toJson(),
    });
    await _saveFailed(list.length > _maxFailed ? list.sublist(list.length - _maxFailed) : list);
    await remove(entry.itemId);
  }

  /// [uid]'s couldn't-send notes, oldest first: now, then on every change.
  Stream<List<FailedSend>> watchFailed(String? uid) {
    Future<List<FailedSend>> current() async => uid == null
        ? const []
        : [
            for (final f in await _loadFailed())
              if (f['uid'] == uid) FailedSend.fromJson((f['failure'] as Map).cast<String, dynamic>()),
          ];
    StreamSubscription<void>? changes;
    late final StreamController<List<FailedSend>> out;
    out = StreamController<List<FailedSend>>(
      onListen: () async {
        changes = _failedChanges.stream.listen((_) async {
          final l = await current();
          if (!out.isClosed) out.add(l);
        });
        final l = await current();
        if (!out.isClosed) out.add(l);
      },
      onCancel: () => changes?.cancel(),
    );
    return out.stream;
  }

  /// Clears [uid]'s couldn't-send notes (the user dismissed them).
  Future<void> dismissFailed(String uid) async {
    final list = await _loadFailed();
    await _saveFailed([
      for (final f in list)
        if (f['uid'] != uid) f,
    ]);
  }

  /// Drops [itemId] (sent, or failed for good) and deletes its file copy.
  Future<void> remove(String itemId) async {
    final gone = await _mutate((items) {
      final gone = items.where((e) => e.itemId == itemId).toList();
      items.removeWhere((e) => e.itemId == itemId);
      return gone;
    });
    for (final e in gone) {
      final f = e.file;
      if (f == null) continue;
      try {
        await File(f).delete();
      } on Object catch (_) {}
    }
  }
}
