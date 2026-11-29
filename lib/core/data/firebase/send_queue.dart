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
              noteStyle: j['noteStyle'] == null ? null : NoteStyle.fromJson((j['noteStyle'] as Map).cast<String, dynamic>()),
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
  );

  /// For [QueuedKind.tap].
  String get tapKind => data['tapKind'] as String? ?? 'heart';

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

  final SharedPreferences? _prefsOverride;
  final Future<Directory> Function() _dir;
  final _changes = StreamController<int>.broadcast();
  List<QueuedSend>? _items;

  Future<SharedPreferences> get _prefs {
    final p = _prefsOverride;
    return p != null ? Future.value(p) : SharedPreferences.getInstance();
  }

  Future<List<QueuedSend>> _load() async {
    if (_items != null) return _items!;
    final raw = (await _prefs).getStringList(_key) ?? const [];
    final items = <QueuedSend>[];
    for (final s in raw) {
      try {
        items.add(QueuedSend.fromJson((jsonDecode(s) as Map).cast<String, dynamic>()));
      } on Object catch (e) {
        debugPrint('SendQueue: dropping unreadable entry: $e');
      }
    }
    return _items = items;
  }

  Future<void> _save() async {
    final items = _items ?? const <QueuedSend>[];
    await (await _prefs).setStringList(_key, [for (final i in items) jsonEncode(i.toJson())]);
    _changes.add(items.length);
  }

  Future<void> _append(QueuedSend entry) async {
    (await _load()).add(entry);
    await _save();
  }

  /// Copies [source] into the queue's folder as `<id><ext>`.
  Future<String> _copy(String source, String id, {String fallbackExt = '.jpg'}) async {
    final folder = Directory('${(await _dir()).path}/send_queue');
    await folder.create(recursive: true);
    final dot = source.lastIndexOf('.');
    final slash = source.lastIndexOf(RegExp(r'[/\\]'));
    final ext = dot > slash && dot >= 0 ? source.substring(dot) : fallbackExt;
    return (await File(source).copy('${folder.path}/$id$ext')).path;
  }

  /// Waiting sends, oldest first.
  Future<List<QueuedSend>> items() async => List.unmodifiable(await _load());

  /// Number of waiting sends for [uid]: now, then on every change.
  Stream<int> watchCount(String? uid) {
    int count(List<QueuedSend> l) => uid == null ? 0 : l.where((e) => e.uid == uid).length;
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
      file: source == null ? null : await _copy(source, messageId, fallbackExt: draft.isImage ? '.jpg' : '.m4a'),
      data: {
        'type': draft.type.name,
        'text': draft.text,
        'durationMs': draft.durationMs,
        'replyTo': draft.replyTo?.toJson(),
        'viewLimit': draft.viewLimit,
        'event': draft.event?.name,
        'ttl': draft.ttl?.name,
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

  /// Drops [itemId] (sent, or failed for good) and deletes its file copy.
  Future<void> remove(String itemId) async {
    final items = await _load();
    final gone = items.where((e) => e.itemId == itemId).toList();
    if (gone.isEmpty) return;
    items.removeWhere((e) => e.itemId == itemId);
    await _save();
    for (final e in gone) {
      final f = e.file;
      if (f == null) continue;
      try {
        await File(f).delete();
      } on Object catch (_) {}
    }
  }
}
