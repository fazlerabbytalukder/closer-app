import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';

/// What the "Always with me" widget shows: a memory photo that changes every
/// day, a romantic line of the day, and how long since you last met.
abstract final class AlwaysWithMe {
  static const _couple = [
    'You’re my favourite place to be 💞',
    'Every day with you is my favourite day',
    'Distance means so little when you mean so much',
    'I carry your heart with me ✨',
    'Home is wherever you are 🏡',
    'You make ordinary days feel special',
    'Still choosing you, every single day',
    'My heart is wherever you are 💗',
    'Counting down to our next hug 🤗',
    'You + me = my favourite story 📖',
  ];

  static const _friends = [
    'Friends like you are rare ✨',
    'Partner in crime, always 🤝',
    'Life is better with you in it',
    'My favourite person to laugh with 😂',
    'Distance can’t touch this friendship',
    'You’re stuck with me forever 💛',
    'Every adventure is better with you',
    'Thanks for being you 🌻',
  ];

  static int _dayIndex(DateTime d) => DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/ 86400000;

  /// How long a partner's tap shows instead of the day's line.
  static const tapShownFor = Duration(hours: 24);

  /// The line of the day. A partner tap from the last 24 h wins.
  static String message({
    required PairMode mode,
    required DateTime now,
    AppLocalizations? l10n,
    String partnerName = '',
    Tap? partnerTap,
  }) {
    final l = l10n ?? englishL10n;
    if (partnerTap != null && now.difference(partnerTap.createdAt) < tapShownFor) {
      final who = partnerName.isEmpty ? l.content('Your person') : partnerName;
      return '${l.tapLine(partnerTap.info.id, who)} ${partnerTap.info.emojiFor(mode)}';
    }
    final lines = mode == PairMode.couple ? _couple : _friends;
    return l.content(lines[_dayIndex(now) % lines.length]);
  }

  /// A memory photo for today, stable for the whole day. Prefers what your
  /// partner sent; falls back to anything saved to Memories.
  static Item? memoryOfTheDay(List<Item> items, {required String partnerUid, required DateTime now}) {
    bool usable(Item i) =>
        i.saveToMemories && i.thumbPath != null && (i.type == ItemType.photo || i.type == ItemType.location);
    // A memory, not today's photo (it's on the other widget already).
    final today = DateTime(now.year, now.month, now.day);
    bool older(Item i) => i.createdAt.isBefore(today);
    var pool = items.where((i) => usable(i) && older(i) && i.senderId == partnerUid).toList();
    if (pool.isEmpty) pool = items.where((i) => usable(i) && older(i)).toList();
    if (pool.isEmpty) pool = items.where(usable).toList();
    if (pool.isEmpty) return null;
    // By a hash of the day over the ids, not an index into the list: a new
    // photo or a longer list doesn't move it (LiveSync also keeps the day's
    // pick, see there).
    final day = _dayIndex(now);
    // FNV-1a: the same on every run (Object.hash isn't).
    int score(Item i) {
      var h = 0x811c9dc5;
      for (final c in '${i.id}#$day'.codeUnits) {
        h = ((h ^ c) * 0x01000193) & 0xffffffff;
      }
      return h;
    }

    return pool.reduce((a, b) => score(a) <= score(b) ? a : b);
  }

  /// "Together right now", "Saw each other 5 h ago", "12 days since we met".
  /// Mirrors AlwaysWithMeWidget.sinceLabel in Kotlin.
  static String sinceLabel(DateTime? lastMet, DateTime now, {PairMode mode = PairMode.couple, AppLocalizations? l10n}) {
    final l = l10n ?? englishL10n;
    if (lastMet == null) return l.asNever;
    final d = now.difference(lastMet);
    if (d.isNegative || d.inMinutes < 60) return l.asNow(mode.emoji);
    if (d.inHours < 24) return l.asHours(l.digits(d.inHours));
    return l.asDays(d.inDays);
  }
}
