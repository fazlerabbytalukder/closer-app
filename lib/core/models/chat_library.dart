import 'package:closer_app/core/models/models.dart';
import 'package:flutter/foundation.dart';

/// Exact Firestore ordering values; milliseconds alone can skip messages
/// created in the same timestamp bucket. No message content is stored here.
@immutable
class ChatHistoryCursor {
  const ChatHistoryCursor(this.id, this.seconds, this.nanoseconds);
  factory ChatHistoryCursor.local(ChatMessage message) {
    final micros = message.createdAt.microsecondsSinceEpoch;
    return ChatHistoryCursor(message.id, micros ~/ 1000000, (micros % 1000000) * 1000);
  }
  final String id;
  final int seconds;
  final int nanoseconds;

  @override
  bool operator ==(Object other) =>
      other is ChatHistoryCursor && id == other.id && seconds == other.seconds && nanoseconds == other.nanoseconds;
  @override
  int get hashCode => Object.hash(id, seconds, nanoseconds);

  int compareTo(ChatHistoryCursor other) {
    final secondsOrder = seconds.compareTo(other.seconds);
    if (secondsOrder != 0) return secondsOrder;
    final nanosOrder = nanoseconds.compareTo(other.nanoseconds);
    return nanosOrder != 0 ? nanosOrder : id.compareTo(other.id);
  }
}

@immutable
class ChatHistoryPage {
  const ChatHistoryPage({required this.messages, this.last, this.hasMore = false, this.fromCache = false});
  final List<ChatMessage> messages;
  final ChatHistoryCursor? last;
  final bool hasMore;
  final bool fromCache;
}
