import 'dart:async';
import 'dart:convert';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/chat_library.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A star is a private pointer, never a saved copy or a TTL override.
bool libraryMessageVisible(
  ChatMessage message, {
  required String viewer,
  required Set<String> hidden,
  required DateTime now,
  bool viewingStateKnown = true,
}) =>
    (viewingStateKnown || message.ttl != ChatTtl.viewed || message.isSaved) &&
    !message.isDeleted &&
    !message.isExpired(now) &&
    !message.pending &&
    !message.uploading &&
    !message.isSnap &&
    !message.isEvent &&
    !message.hiddenFor.contains(viewer) &&
    !(hidden.contains(message.id) && message.ttl == ChatTtl.viewed && !message.isSaved);

String _normalized(String text) => text.toLowerCase().replaceAll(RegExp(r'\s+'), ' ').trim();

List<ChatMessage> findLibraryMessages(
  Iterable<ChatMessage> messages, {
  required String viewer,
  required Set<String> hidden,
  required DateTime now,
  bool viewingStateKnown = true,
  String query = '',
  MessageType? type,
}) {
  final needle = _normalized(query);
  final found = <String, ChatMessage>{};
  for (final message in messages) {
    if (libraryMessageVisible(
          message,
          viewer: viewer,
          hidden: hidden,
          now: now,
          viewingStateKnown: viewingStateKnown,
        ) &&
        (type == null || message.type == type) &&
        (needle.isEmpty || _normalized(message.text).contains(needle))) {
      found[message.id] = message;
    }
  }
  return found.values.toList()..sort((a, b) {
    final date = b.createdAt.compareTo(a.createdAt);
    return date == 0 ? b.id.compareTo(a.id) : date;
  });
}

final starredMessageIdsProvider = StreamProvider.autoDispose.family<Set<String>, String>(retry: (_, _) => null, (
  ref,
  pairId,
) {
  final uid = ref.watch(authUidProvider).value;
  if (uid == null) return Stream.value(<String>{});
  return ref.watch(backendProvider).watchStarredMessageIds(pairId);
});

// The caller supplies one stable family key for each sorted ID set.
final libraryMessagesByIdsProvider = StreamProvider.autoDispose
    .family<List<ChatMessage>, ({String pairId, String ids})>(retry: (_, _) => null, (ref, request) {
      final uid = ref.watch(authUidProvider).value;
      if (uid == null) return Stream.value(const <ChatMessage>[]);
      return ref
          .watch(backendProvider)
          .watchMessagesByIds(request.pairId, (jsonDecode(request.ids) as List).cast<String>().toSet());
    });

/// Every page remains live while the sheet is open, so deletes and hides are
/// reflected in results. New messages above the initial anchor need Refresh.
class ChatHistoryBrowser extends ChangeNotifier {
  ChatHistoryBrowser(this.backend, this.pairId);
  final CloserBackend backend;
  final String pairId;
  final _pages = <ChatHistoryPage?>[];
  final _subscriptions = <StreamSubscription<ChatHistoryPage>>[];
  final _waiters = <Completer<void>>[];
  final _deadlines = <Timer>[];
  ChatHistoryCursor? _anchor;
  int _generation = 0;
  bool _disposed = false;
  bool starting = false;
  bool failed = false;

  List<ChatMessage> get messages => [for (final page in _pages) ...?page?.messages];
  bool get loading => starting || _pages.any((page) => page == null);
  bool get hasMore => _pages.isNotEmpty && _pages.last?.hasMore == true;
  bool get fromCache => _pages.any((page) => page?.fromCache == true);

  Future<void> start() async {
    if (_disposed) return;
    final generation = ++_generation;
    starting = true;
    failed = false;
    final subscriptions = List.of(_subscriptions);
    _subscriptions.clear();
    for (final subscription in subscriptions) {
      await subscription.cancel();
    }
    if (_disposed || generation != _generation) return;
    _subscriptions.clear();
    for (final timer in _deadlines) {
      timer.cancel();
    }
    _deadlines.clear();
    for (final waiter in _waiters) {
      if (!waiter.isCompleted) waiter.complete();
    }
    _waiters.clear();
    _pages.clear();
    notifyListeners();
    try {
      final anchor = await backend.chatHistoryAnchor(pairId).timeout(const Duration(seconds: 12));
      if (_disposed || generation != _generation) return;
      _anchor = anchor;
      starting = false;
      if (anchor != null) await _listenPage(null, generation);
    } on Object {
      if (_disposed || generation != _generation) return;
      failed = true;
      starting = false;
    }
    if (!_disposed && generation == _generation) notifyListeners();
  }

  Future<void> older() async {
    if (_disposed || loading || failed || !hasMore) return;
    await _listenPage(_pages.last!.last, _generation);
  }

  Future<void> _listenPage(ChatHistoryCursor? before, int generation) async {
    final index = _pages.length;
    _pages.add(null);
    final waiter = Completer<void>();
    _waiters.add(waiter);
    notifyListeners();
    final deadline = Timer(const Duration(seconds: 12), () {
      if (_disposed || generation != _generation || waiter.isCompleted) return;
      _pages[index] = const ChatHistoryPage(messages: []);
      failed = true;
      waiter.complete();
      notifyListeners();
    });
    _deadlines.add(deadline);
    void failure() {
      if (_disposed || generation != _generation) return;
      deadline.cancel();
      _pages[index] = const ChatHistoryPage(messages: []);
      failed = true;
      if (!waiter.isCompleted) waiter.complete();
      notifyListeners();
    }

    try {
      _subscriptions.add(
        backend
            .watchChatHistoryPage(pairId, anchor: _anchor!, before: before)
            .listen(
              (page) {
                if (_disposed || generation != _generation) return;
                deadline.cancel();
                _pages[index] = page;
                if (!waiter.isCompleted) waiter.complete();
                notifyListeners();
              },
              onError: (Object error, StackTrace stack) {
                // Never keep showing a stale page after a permission/read error.
                failure();
              },
              onDone: () {
                if (!waiter.isCompleted) failure();
              },
            ),
      );
    } on Object {
      failure();
    }
    await waiter.future;
  }

  @override
  void dispose() {
    _disposed = true;
    _generation++;
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
    for (final timer in _deadlines) {
      timer.cancel();
    }
    for (final waiter in _waiters) {
      if (!waiter.isCompleted) waiter.complete();
    }
    super.dispose();
  }
}
