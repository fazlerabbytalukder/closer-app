import 'package:closer_app/core/models/models.dart';

/// Names shared with the Cloud Functions (functions/src): the `type` of each
/// push, which Android also uses as the tag of the notification it shows.
///
/// A notice the running app shows itself (LiveSync) uses the same tag (and
/// id 0), so it replaces the server's push of the same event instead of
/// both showing. test/push_types_test.dart checks every name here still
/// exists on the server side.
abstract final class PushTypes {
  // Notifications the server sends and LiveSync may show too.
  static const questionRevealed = 'question_revealed';
  static const missMeterRevealed = 'miss_meter_revealed';
  static const missMeterAnswered = 'miss_meter_answered';
  static const goodnight = 'goodnight';
  static const gameTurn = 'game_turn';
  static const gameDone = 'game_done';
  static String unlocked(CapsuleKind kind) => '${kind.name}_unlocked';

  // Data pushes the app handles itself (fcm_background.dart).
  static const item = 'item';

  /// The sender took an item back and nothing of theirs replaces it.
  static const itemRemoved = 'item_removed';
  static const tap = 'tap';
  static const chat = 'chat';
  static const chatUnsend = 'chat_unsend';
  static const call = 'call';
  static const callEnd = 'call_end';

  /// You answered on one phone: the others stop ringing.
  static const callAnswered = 'call_answered';
  static const callNudge = 'call_nudge';
  static const unpaired = 'unpaired';

  /// A calendar event that rings as an alarm changed: set alarms again.
  static const eventAlarm = 'event_alarm';

  /// Every name above, for the test.
  static List<String> get all => [
    questionRevealed,
    missMeterRevealed,
    missMeterAnswered,
    goodnight,
    gameTurn,
    gameDone,
    for (final k in CapsuleKind.values) unlocked(k),
    item,
    itemRemoved,
    tap,
    chat,
    chatUnsend,
    call,
    callEnd,
    callAnswered,
    callNudge,
    unpaired,
    eventAlarm,
  ];
}

/// The missed call notification's id (apart from the chat's 1007).
const missedCallNoticeId = 1008;

/// The partner's messages in the plain chat notification (no chat head),
/// "id\ttext", oldest first: it lists the last few, not only the newest.
const plainChatLinesKey = 'plain_chat_lines';
