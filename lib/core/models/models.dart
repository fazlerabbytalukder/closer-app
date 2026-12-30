// Core data models for Duosy.
//
// These mirror the Firestore data model in the design plan (section 6).
// They are hand-written immutable classes with fromJson/toJson so they work
// identically for the local on-device backend and the Firebase backend.
// Dates are serialised as milliseconds since epoch (int).

import 'dart:convert';

import 'package:closer_app/core/models/zone_clock.dart';
import 'package:flutter/foundation.dart';

export 'zone_clock.dart';

DateTime? _date(Object? v) {
  if (v == null) return null;
  if (v is int) return DateTime.fromMillisecondsSinceEpoch(v);
  if (v is String) return DateTime.tryParse(v);
  // Firestore Timestamp (duck-typed so models stay Firebase-free).
  try {
    return (v as dynamic).toDate() as DateTime;
  } on Object {
    return null;
  }
}

int? _ms(DateTime? d) => d?.millisecondsSinceEpoch;

Map<String, dynamic> _map(Object? v) => v is Map ? Map<String, dynamic>.from(v) : <String, dynamic>{};

enum PairMode {
  couple,
  friends;

  /// The two of you as an emoji. Best friends get no couple hearts.
  String get emoji => this == friends ? '👯' : '💞';

  /// Ends a warm line ("Sam unwrapped it 💗").
  String get warm => this == friends ? '✨' : '💗';

  /// A letter, or something else on its way.
  String get post => this == friends ? '📬' : '💌';

  static PairMode parse(Object? v) => v == 'friends' ? PairMode.friends : PairMode.couple;
}

/// Today's free sends used (net of bonus sends) and when that resets.
/// [bonusUsed]: today's "watch an ad for more" was used (one a day).
typedef SendsToday = ({int used, DateTime? resetsAt, bool bonusUsed});

/// What one person calls the other ("my girlfriend", "my best friend").
/// Each member picks their own label for the partner.
@immutable
class RelationLabel {
  const RelationLabel(this.id, this.title, this.emoji, this.mode);

  final String id;
  final String title;
  final String emoji;
  final PairMode mode;

  static const all = <RelationLabel>[
    RelationLabel('girlfriend', 'Girlfriend', '💕', PairMode.couple),
    RelationLabel('boyfriend', 'Boyfriend', '💙', PairMode.couple),
    RelationLabel('partner', 'Partner', '💞', PairMode.couple),
    RelationLabel('wife', 'Wife', '💍', PairMode.couple),
    RelationLabel('husband', 'Husband', '💍', PairMode.couple),
    RelationLabel('fiance', 'Fiancé(e)', '💎', PairMode.couple),
    RelationLabel('best_friend', 'Best friend', '👯', PairMode.friends),
    RelationLabel('bff', 'BFF', '✨', PairMode.friends),
    RelationLabel('bestie', 'Bestie', '🤗', PairMode.friends),
    RelationLabel('sibling', 'Sibling', '🧡', PairMode.friends),
  ];

  static List<RelationLabel> forMode(PairMode mode) => all.where((l) => l.mode == mode).toList();

  static RelationLabel? byId(String? id) {
    for (final l in all) {
      if (l.id == id) return l;
    }
    return null;
  }

  /// A label only makes sense for its own mode (a "girlfriend" in a
  /// best-friends pair is dropped).
  static String? validFor(String? id, PairMode mode) {
    final l = byId(id);
    return l != null && l.mode == mode ? l.id : null;
  }
}

enum ItemType {
  photo,
  note,
  doodle,

  /// Camera photo stamped with where it was taken (see [GeoTag]).
  location;

  static ItemType parse(Object? v) => ItemType.values.firstWhere((t) => t.name == v, orElse: () => photo);
}

@immutable
class Mood {
  const Mood({required this.emoji, required this.label, required this.updatedAt});

  factory Mood.fromJson(Map<String, dynamic> j) => Mood(
    emoji: drawableEmoji(j['emoji'] as String? ?? '🙂'),
    label: _typed(j['label']),
    updatedAt: _date(j['updatedAt']) ?? DateTime.now(),
  );

  final String emoji;
  final String label;
  final DateTime updatedAt;

  /// How long a mood is shown to the partner: a feeling from days ago isn't
  /// how they feel now.
  static const shownFor = Duration(hours: 24);

  /// [mood] if it was set within [shownFor] of [now], else null.
  static Mood? current(Mood? mood, DateTime now) =>
      mood != null && now.difference(mood.updatedAt) < shownFor ? mood : null;

  Map<String, dynamic> toJson() => {'emoji': emoji, 'label': label, 'updatedAt': _ms(updatedAt)};
}

@immutable
class StatusText {
  const StatusText({required this.text, required this.updatedAt});

  factory StatusText.fromJson(Map<String, dynamic> j) =>
      StatusText(text: _typed(j['text']), updatedAt: _date(j['updatedAt']) ?? DateTime.now());

  final String text;
  final DateTime updatedAt;

  Map<String, dynamic> toJson() => {'text': text, 'updatedAt': _ms(updatedAt)};
}

@immutable
class NotificationPrefs {
  const NotificationPrefs({
    this.taps = true,
    this.questions = true,
    this.reminders = true,
    this.chat = true,
    this.quietStart,
    this.quietEnd,
  });

  factory NotificationPrefs.fromJson(Map<String, dynamic> j) {
    final quiet = _map(j['quietHours']);
    return NotificationPrefs(
      taps: j['taps'] as bool? ?? true,
      questions: j['questions'] as bool? ?? true,
      reminders: j['reminders'] as bool? ?? true,
      chat: j['chat'] as bool? ?? true,
      quietStart: quiet['start'] as int?,
      quietEnd: quiet['end'] as int?,
    );
  }

  final bool taps;
  final bool questions;
  final bool reminders;

  /// Chat messages and goodnights.
  final bool chat;

  /// Quiet hours as hour-of-day (0-23), both null when disabled.
  final int? quietStart;
  final int? quietEnd;

  NotificationPrefs copyWith({
    bool? taps,
    bool? questions,
    bool? reminders,
    bool? chat,
    int? Function()? quietStart,
    int? Function()? quietEnd,
  }) => NotificationPrefs(
    taps: taps ?? this.taps,
    questions: questions ?? this.questions,
    reminders: reminders ?? this.reminders,
    chat: chat ?? this.chat,
    quietStart: quietStart != null ? quietStart() : this.quietStart,
    quietEnd: quietEnd != null ? quietEnd() : this.quietEnd,
  );

  Map<String, dynamic> toJson() => {
    'taps': taps,
    'questions': questions,
    'reminders': reminders,
    'chat': chat,
    'quietHours': {'start': quietStart, 'end': quietEnd},
  };
}

@immutable
class AppUser {
  const AppUser({
    required this.uid,
    required this.displayName,
    required this.createdAt,
    this.photoUrl,
    this.pairId,
    this.mood,
    this.status,
    this.ageConfirmed18 = false,
    this.notificationPrefs = const NotificationPrefs(),
    this.locale = 'en',
    this.timezone = 'UTC',
    this.pendingMode,
    this.pendingLabel,
  });

  factory AppUser.fromJson(String uid, Map<String, dynamic> j) => AppUser(
    uid: uid,
    displayName: _typed(j['displayName']),
    photoUrl: j['photoUrl'] as String?,
    pairId: j['pairId'] as String?,
    mood: j['mood'] == null ? null : Mood.fromJson(_map(j['mood'])),
    status: j['status'] == null ? null : StatusText.fromJson(_map(j['status'])),
    ageConfirmed18: j['ageConfirmed18'] as bool? ?? false,
    notificationPrefs: NotificationPrefs.fromJson(_map(j['notificationPrefs'])),
    locale: j['locale'] as String? ?? 'en',
    timezone: j['timezone'] as String? ?? 'UTC',
    pendingMode: j['pendingMode'] == null ? null : PairMode.parse(j['pendingMode']),
    pendingLabel: j['pendingLabel'] as String?,
    createdAt: _date(j['createdAt']) ?? DateTime.now(),
  );

  final String uid;
  final String displayName;

  /// Remote URL (Firebase) or local file path (local backend).
  final String? photoUrl;
  final String? pairId;
  final Mood? mood;
  final StatusText? status;
  final bool ageConfirmed18;
  final NotificationPrefs notificationPrefs;
  final String locale;
  final String timezone;

  /// Mode chosen during onboarding, before the pair exists.
  final PairMode? pendingMode;

  /// [RelationLabel] id chosen during onboarding ("they are my …"), copied
  /// into [Pair.relationLabels] when the pair is created.
  final String? pendingLabel;
  final DateTime createdAt;

  /// Google sign-in already fills the name, so the 18+ confirmation is what
  /// keeps the profile step (and its checkbox) from being skipped.
  bool get hasProfile => displayName.trim().isNotEmpty && ageConfirmed18;
  bool get isPaired => pairId != null;

  Map<String, dynamic> toJson() => {
    'displayName': displayName,
    'photoUrl': photoUrl,
    'pairId': pairId,
    'mood': mood?.toJson(),
    'status': status?.toJson(),
    'ageConfirmed18': ageConfirmed18,
    'notificationPrefs': notificationPrefs.toJson(),
    'locale': locale,
    'timezone': timezone,
    'pendingMode': pendingMode?.name,
    'pendingLabel': pendingLabel,
    'createdAt': _ms(createdAt),
  };
}

@immutable
class Invite {
  const Invite({
    required this.code,
    required this.inviterUid,
    required this.mode,
    required this.expiresAt,
    this.usedBy,
  });

  factory Invite.fromJson(String code, Map<String, dynamic> j) => Invite(
    code: code,
    inviterUid: j['inviterUid'] as String? ?? '',
    mode: PairMode.parse(j['mode']),
    expiresAt: _date(j['expiresAt']) ?? DateTime.now(),
    usedBy: j['usedBy'] as String?,
  );

  final String code;
  final String inviterUid;
  final PairMode mode;
  final DateTime expiresAt;
  final String? usedBy;

  /// Public invite link (Android App Link on our own domain).
  String get link => 'https://duosy-f5bc2.web.app/i/$code';

  Map<String, dynamic> toJson() => {
    'inviterUid': inviterUid,
    'mode': mode.name,
    'expiresAt': _ms(expiresAt),
    'usedBy': usedBy,
  };
}

@immutable
class LatestItem {
  const LatestItem({
    required this.itemId,
    required this.type,
    required this.sentAt,
    this.thumbPath,
    this.caption = '',
    this.secret = false,
  });

  factory LatestItem.fromJson(Map<String, dynamic> j) => LatestItem(
    itemId: j['itemId'] as String? ?? '',
    type: ItemType.parse(j['type']),
    thumbPath: j['thumbPath'] as String?,
    caption: _typed(j['caption']),
    secret: j['secret'] as bool? ?? false,
    sentAt: _date(j['sentAt']) ?? DateTime.now(),
  );

  final String itemId;
  final ItemType type;
  final String? thumbPath;
  final String caption;

  /// Sent by a secret admirer and not revealed yet.
  final bool secret;
  final DateTime sentAt;

  Map<String, dynamic> toJson() => {
    'itemId': itemId,
    'type': type.name,
    'thumbPath': thumbPath,
    'caption': caption,
    'secret': secret,
    'sentAt': _ms(sentAt),
  };
}

@immutable
class Streak {
  const Streak({
    this.count = 0,
    this.best = 0,
    this.lastBothActiveDate,
    this.freezesLeft = 1,
    this.freezesMonth,
    this.activeToday = const [],
    this.activeDate,
    this.checkedThrough,
    this.lastFrozeDate,
    this.frozenDates = const [],
    this.lostCount = 0,
    this.brokeDate,
  });

  factory Streak.fromJson(Map<String, dynamic> j) => Streak(
    count: j['count'] as int? ?? 0,
    best: j['best'] as int? ?? 0,
    lastBothActiveDate: j['lastBothActiveDate'] as String?,
    freezesLeft: j['freezesLeft'] as int? ?? 1,
    freezesMonth: j['freezesMonth'] as String?,
    activeToday: (j['activeToday'] as List?)?.cast<String>() ?? const [],
    activeDate: j['activeDate'] as String?,
    checkedThrough: j['checkedThrough'] as String?,
    lastFrozeDate: j['lastFrozeDate'] as String?,
    frozenDates: (j['frozenDates'] as List?)?.whereType<String>().toList() ?? const [],
    lostCount: j['lostCount'] as int? ?? 0,
    brokeDate: j['brokeDate'] as String?,
  );

  /// Freezes granted each month (they don't carry over).
  static int monthlyFreezes({required bool plus}) => plus ? 3 : 1;

  final int count;
  final int best;

  /// yyyy-mm-dd in the pair's timezone.
  final String? lastBothActiveDate;
  final int freezesLeft;

  /// yyyy-mm the freezes were last refilled.
  final String? freezesMonth;

  /// Member uids who interacted on [activeDate].
  final List<String> activeToday;

  /// The day [activeToday] belongs to. Older docs may not have it.
  final String? activeDate;

  /// Last finished day the rules have settled (yyyy-mm-dd).
  final String? checkedThrough;

  /// Most recent missed day a freeze covered.
  final String? lastFrozeDate;

  /// Recent days freezes covered (newest last).
  final List<String> frozenDates;

  /// Length of the streak that last broke, and the day it broke.
  final int lostCount;
  final String? brokeDate;

  /// The days (yyyy-mm-dd) the running streak counts: [count] days back
  /// from the last day you both showed up. A day a freeze covered isn't one
  /// of them, so the streak reaches back past it.
  Set<String> countedDays() {
    final last = parseDayKey(lastBothActiveDate);
    if (last == null || count <= 0) return const {};
    final days = <String>{};
    // Calendar days, not 24-hour steps (daylight saving).
    for (var back = 0; days.length < count && back < count + 31; back++) {
      final key = dayKey(DateTime(last.year, last.month, last.day - back));
      if (key != lastFrozeDate && !frozenDates.contains(key)) days.add(key);
    }
    return days;
  }

  /// The missed days (yyyy-mm-dd) a freeze covered: the streak went on
  /// without counting them. Not the ones before it broke after all.
  Set<String> frozenDays() => {
    for (final d in {...frozenDates, ?lastFrozeDate})
      if (brokeDate == null || d.compareTo(brokeDate!) > 0) d,
  };

  /// Who has shown up on [today]; empty if [activeToday] is from another day.
  List<String> activeOn(String today) => activeDate == null || activeDate == today ? activeToday : const [];

  bool bothActiveOn(String today) => lastBothActiveDate == today;

  /// Full years of daily streak ("blooms") after the plant is fully grown.
  int get years => count ~/ 365;

  Streak copyWith({
    int? count,
    int? best,
    String? lastBothActiveDate,
    int? freezesLeft,
    String? freezesMonth,
    List<String>? activeToday,
    String? activeDate,
    String? checkedThrough,
    String? lastFrozeDate,
    List<String>? frozenDates,
    int? lostCount,
    String? brokeDate,
  }) => Streak(
    count: count ?? this.count,
    best: best ?? this.best,
    lastBothActiveDate: lastBothActiveDate ?? this.lastBothActiveDate,
    freezesLeft: freezesLeft ?? this.freezesLeft,
    freezesMonth: freezesMonth ?? this.freezesMonth,
    activeToday: activeToday ?? this.activeToday,
    activeDate: activeDate ?? this.activeDate,
    checkedThrough: checkedThrough ?? this.checkedThrough,
    lastFrozeDate: lastFrozeDate ?? this.lastFrozeDate,
    frozenDates: frozenDates ?? this.frozenDates,
    lostCount: lostCount ?? this.lostCount,
    brokeDate: brokeDate ?? this.brokeDate,
  );

  Map<String, dynamic> toJson() => {
    'count': count,
    'best': best,
    'lastBothActiveDate': lastBothActiveDate,
    'freezesLeft': freezesLeft,
    'freezesMonth': freezesMonth,
    'activeToday': activeToday,
    'activeDate': activeDate,
    'checkedThrough': checkedThrough,
    'lastFrozeDate': lastFrozeDate,
    'frozenDates': frozenDates,
    'lostCount': lostCount,
    'brokeDate': brokeDate,
  };
}

enum PlantHealth {
  healthy,
  wilted;

  static PlantHealth parse(Object? v) => v == 'wilted' ? PlantHealth.wilted : PlantHealth.healthy;
}

@immutable
class Plant {
  const Plant({this.stage = 0, this.health = PlantHealth.healthy, this.species = 'sprout'});

  factory Plant.fromJson(Map<String, dynamic> j) => Plant(
    stage: j['stage'] as int? ?? 0,
    health: PlantHealth.parse(j['health']),
    species: j['species'] as String? ?? 'sprout',
  );

  /// Streak milestones at which the plant grows one stage (plan F8).
  static const milestones = [1, 3, 7, 14, 30, 60, 100, 365];
  static const maxStage = 8;

  static int stageForStreak(int streak) => milestones.where((m) => streak >= m).length;

  /// Stage names shown under the plant.
  static const stageNames = [
    'Seed',
    'Sprout',
    'Seedling',
    'Young plant',
    'Growing plant',
    'Leafy plant',
    'Budding plant',
    'Flowering plant',
    'Full bloom',
  ];

  final int stage;
  final PlantHealth health;
  final String species;

  bool get fullyGrown => stage >= maxStage;

  /// Streak length needed for the next stage. The plant never shrinks, so
  /// after a break it grows again only once the streak passes the milestone
  /// of its current stage. Null when fully grown.
  int? get nextGrowthAt => fullyGrown ? null : milestones[stage];

  Map<String, dynamic> toJson() => {'stage': stage, 'health': health.name, 'species': species};
}

@immutable
class Premium {
  const Premium({this.active = false, this.ownerUid, this.expiresAt});

  factory Premium.fromJson(Map<String, dynamic> j) => Premium(
    active: j['active'] as bool? ?? false,
    ownerUid: j['ownerUid'] as String?,
    expiresAt: _date(j['expiresAt']),
  );

  final bool active;
  final String? ownerUid;
  final DateTime? expiresAt;

  Map<String, dynamic> toJson() => {
    'active': active,
    'source': 'subscription',
    'ownerUid': ownerUid,
    'expiresAt': _ms(expiresAt),
  };
}

@immutable
class PairStats {
  const PairStats({this.itemsSent = 0, this.questionsAnswered = 0, this.tapsSent = 0, this.goodnightsBoth = 0});

  factory PairStats.fromJson(Map<String, dynamic> j) => PairStats(
    itemsSent: j['itemsSent'] as int? ?? 0,
    questionsAnswered: j['questionsAnswered'] as int? ?? 0,
    tapsSent: j['tapsSent'] as int? ?? 0,
    goodnightsBoth: j['goodnightsBoth'] as int? ?? 0,
  );

  final int itemsSent;
  final int questionsAnswered;
  final int tapsSent;

  /// Nights both of you said goodnight, counted by the server.
  final int goodnightsBoth;

  Map<String, dynamic> toJson() => {
    'itemsSent': itemsSent,
    'questionsAnswered': questionsAnswered,
    'tapsSent': tapsSent,
    'goodnightsBoth': goodnightsBoth,
  };
}

@immutable
class Pair {
  const Pair({
    required this.id,
    required this.memberIds,
    required this.mode,
    required this.pairedAt,
    this.latestItemByUser = const {},
    this.lastTapByUser = const {},
    this.streak = const Streak(),
    this.plant = const Plant(),
    this.premium = const Premium(),
    this.widgetTheme = const {},
    this.stats = const PairStats(),
    this.timezone = 'UTC',
    this.anniversary,
    this.relationLabels = const {},
    this.nicknames = const {},
    this.lastMetAt,
    this.dateGoal,
    this.chatTtl = ChatTtl.fallback,
    this.chatTtlBy,
    this.gameSchedule = const GameSchedule(),
    this.questionPack = 'everyday',
    this.questionCursor = const {},
    this.questionPlan,
  });

  factory Pair.fromJson(String id, Map<String, dynamic> j) => Pair(
    id: id,
    memberIds: (j['memberIds'] as List?)?.cast<String>() ?? const [],
    mode: PairMode.parse(j['mode']),
    pairedAt: _date(j['pairedAt']) ?? DateTime.now(),
    latestItemByUser: _map(j['latestItemByUser']).map((k, v) => MapEntry(k, LatestItem.fromJson(_map(v)))),
    lastTapByUser: {for (final e in _map(j['lastTapByUser']).entries) e.key: ?_date(e.value)},
    streak: Streak.fromJson(_map(j['streak'])),
    plant: Plant.fromJson(_map(j['plant'])),
    premium: Premium.fromJson(_map(j['premium'])),
    widgetTheme: _map(j['widgetTheme']).cast<String, String>(),
    stats: PairStats.fromJson(_map(j['stats'])),
    timezone: j['timezone'] as String? ?? 'UTC',
    // The day itself (anniversaryKey), so both partners see the same date
    // whatever their timezones; older pairs only have the timestamp.
    anniversary: parseDayKey(j['anniversaryKey']) ?? _date(j['anniversary']),
    relationLabels: _map(j['relationLabels']).cast<String, String>(),
    nicknames: _map(j['nicknames']).cast<String, String>(),
    lastMetAt: _date(j['lastMetAt']),
    dateGoal: j['dateGoal'] == null ? null : DateGoal.fromJson(_map(j['dateGoal'])),
    chatTtl: ChatTtl.parse(j['chatTtl']),
    chatTtlBy: j['chatTtlBy'] as String?,
    gameSchedule: j['gameSchedule'] is Map ? GameSchedule.fromJson(_map(j['gameSchedule'])) : const GameSchedule(),
    questionPack: j['questionPack'] as String? ?? 'everyday',
    questionCursor: {
      for (final e in _map(j['questionCursor']).entries)
        if (e.value is num) e.key: (e.value as num).toInt(),
    },
    questionPlan: (j['questionPlan'] as num?)?.toInt(),
  );

  final String id;
  final List<String> memberIds;
  final PairMode mode;
  final DateTime pairedAt;
  final Map<String, LatestItem> latestItemByUser;

  /// uid → when that member last sent a heart tap (written by sendTap).
  final Map<String, DateTime> lastTapByUser;
  final Streak streak;
  final Plant plant;
  final Premium premium;
  final Map<String, String> widgetTheme;
  final PairStats stats;
  final String timezone;

  /// "Together since" (couples) / "Friends since" date, set by either member.
  final DateTime? anniversary;

  /// uid → [RelationLabel] id: what that member calls their partner.
  final Map<String, String> relationLabels;

  /// uid → the nickname that member uses for their partner ("Babe").
  final Map<String, String> nicknames;

  /// When the two last saw each other in person (set by either member,
  /// shown on the "Always with me" widget).
  final DateTime? lastMetAt;

  /// "2 dates a month" — shared, set by either member.
  final DateGoal? dateGoal;

  /// Disappearing messages for new chat messages (default: 24 hours).
  final ChatTtl chatTtl;

  /// Who last set [chatTtl]. Only they can change it again; the partner
  /// sees it and has to ask them. Null: never set, so either can.
  final String? chatTtlBy;

  /// "How well do you know me?" games sent on a schedule.
  final GameSchedule gameSchedule;

  /// The daily question pack the pair picked; the next question comes from it.
  final String questionPack;

  /// pack id → how many days of that pack the pair has had (written by the
  /// server). Only meaningful on [questionPlan] 2, the 365-day packs.
  final Map<String, int> questionCursor;
  final int? questionPlan;

  /// Where the pair is in [packId]'s year ("Day 72 of 365"), or null if they
  /// haven't started it (or are still on the old plan).
  ({int day, int year})? packProgress(String packId, {int perYear = 365}) {
    if (questionPlan != 2) return null;
    final n = questionCursor[packId] ?? 0;
    if (n < 1) return null;
    return (day: (n - 1) % perYear + 1, year: (n - 1) ~/ perYear + 1);
  }

  /// Whether [uid] may change the disappearing setting.
  bool canChangeChatTtl(String? uid) => uid != null && (chatTtlBy == null || chatTtlBy == uid);

  String partnerOf(String uid) => memberIds.firstWhere((m) => m != uid, orElse: () => '');

  /// What [uid] calls their partner, valid for the current mode.
  RelationLabel? labelBy(String uid) => RelationLabel.byId(RelationLabel.validFor(relationLabels[uid], mode));

  /// Whole days since [anniversary] (null when not set).
  int? daysTogether(DateTime now) {
    final a = anniversary;
    if (a == null) return null;
    // UTC dates: a local midnight-to-midnight span is 23 h after the clocks
    // go forward, which inDays would round down.
    final start = DateTime.utc(a.year, a.month, a.day);
    final today = DateTime.utc(now.year, now.month, now.day);
    return today.difference(start).inDays;
  }

  Map<String, dynamic> toJson() => {
    'memberIds': memberIds,
    'mode': mode.name,
    'pairedAt': _ms(pairedAt),
    'latestItemByUser': latestItemByUser.map((k, v) => MapEntry(k, v.toJson())),
    'lastTapByUser': lastTapByUser.map((k, v) => MapEntry(k, _ms(v))),
    'streak': streak.toJson(),
    'plant': plant.toJson(),
    'premium': premium.toJson(),
    'widgetTheme': widgetTheme,
    'stats': stats.toJson(),
    'timezone': timezone,
    'anniversary': _ms(anniversary),
    'anniversaryKey': anniversary == null ? null : dayKey(anniversary!),
    'relationLabels': relationLabels,
    'nicknames': nicknames,
    'lastMetAt': _ms(lastMetAt),
    'dateGoal': dateGoal?.toJson(),
    'chatTtl': chatTtl.name,
    'chatTtlBy': chatTtlBy,
    'gameSchedule': gameSchedule.toJson(),
    'questionPack': questionPack,
    'questionCursor': questionCursor,
    'questionPlan': ?questionPlan,
  };
}

/// Where a location item was taken. [place] is a human-readable name from
/// reverse geocoding (may be empty when offline).
@immutable
class GeoTag {
  const GeoTag({required this.lat, required this.lng, this.place = ''});

  factory GeoTag.fromJson(Map<String, dynamic> j) => GeoTag(
    lat: (j['lat'] as num?)?.toDouble() ?? 0,
    lng: (j['lng'] as num?)?.toDouble() ?? 0,
    place: j['place'] as String? ?? '',
  );

  static const maxPlace = 80;

  final double lat;
  final double lng;
  final String place;

  /// e.g. "23.81032° N, 90.41254° E".
  String get coords =>
      '${lat.abs().toStringAsFixed(5)}° ${lat >= 0 ? 'N' : 'S'}, '
      '${lng.abs().toStringAsFixed(5)}° ${lng >= 0 ? 'E' : 'W'}';

  Uri get mapsUri => Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');

  Map<String, dynamic> toJson() => {'lat': lat, 'lng': lng, 'place': place};
}

@immutable
class NoteStyle {
  const NoteStyle({required this.bg, required this.font});

  factory NoteStyle.fromJson(Map<String, dynamic> j) =>
      NoteStyle(bg: j['bg'] as String? ?? 'blush', font: j['font'] as String? ?? 'rounded');

  final String bg;
  final String font;

  Map<String, dynamic> toJson() => {'bg': bg, 'font': font};
}

@immutable
class Item {
  const Item({
    required this.id,
    required this.type,
    required this.senderId,
    required this.createdAt,
    this.storagePath,
    this.thumbPath,
    this.caption = '',
    this.text,
    this.noteStyle,
    this.geo,
    this.saveToMemories = true,
    this.reactions = const {},
    this.secret = false,
    this.revealedAt,
  });

  factory Item.fromJson(String id, Map<String, dynamic> j) => Item(
    id: id,
    type: ItemType.parse(j['type']),
    senderId: j['senderId'] as String? ?? '',
    storagePath: j['storagePath'] as String?,
    thumbPath: j['thumbPath'] as String?,
    caption: _typed(j['caption']),
    text: j['text'] == null ? null : _typed(j['text']),
    noteStyle: j['noteStyle'] == null ? null : NoteStyle.fromJson(_map(j['noteStyle'])),
    geo: j['geo'] == null ? null : GeoTag.fromJson(_map(j['geo'])),
    saveToMemories: j['saveToMemories'] as bool? ?? true,
    reactions: _map(j['reactions']).map((k, v) => MapEntry(k, drawableEmoji('$v'))),
    secret: j['secret'] as bool? ?? false,
    revealedAt: _date(j['revealedAt']),
    createdAt: _date(j['createdAt']) ?? DateTime.now(),
  );

  static const maxCaption = 40;

  final String id;
  final ItemType type;
  final String senderId;

  /// Full image: storage path (Firebase) or absolute local file (local).
  final String? storagePath;

  /// Widget-size thumbnail: storage path or absolute local file.
  final String? thumbPath;
  final String caption;

  /// Note text (notes are also rendered to an image for the widget).
  final String? text;
  final NoteStyle? noteStyle;

  /// Set for [ItemType.location] items.
  final GeoTag? geo;
  final bool saveToMemories;

  /// uid → one of [reactionEmojis].
  final Map<String, String> reactions;

  /// Sent by a "secret admirer": the receiver sees no name until the sender
  /// reveals it ([revealedAt]). With only two people in a pair this is a
  /// playful game, not real anonymity.
  final bool secret;
  final DateTime? revealedAt;
  final DateTime createdAt;

  /// Whether the sender should be hidden from [viewerUid].
  bool hidesSenderFrom(String? viewerUid) => secret && revealedAt == null && senderId != viewerUid;

  Item copyWith({Map<String, String>? reactions, DateTime? revealedAt}) => Item(
    id: id,
    type: type,
    senderId: senderId,
    storagePath: storagePath,
    thumbPath: thumbPath,
    caption: caption,
    text: text,
    noteStyle: noteStyle,
    geo: geo,
    saveToMemories: saveToMemories,
    reactions: reactions ?? this.reactions,
    secret: secret,
    revealedAt: revealedAt ?? this.revealedAt,
    createdAt: createdAt,
  );

  Map<String, dynamic> toJson() => {
    'type': type.name,
    'senderId': senderId,
    'storagePath': storagePath,
    'thumbPath': thumbPath,
    'caption': caption,
    'text': text,
    'noteStyle': noteStyle?.toJson(),
    'geo': geo?.toJson(),
    'saveToMemories': saveToMemories,
    'reactions': reactions,
    'secret': secret,
    'revealedAt': _ms(revealedAt),
    'createdAt': _ms(createdAt),
  };
}

/// One-tap affectionate messages ("I can't stop thinking about you").
/// [Tap.kind] stores the [id]. Keep ids in sync with `TAP_KINDS` in
/// functions/src/items.ts.
@immutable
class TapKind {
  const TapKind(this.id, this.emoji, this.label, this.message);

  final String id;
  final String emoji;

  /// Short button label ("Thinking of you").
  final String label;

  /// What the partner reads ("can't stop thinking about you").
  final String message;

  static const heart = TapKind('heart', '💗', 'Heart', 'is thinking of you');

  static const all = [
    heart,
    TapKind('thinking', '💭', 'Thinking of you', 'can’t stop thinking about you'),
    TapKind('miss', '🥺', 'Miss you', 'misses you so much'),
    TapKind('hug', '🤗', 'Hug', 'sent you a big warm hug'),
    TapKind('kiss', '😘', 'Kiss', 'sent you a kiss'),
    TapKind('proud', '🌟', 'Proud of you', 'is so proud of you'),
    TapKind('love', '❤️', 'Love you', 'loves you'),
  ];

  /// The messages offered on Home. Best friends aren't offered a kiss.
  static List<TapKind> choicesFor(PairMode mode) => [
    for (final k in all)
      if (k != heart && !(mode == PairMode.friends && k.id == 'kiss')) k,
  ];

  static TapKind byId(String? id) => all.firstWhere((k) => k.id == id, orElse: () => heart);

  /// "is thinking of you 💗". Between best friends the plain tap has no heart.
  String line(PairMode mode) => '$message ${emojiFor(mode)}';

  String emojiFor(PairMode mode) => id == heart.id ? mode.warm : emoji;
}

/// Emoji people can react to photos, notes and doodles with.
const reactionEmojis = ['❤️', '😍', '🥺', '😂', '😘', '🔥', '👏'];

/// Emoji from Unicode 13 and later, which older Android phones draw as an
/// empty box, and the older look-alike shown in their place. The app uses
/// only the older ones itself; this covers what people type (chat, status,
/// notes), what's already saved (reactions, moods) and what older app
/// versions still send.
const _newerEmoji = <int, String>{
  0x1f972: '😢', // 🥲
  0x1f978: '😎', // 🥸
  0x1f90c: '👌', // 🤌
  0x1fac0: '❤️', // 🫀
  0x1fac1: '💨', // 🫁
  0x1f977: '👤', // 🥷
  0x1fac2: '🤗', // 🫂
  0x1fa84: '✨', // 🪄
  0x1fa85: '🎉', // 🪅
  0x1fa86: '🎎', // 🪆
  0x1faa1: '🧵', // 🪡
  0x1faa2: '🧶', // 🪢
  0x1f6fb: '🚚', // 🛻
  0x1f6fc: '⛸️', // 🛼
  0x1f9ac: '🐃', // 🦬
  0x1f9a3: '🐘', // 🦣
  0x1f9ab: '🦦', // 🦫
  0x1f9a4: '🐦', // 🦤
  0x1fab6: '🕊️', // 🪶
  0x1f9ad: '🦦', // 🦭
  0x1fab2: '🐞', // 🪲
  0x1fab3: '🐛', // 🪳
  0x1fab0: '🦟', // 🪰
  0x1fab1: '🐛', // 🪱
  0x1fab4: '🌱', // 🪴
  0x1fad0: '🍇', // 🫐
  0x1fad2: '🍇', // 🫒
  0x1fad1: '🌶️', // 🫑
  0x1fad3: '🥙', // 🫓
  0x1fad4: '🌯', // 🫔
  0x1fad5: '🍲', // 🫕
  0x1fad6: '🍵', // 🫖
  0x1f9cb: '🥤', // 🧋
  0x1faa8: '⛰️', // 🪨
  0x1fab5: '🌲', // 🪵
  0x1f6d6: '🏠', // 🛖
  0x1fa9c: '🔧', // 🪜
  0x1fa9e: '🖼️', // 🪞
  0x1fa9f: '🖼️', // 🪟
  0x1faa0: '🔧', // 🪠
  0x1faa4: '🧀', // 🪤
  0x1faa3: '🧺', // 🪣
  0x1faa5: '🧼', // 🪥
  0x1faa6: '⚰️', // 🪦
  0x1faa7: '📋', // 🪧
  0x1fa83: '🏏', // 🪃
  0x1fa96: '⛑️', // 🪖
  0x1fa97: '🎹', // 🪗
  0x1fa98: '🥁', // 🪘
  0x1fa99: '💰', // 🪙
  0x1fa9d: '🔗', // 🪝
  0x1fa9a: '🔨', // 🪚
  0x1fa9b: '🔧', // 🪛
  0x1f6d7: '🚪', // 🛗
  0x1fac9: '🙂', // 🫉
  0x1fae0: '😩', // 🫠
  0x1fae2: '🤭', // 🫢
  0x1fae3: '🙈', // 🫣
  0x1fae1: '🙂', // 🫡
  0x1fae5: '😶', // 🫥
  0x1fae4: '😕', // 🫤
  0x1f979: '🥺', // 🥹
  0x1faf1: '🤚', // 🫱
  0x1faf2: '🤚', // 🫲
  0x1faf3: '👇', // 🫳
  0x1faf4: '🤲', // 🫴
  0x1faf0: '🤞', // 🫰
  0x1faf5: '👉', // 🫵
  0x1faf6: '🤗', // 🫶
  0x1fae6: '💋', // 🫦
  0x1fac5: '🤴', // 🫅
  0x1fac3: '🤰', // 🫃
  0x1fac4: '🤰', // 🫄
  0x1f9cc: '👹', // 🧌
  0x1fab8: '🐠', // 🪸
  0x1fab7: '🌸', // 🪷
  0x1fab9: '🐦', // 🪹
  0x1faba: '🥚', // 🪺
  0x1fad8: '🥜', // 🫘
  0x1fad7: '🥛', // 🫗
  0x1fad9: '🏺', // 🫙
  0x1f6dd: '🎢', // 🛝
  0x1f6de: '⚙️', // 🛞
  0x1f6df: '⚓', // 🛟
  0x1faac: '🧿', // 🪬
  0x1faa9: '🎉', // 🪩
  0x1faab: '🔋', // 🪫
  0x1fa7c: '🦯', // 🩼
  0x1fa7b: '🦴', // 🩻
  0x1fae7: '💦', // 🫧
  0x1faaa: '📇', // 🪪
  0x1fae8: '😵', // 🫨
  0x1fa77: '💗', // 🩷
  0x1fa75: '💙', // 🩵
  0x1fa76: '🤍', // 🩶
  0x1faf7: '✋', // 🫷
  0x1faf8: '✋', // 🫸
  0x1face: '🦌', // 🫎
  0x1facf: '🐴', // 🫏
  0x1fabd: '🕊️', // 🪽
  0x1fabf: '🦆', // 🪿
  0x1fabc: '🐙', // 🪼
  0x1fabb: '💐', // 🪻
  0x1fada: '🥔', // 🫚
  0x1fadb: '🥦', // 🫛
  0x1faad: '🎐', // 🪭
  0x1faae: '💇', // 🪮
  0x1fa87: '🎵', // 🪇
  0x1fa88: '🎵', // 🪈
  0x1faaf: '☸️', // 🪯
  0x1f6dc: '📶', // 🛜
  0x1fae9: '😴', // 🫩
  0x1fac6: '👆', // 🫆
  0x1fabe: '🌳', // 🪾
  0x1fadc: '🥕', // 🫜
  0x1fa89: '🎵', // 🪉
  0x1fa8f: '🔧', // 🪏
  0x1fadf: '💦', // 🫟
};

/// Every emoji [drawableEmoji] may swap, one string each.
Iterable<String> get newerEmoji => _newerEmoji.keys.map(String.fromCharCode);

/// The look-alike of each newer emoji, by its code point (kept in step with
/// functions/src/emoji.ts).
Map<int, String> get newerEmojiSwaps => _newerEmoji;

/// The newer emoji this phone can't draw (see EmojiSupport). Null until
/// known: then all of them are swapped, to be safe.
Set<int>? _undrawable;

/// What EmojiSupport found this phone can't draw ([codePoints] null: unknown).
void setUndrawableEmoji(Set<int>? codePoints) => _undrawable = codePoints;

/// [s] with emoji this phone can't draw swapped for look-alikes. A phone
/// that draws them all shows them as they were sent.
String drawableEmoji(String s) {
  final undrawable = _undrawable;
  if (undrawable != null && undrawable.isEmpty) return s;
  // Every emoji here is past U+1F000 (a surrogate pair): plain text skips it all.
  if (!s.codeUnits.any((u) => u >= 0xD83C && u <= 0xD83E)) return s;
  StringBuffer? out;
  var i = 0;
  for (final r in s.runes) {
    final swap = undrawable == null || undrawable.contains(r) ? _newerEmoji[r] : null;
    if (swap != null) {
      (out ??= StringBuffer(String.fromCharCodes(s.runes.take(i)))).write(swap);
    } else {
      out?.writeCharCode(r);
    }
    i++;
  }
  return out?.toString() ?? s;
}

/// Text someone typed, as their partner's phone can draw it.
String _typed(Object? v) => drawableEmoji(v as String? ?? '');

@immutable
class Tap {
  const Tap({required this.id, required this.senderId, required this.createdAt, this.kind = 'heart'});

  factory Tap.fromJson(String id, Map<String, dynamic> j) => Tap(
    id: id,
    senderId: j['senderId'] as String? ?? '',
    kind: j['kind'] as String? ?? 'heart',
    createdAt: _date(j['createdAt']) ?? DateTime.now(),
  );

  final String id;
  final String senderId;
  final String kind;
  final DateTime createdAt;

  TapKind get info => TapKind.byId(kind);

  Map<String, dynamic> toJson() => {'senderId': senderId, 'kind': kind, 'createdAt': _ms(createdAt)};
}

/// "How much do you miss me?" for one day: each person picks 0..100 in
/// private; both values are revealed together once both answered.
@immutable
class MissMeter {
  const MissMeter({
    required this.date,
    this.answeredBy = const [],
    this.revealed = false,
    this.values = const {},
    this.myValue,
  });

  factory MissMeter.fromJson(String date, Map<String, dynamic> j) => MissMeter(
    date: date,
    answeredBy: (j['answeredBy'] as List?)?.cast<String>() ?? const [],
    revealed: j['revealed'] as bool? ?? false,
    values: _map(j['values']).map((k, v) => MapEntry(k, (v as num).toInt())),
  );

  static const max = 100;

  /// yyyy-mm-dd
  final String date;
  final List<String> answeredBy;
  final bool revealed;

  /// uid → 0..100. Only filled once both answered (written by the server).
  final Map<String, int> values;

  /// The current user's private value (from `private/{uid}`).
  final int? myValue;

  MissMeter withMyValue(int? v) =>
      MissMeter(date: date, answeredBy: answeredBy, revealed: revealed, values: values, myValue: v);

  /// Word for a value, used on the slider and in the reveal.
  static String describe(int v) => switch (v) {
    < 15 => 'A tiny bit 🙂',
    < 35 => 'Quite a lot 😢',
    < 60 => 'So much 🥺',
    < 85 => 'Like crazy 😭',
    _ => 'To the moon and back 🚀',
  };

  Map<String, dynamic> toJson() => {'answeredBy': answeredBy, 'revealed': revealed, 'values': values};
}

@immutable
class DailyQuestion {
  const DailyQuestion({
    required this.date,
    required this.questionId,
    required this.text,
    this.packId = 'everyday',
    this.answeredBy = const [],
    this.revealed = false,
    this.answers = const {},
    this.myAnswer,
    this.carried = false,
    this.carryDays = 0,
    this.dayNumber,
    this.answeredEarlier = const [],
  });

  factory DailyQuestion.fromJson(String date, Map<String, dynamic> j) => DailyQuestion(
    date: date,
    questionId: j['questionId'] as String? ?? '',
    text: _typed(j['text']),
    packId: j['packId'] as String? ?? 'everyday',
    answeredBy: (j['answeredBy'] as List?)?.cast<String>() ?? const [],
    revealed: j['revealed'] as bool? ?? false,
    answers: _map(j['answers']).cast<String, String>(),
    carried: j['carried'] as bool? ?? false,
    carryDays: (j['carryDays'] as num?)?.toInt() ?? 0,
    dayNumber: (j['dayNumber'] as num?)?.toInt(),
    answeredEarlier: (j['answeredEarlier'] as List?)?.cast<String>() ?? const [],
  );

  /// yyyy-mm-dd
  final String date;
  final String questionId;
  final String text;
  final String packId;
  final List<String> answeredBy;
  final bool revealed;

  /// Only filled once both answered (written by the server).
  final Map<String, String> answers;

  /// The current user's private answer (from `private/{uid}`).
  final String? myAnswer;

  /// Same question as the day before, which wasn't answered by both.
  final bool carried;

  /// Days in a row it has been carried over.
  final int carryDays;

  /// The pair's day with this pack: 1 = first question of year one. Null on
  /// questions written before it existed.
  final int? dayNumber;

  /// Who had answered it before it was carried over (on an earlier day).
  final List<String> answeredEarlier;

  /// Day within the year (1–[perYear]) and which year, from [dayNumber].
  ({int day, int year})? planDay({int perYear = 365}) {
    final n = dayNumber;
    if (n == null || n < 1) return null;
    return (day: (n - 1) % perYear + 1, year: (n - 1) ~/ perYear + 1);
  }

  DailyQuestion withMyAnswer(String? a) => DailyQuestion(
    date: date,
    questionId: questionId,
    text: text,
    packId: packId,
    answeredBy: answeredBy,
    revealed: revealed,
    answers: answers,
    myAnswer: a,
    carried: carried,
    carryDays: carryDays,
    dayNumber: dayNumber,
    answeredEarlier: answeredEarlier,
  );

  Map<String, dynamic> toJson() => {
    'questionId': questionId,
    'text': text,
    'packId': packId,
    'answeredBy': answeredBy,
    'revealed': revealed,
    'answers': answers,
    'carried': carried,
    'carryDays': carryDays,
    'dayNumber': dayNumber,
    'answeredEarlier': answeredEarlier,
  };
}

/// What a calendar event is about. Picks the default emoji and colour.
enum EventCategory {
  date('💑', 'Date'),
  meetup('🤗', 'Meet-up'),
  trip('✈️', 'Trip'),
  call('📞', 'Call'),
  birthday('🎂', 'Birthday'),
  anniversary('💍', 'Anniversary'),
  other('📅', 'Other');

  EventCategory(this.emoji, this.label);

  final String emoji;
  final String label;

  /// Best friends hang out where a couple dates, and have no ring.
  String emojiFor(PairMode mode) => switch (this) {
    date when mode == PairMode.friends => '👯',
    anniversary when mode == PairMode.friends => '🏆',
    _ => emoji,
  };

  String labelFor(PairMode mode) => this == date && mode == PairMode.friends ? 'Hangout' : label;

  static EventCategory parse(Object? v) => EventCategory.values.firstWhere((c) => c.name == v, orElse: () => other);
}

/// A shared calendar event. Countdowns are events with [showAsCountdown]
/// (shown big on Home and on the countdown widget). Dates planned in the
/// date planner are events with [EventCategory.date].
///
/// Stored in `pairs/{pairId}/countdowns/{id}` (the collection kept its name
/// so reminders and older app versions keep working).
@immutable
class Countdown {
  const Countdown({
    required this.id,
    required this.title,
    required this.date,
    required this.createdBy,
    this.emoji = '📅',
    this.repeatsYearly = false,
    this.hasTime = false,
    int? remindMinutesBefore,
    int remindDaysBefore = 1,
    this.category = EventCategory.other,
    this.endDate,
    this.note = '',
    this.place = '',
    this.isVirtual = false,
    this.showAsCountdown = true,
    this.done = false,
    this.ratings = const {},
    this.alarm = false,
  }) : remindMinutesBefore = remindMinutesBefore ?? remindDaysBefore * minutesPerDay;

  factory Countdown.fromJson(String id, Map<String, dynamic> j) => Countdown(
    id: id,
    title: _typed(j['title']),
    // All-day dates come from their day key: the timestamp is the creator's
    // local midnight, a day early for a partner further west.
    date: (j['hasTime'] == true ? null : parseDayKey(j['dateKey'])) ?? _date(j['date']) ?? DateTime.now(),
    emoji: j['emoji'] as String? ?? '📅',
    repeatsYearly: j['repeatsYearly'] as bool? ?? false,
    hasTime: j['hasTime'] as bool? ?? false,
    remindMinutesBefore: j['remindMinutesBefore'] as int?,
    remindDaysBefore: j['remindDaysBefore'] as int? ?? 1,
    createdBy: j['createdBy'] as String? ?? '',
    category: EventCategory.parse(j['category']),
    endDate: parseDayKey(j['endDateKey']) ?? _date(j['endDate']),
    note: _typed(j['note']),
    place: j['place'] as String? ?? '',
    isVirtual: j['isVirtual'] as bool? ?? false,
    // Everything made before the calendar existed was a countdown.
    showAsCountdown: j['showAsCountdown'] as bool? ?? true,
    done: j['done'] as bool? ?? false,
    ratings: _map(j['ratings']).map((k, v) => MapEntry(k, (v as num).toInt())),
    alarm: j['alarm'] as bool? ?? false,
  );

  static const maxTitle = 60;
  static const maxNote = 500;
  static const maxPlace = 120;

  static const freeLimit = 3;
  static const minutesPerDay = 24 * 60;

  /// Longest reminder lead time allowed (60 days), matching the rules.
  static const maxRemindMinutes = 60 * minutesPerDay;

  final String id;
  final String title;

  /// The moment being counted down to. Only the date part matters when
  /// [hasTime] is false (countdowns made before times were added).
  final DateTime date;
  final String emoji;
  final bool repeatsYearly;
  final bool hasTime;

  /// How long before [date] to send the reminder; 0 = only at the time.
  /// All-day events count back from the start of their day: whole days
  /// (sent in the morning), or a picked clock time ([remindsAtClock]).
  final int remindMinutesBefore;

  /// An all-day event reminded at a picked time ("the day before at
  /// 8:00 PM") rather than in the morning: not a whole number of days.
  bool get remindsAtClock => !hasTime && remindMinutesBefore % minutesPerDay != 0;

  /// This event's day in [year]: 29 February falls on the 28th in years
  /// without one (and is back on the 29th in leap years).
  DateTime _onYear(int year) {
    final last = DateTime(year, date.month + 1, 0).day;
    return DateTime(year, date.month, date.day > last ? last : date.day);
  }

  /// [m] less [minutes]: whole days as calendar days (the same clock time
  /// across a daylight-saving change), the rest as minutes.
  static DateTime _before(DateTime m, int minutes) {
    final days = minutes ~/ minutesPerDay;
    return DateTime(
      m.year,
      m.month,
      m.day - days,
      m.hour,
      m.minute,
    ).subtract(Duration(minutes: minutes % minutesPerDay));
  }

  /// The picked clock time on its day before [day], by the calendar (a
  /// daylight-saving change in between doesn't move it an hour).
  DateTime _clockBefore(DateTime day) {
    final days = (remindMinutesBefore + minutesPerDay - 1) ~/ minutesPerDay;
    final clock = days * minutesPerDay - remindMinutesBefore;
    return DateTime(day.year, day.month, day.day - days, clock ~/ 60, clock % 60);
  }

  final String createdBy;

  final EventCategory category;

  /// Last day of a multi-day event (a trip). Null for single-day events.
  final DateTime? endDate;
  final String note;

  /// Where (an address, a restaurant) or a call link.
  final String place;

  /// A virtual date / call rather than meeting in person.
  final bool isVirtual;

  /// Shown on Home, the countdown widget and the countdown list.
  final bool showAsCountdown;

  /// Dates: it happened (set when either of you rates it).
  final bool done;

  /// Dates: uid → 1..5 hearts.
  final Map<String, int> ratings;

  /// The reminder rings as an alarm on both phones (set by the app, until
  /// stopped), on top of the notification.
  final bool alarm;

  /// All-day events ring their alarm at this hour of the day.
  static const alarmHourAllDay = 9;

  /// When the alarm rings next: the reminder moment of the next occurrence
  /// (all-day ones at [alarmHourAllDay]). Null when there's no alarm, it's
  /// done, or a one-off has passed.
  DateTime? nextAlarmAt(DateTime now) {
    if (!alarm || done) return null;
    for (var tries = 0; tries < 2; tries++) {
      // The year after, for a yearly one whose ring today has passed.
      final base = tries == 0 ? now : DateTime(now.year + 1, now.month, now.day);
      final day = nextOccurrence(base);
      final at = hasTime
          ? _before(DateTime(day.year, day.month, day.day, date.hour, date.minute), remindMinutesBefore)
          : remindsAtClock
          ? _clockBefore(day)
          : DateTime(day.year, day.month, day.day - remindDaysBefore, alarmHourAllDay);
      if (at.isAfter(now)) return at;
      // Added after its reminder moment ("8 PM dinner, 1 hour before" made at
      // 7:30): ring when it starts instead of not at all.
      final starts = hasTime
          ? DateTime(day.year, day.month, day.day, date.hour, date.minute)
          : DateTime(day.year, day.month, day.day, alarmHourAllDay);
      if (starts.isAfter(now)) return starts;
      if (!repeatsYearly) return null;
    }
    return null;
  }

  /// When it begins, for the pop-up at its moment: the next time, or one that
  /// began up to [late] ago (all-day ones at [alarmHourAllDay]). Null when
  /// it's done, or a one-off has passed.
  DateTime? beginsAt(DateTime now, {Duration late = Duration.zero}) {
    if (done) return null;
    final from = now.subtract(late);
    // The year after, for a yearly one that has passed today.
    for (final base in [from, if (repeatsYearly) DateTime(from.year + 1, from.month, from.day)]) {
      final day = nextOccurrence(base);
      final at = hasTime
          ? DateTime(day.year, day.month, day.day, date.hour, date.minute)
          : DateTime(day.year, day.month, day.day, alarmHourAllDay);
      if (at.isAfter(from)) return at;
    }
    return null;
  }

  bool get isDate => category == EventCategory.date;

  /// Whether the event covers [day] (date only), including yearly repeats
  /// and multi-day ranges.
  bool occursOn(DateTime day) {
    final d = DateTime(day.year, day.month, day.day);
    final start = DateTime(date.year, date.month, date.day);
    final end = endDate == null ? start : DateTime(endDate!.year, endDate!.month, endDate!.day);
    if (repeatsYearly) {
      if (d.isBefore(start)) return false;
      final span = daysBetween(start, end);
      // This year's, or last year's still going (30 Dec – 2 Jan on 1 Jan).
      for (final year in [d.year, d.year - 1]) {
        final s = _onYear(year);
        if (s.isBefore(start)) continue;
        final e = DateTime(s.year, s.month, s.day + span);
        if (!d.isBefore(s) && !d.isAfter(e)) return true;
      }
      return false;
    }
    return !d.isBefore(start) && !d.isAfter(end);
  }

  /// Has this (one-off) event finished?
  bool isPast(DateTime now) {
    if (repeatsYearly) return false;
    final last = endDate ?? date;
    final end = hasTime && endDate == null ? last : DateTime(last.year, last.month, last.day, 23, 59);
    return end.isBefore(now);
  }

  Countdown copyWith({bool? done, Map<String, int>? ratings, bool? showAsCountdown}) => Countdown(
    id: id,
    title: title,
    date: date,
    createdBy: createdBy,
    emoji: emoji,
    repeatsYearly: repeatsYearly,
    hasTime: hasTime,
    remindMinutesBefore: remindMinutesBefore,
    category: category,
    endDate: endDate,
    note: note,
    place: place,
    isVirtual: isVirtual,
    showAsCountdown: showAsCountdown ?? this.showAsCountdown,
    done: done ?? this.done,
    ratings: ratings ?? this.ratings,
    alarm: alarm,
  );

  /// Whole days, kept in sync for older app versions and the daily job.
  int get remindDaysBefore => remindMinutesBefore ~/ minutesPerDay;

  /// Next occurrence (date-only), rolling yearly dates forward.
  DateTime nextOccurrence(DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    var d = DateTime(date.year, date.month, date.day);
    if (repeatsYearly) {
      while (d.isBefore(today)) {
        d = _onYear(d.year + 1);
      }
    }
    return d;
  }

  /// Next occurrence including the time of day.
  DateTime nextMoment(DateTime now) {
    final d = nextOccurrence(now);
    return DateTime(d.year, d.month, d.day, date.hour, date.minute);
  }

  /// Days until it starts; 0 while a trip is under way (not "in -2 days").
  int daysLeft(DateTime now) {
    final days = daysBetween(now, nextOccurrence(now));
    if (days < 0 && endDate != null && !isPast(now)) return 0;
    return days;
  }

  /// When the next notification is due: the reminder before the moment,
  /// else the moment itself, rolling yearly countdowns forward. Null once a
  /// one-off countdown has passed.
  DateTime? nextReminderAt(DateTime now) {
    if (!hasTime) {
      // All-day: only a picked clock time is sent to the minute (whole days
      // go in the morning, and "It's today" too).
      if (!remindsAtClock) return null;
      final day = nextOccurrence(now);
      for (final d in [day, if (repeatsYearly) _onYear(day.year + 1)]) {
        final at = _clockBefore(d);
        if (at.isAfter(now)) return at;
      }
      return null;
    }
    final first = nextMoment(now);
    final moments = [
      first,
      if (repeatsYearly)
        () {
          final next = _onYear(first.year + 1);
          return DateTime(next.year, next.month, next.day, first.hour, first.minute);
        }(),
    ];
    for (final m in moments) {
      final before = _before(m, remindMinutesBefore);
      if (remindMinutesBefore > 0 && before.isAfter(now)) return before;
      if (m.isAfter(now)) return m;
    }
    return null;
  }

  /// "On the day", "15 minutes before", "2 hours before", "3 days before"...
  static String describeRemind(int minutes, {bool hasTime = true, bool h24 = false}) {
    if (minutes <= 0) return hasTime ? 'At the time' : 'On the day';
    if (!hasTime && minutes % minutesPerDay != 0) {
      // A picked clock time on a day before: "The day before at 8:00 PM".
      final days = (minutes + minutesPerDay - 1) ~/ minutesPerDay;
      final clock = days * minutesPerDay - minutes;
      final h = clock ~/ 60;
      final m = (clock % 60).toString().padLeft(2, '0');
      final time = h24
          ? '${h.toString().padLeft(2, '0')}:$m'
          : '${h % 12 == 0 ? 12 : h % 12}:$m ${h < 12 ? 'AM' : 'PM'}';
      return '${days == 1 ? 'The day before' : '$days days before'} at $time';
    }
    String unit(int n, String w) => '$n $w${n == 1 ? '' : 's'} before';
    if (minutes % (7 * minutesPerDay) == 0) return unit(minutes ~/ (7 * minutesPerDay), 'week');
    if (minutes % minutesPerDay == 0) return unit(minutes ~/ minutesPerDay, 'day');
    if (minutes % 60 == 0 && minutes < minutesPerDay) return unit(minutes ~/ 60, 'hour');
    if (minutes < 60) return unit(minutes, 'minute');
    // Picked as a date and time: "1 day 3 hours 30 minutes before".
    String part(int n, String w) => '$n $w${n == 1 ? '' : 's'}';
    final days = minutes ~/ minutesPerDay;
    final hours = (minutes % minutesPerDay) ~/ 60;
    final mins = minutes % 60;
    return '${[if (days > 0) part(days, 'day'), if (hours > 0) part(hours, 'hour'), if (mins > 0) part(mins, 'minute')].join(' ')} before';
  }

  Map<String, dynamic> toJson() => {
    'title': title,
    'date': _ms(date),
    'emoji': emoji,
    'repeatsYearly': repeatsYearly,
    'hasTime': hasTime,
    'remindMinutesBefore': remindMinutesBefore,
    'remindDaysBefore': remindDaysBefore,
    'createdBy': createdBy,
    'category': category.name,
    'endDate': _ms(endDate),
    'note': note,
    'place': place,
    'isVirtual': isVirtual,
    'showAsCountdown': showAsCountdown,
    'done': done,
    'ratings': ratings,
    'alarm': alarm,
  };
}

@immutable
class GameQuestion {
  const GameQuestion({required this.text, required this.options, this.preset = false});

  factory GameQuestion.fromJson(Map<String, dynamic> j) => GameQuestion(
    text: _typed(j['text']),
    options: (j['options'] as List?)?.cast<String>() ?? const [],
    preset: j['preset'] == true,
  );

  final String text;
  final List<String> options;

  /// Written by the subject themselves, with their answer already known:
  /// they don't answer it again, only their partner guesses it.
  final bool preset;

  Map<String, dynamic> toJson() => {'text': text, 'options': options, if (preset) 'preset': true};
}

/// Where a game's questions come from.
enum GameSource {
  /// Duosy's 100 built-in questions.
  duosy,

  /// The subject's own questions ([MyQuestion]).
  mine,

  /// A couple of your own, the rest built-in.
  mix;

  static GameSource parse(Object? v) => values.firstWhere((s) => s.name == v, orElse: () => duosy);

  String get label => switch (this) {
    duosy => 'Duosy questions',
    mine => 'My questions',
    mix => 'Mix of both',
  };
}

/// A "How well do you know me?" question you wrote about yourself, with
/// your true [answer] (pairs/{pairId}/myQuestions; only you can read it).
@immutable
class MyQuestion {
  const MyQuestion({
    required this.id,
    required this.authorUid,
    required this.text,
    required this.options,
    required this.answer,
    this.createdAt,
  });

  factory MyQuestion.fromJson(String id, Map<String, dynamic> j) => MyQuestion(
    id: id,
    authorUid: j['authorUid'] as String? ?? '',
    text: _typed(j['text']),
    options: (j['options'] as List?)?.cast<String>() ?? const [],
    answer: (j['answer'] as num?)?.toInt() ?? 0,
    createdAt: _date(j['createdAt']),
  );

  static const maxText = 140;
  static const maxOption = 60;
  static const minOptions = 2;
  static const maxOptions = 4;

  final String id;
  final String authorUid;
  final String text;
  final List<String> options;
  final int answer;
  final DateTime? createdAt;
}

/// When the pair gets a game on its own (pair.gameSchedule).
@immutable
class GameSchedule {
  const GameSchedule({
    this.enabled = false,
    this.days = const {5},
    this.hour = 20,
    this.minute = 0,
    this.source = GameSource.duosy,
    this.nextSubjectUid,
    this.lastRunKey,
    this.timezone,
  });

  factory GameSchedule.fromJson(Map<String, dynamic> j) => GameSchedule(
    enabled: j['enabled'] == true,
    days: ((j['days'] as List?) ?? const []).whereType<num>().map((d) => d.toInt()).toSet(),
    hour: (j['hour'] as num?)?.toInt() ?? 20,
    minute: (j['minute'] as num?)?.toInt() ?? 0,
    source: GameSource.parse(j['source']),
    nextSubjectUid: j['nextSubjectUid'] as String?,
    lastRunKey: j['lastRunKey'] as String?,
    timezone: j['timezone'] as String?,
  );

  /// The timezone [days], [hour] and [minute] are in: the one of whoever
  /// saved the schedule (set by the server). Null means the device's.
  final String? timezone;

  /// The same schedule in the device's timezone, for showing and editing:
  /// "Friday 21:00" set in London is "Saturday 03:00" in Dhaka. Saving it
  /// stores it in the saver's timezone, so the time stays the same moment.
  GameSchedule inDeviceTime(DateTime now) {
    final tz = timezone;
    if (tz == null) return this;
    final wall = wallClockIn(tz, now);
    final local = <int>{};
    DateTime? sample;
    for (var offset = 0; offset < 7; offset++) {
      final day = DateTime(wall.year, wall.month, wall.day + offset);
      if (!days.contains(day.weekday % 7)) continue;
      final at = instantIn(tz, day.year, day.month, day.day, hour, minute);
      local.add(at.weekday % 7);
      sample ??= at;
    }
    final t = sample ?? instantIn(tz, wall.year, wall.month, wall.day, hour, minute);
    return GameSchedule(
      enabled: enabled,
      days: days.isEmpty ? days : local,
      hour: t.hour,
      minute: t.minute,
      source: source,
      nextSubjectUid: nextSubjectUid,
      lastRunKey: lastRunKey,
    );
  }

  /// Who the next scheduled game is about (set by the server).
  final String? nextSubjectUid;

  /// The local day ("2026-12-03") a game was last sent or skipped.
  final String? lastRunKey;

  /// When the next game arrives, from [now] (local time), or null when
  /// off. A time that has passed today but hasn't run yet is "now": the
  /// server sends it within 15 minutes.
  DateTime? nextRun(DateTime now) {
    if (!enabled || days.isEmpty) return null;
    // Days and the run key are the schedule's timezone's (the server runs it
    // there); the result is a device-local moment.
    final tz = timezone;
    final wall = tz == null ? now : wallClockIn(tz, now);
    for (var offset = 0; offset <= 7; offset++) {
      final day = DateTime(wall.year, wall.month, wall.day + offset);
      if (!days.contains(day.weekday % 7)) continue;
      final at = tz == null
          ? DateTime(day.year, day.month, day.day, hour, minute)
          : instantIn(tz, day.year, day.month, day.day, hour, minute);
      if (offset == 0) {
        if (lastRunKey == dayKey(day)) continue;
        return at.isBefore(now) ? now : at;
      }
      return at;
    }
    return null;
  }

  final bool enabled;

  /// 0 = Sunday … 6 = Saturday.
  final Set<int> days;
  final int hour;
  final int minute;
  final GameSource source;

  GameSchedule copyWith({bool? enabled, Set<int>? days, int? hour, int? minute, GameSource? source}) => GameSchedule(
    enabled: enabled ?? this.enabled,
    days: days ?? this.days,
    hour: hour ?? this.hour,
    minute: minute ?? this.minute,
    source: source ?? this.source,
    nextSubjectUid: nextSubjectUid,
    lastRunKey: lastRunKey,
    timezone: timezone,
  );

  Map<String, dynamic> toJson() => {
    'enabled': enabled,
    'days': (days.toList()..sort()),
    'hour': hour,
    'minute': minute,
    'source': source.name,
  };

  static const dayNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

  /// "Every day", "Weekends" or "Mon, Wed, Fri".
  String get daysLabel {
    if (days.length == 7) return 'Every day';
    if (days.length == 2 && days.containsAll(const {0, 6})) return 'Weekends';
    if (days.length == 5 && !days.contains(0) && !days.contains(6)) return 'Weekdays';
    return [
      for (var d = 0; d < 7; d++)
        if (days.contains(d)) dayNames[d],
    ].join(', ');
  }
}

enum GameStatus {
  /// Waiting for the subject to answer about themselves.
  subjectTurn,

  /// Waiting for the partner to guess.
  guesserTurn,
  done,

  /// Called off by a player, or nobody played it for 2 days ([Game.expired]).
  cancelled;

  bool get isOpen => this == subjectTurn || this == guesserTurn;

  static GameStatus parse(Object? v) => GameStatus.values.firstWhere((s) => s.name == v, orElse: () => subjectTurn);
}

/// "How well do you know me?" — one answers about themselves, the other
/// guesses.
@immutable
class Game {
  const Game({
    required this.id,
    required this.subjectUid,
    required this.guesserUid,
    required this.questions,
    required this.createdAt,
    this.type = 'know-me',
    this.packId = 'starter',
    this.subjectAnswers = const [],
    this.guesses = const [],
    this.status = GameStatus.subjectTurn,
    this.source = GameSource.duosy,
    this.scheduled = false,
    this.cancelledBy,
  });

  factory Game.fromJson(String id, Map<String, dynamic> j) {
    final answers = _map(j['answers']);
    return Game(
      id: id,
      type: j['type'] as String? ?? 'know-me',
      packId: j['packId'] as String? ?? 'starter',
      subjectUid: j['subjectUid'] as String? ?? '',
      guesserUid: j['guesserUid'] as String? ?? '',
      questions: ((j['questions'] as List?) ?? const []).map((q) => GameQuestion.fromJson(_map(q))).toList(),
      subjectAnswers: (answers['subject'] as List?)?.cast<int>() ?? const [],
      guesses: (answers['guesser'] as List?)?.cast<int>() ?? const [],
      status: GameStatus.parse(j['status']),
      createdAt: _date(j['createdAt']) ?? DateTime.now(),
      source: GameSource.parse(j['source']),
      scheduled: j['scheduled'] == true,
      cancelledBy: j['cancelledBy'] as String?,
    );
  }

  /// Who called it off, or "expired".
  final String? cancelledBy;

  bool get expired => cancelledBy == 'expired';

  final GameSource source;

  /// Sent by the pair's schedule rather than started by someone.
  final bool scheduled;

  final String id;
  final String type;
  final String packId;
  final String subjectUid;
  final String guesserUid;
  final List<GameQuestion> questions;
  final List<int> subjectAnswers;
  final List<int> guesses;
  final GameStatus status;
  final DateTime createdAt;

  int get score {
    var s = 0;
    for (var i = 0; i < guesses.length && i < subjectAnswers.length; i++) {
      if (guesses[i] == subjectAnswers[i]) s++;
    }
    return s;
  }

  Map<String, dynamic> toJson() => {
    'type': type,
    'packId': packId,
    'subjectUid': subjectUid,
    'guesserUid': guesserUid,
    'questions': questions.map((q) => q.toJson()).toList(),
    'answers': {'subject': subjectAnswers, 'guesser': guesses},
    'score': score,
    'status': status.name,
    'createdAt': _ms(createdAt),
  };
}

/// Request to send a photo / note / doodle. All three are sent as an image
/// file (notes and doodles are rendered to PNG on device) so the home-screen
/// widget only ever has to draw a bitmap.
@immutable
class SendRequest {
  const SendRequest({
    required this.type,
    required this.imagePath,
    this.caption = '',
    this.text,
    this.noteStyle,
    this.geo,
    this.saveToMemories = true,
    this.secret = false,
  });

  final ItemType type;
  final String imagePath;
  final String caption;
  final String? text;
  final NoteStyle? noteStyle;
  final GeoTag? geo;
  final bool saveToMemories;

  /// Send as a secret admirer (see [Item.secret]).
  final bool secret;
}

/// Thrown when a free-tier limit is hit; the UI responds with the paywall.
class LimitReachedException implements Exception {
  const LimitReachedException(this.limit, [this.message = 'Limit reached']);

  final String limit;
  final String message;

  @override
  String toString() => message;
}

/// Thrown for user-facing errors (bad invite code, etc.).
class CloserException implements Exception {
  const CloserException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// The server couldn't be reached (offline, timeout).
class NetworkException extends CloserException {
  const NetworkException([super.message = 'No connection. Please try again.']);
}

/// The server stumbled (internal, aborted, unknown): worth trying again.
class ServerHiccupException extends CloserException {
  const ServerHiccupException([super.message = 'Something went wrong. Please try again.']);
}

/// A tap sent too soon after the last one; [retryAfter] says when it'd go.
class TapCooldownException extends CloserException {
  const TapCooldownException(super.message, this.retryAfter);

  final Duration retryAfter;
}

/// A photo's tiny preview: `WxH;base64-jpeg` (about 24 px wide). The size keeps
/// the bubble's shape while loading; the jpeg shows blurred meanwhile.
@immutable
class PhotoThumb {
  const PhotoThumb({required this.width, required this.height, required this.jpeg});

  static const maxLength = 4000;

  static PhotoThumb? parse(Object? v) {
    if (v is! String || v.length > maxLength) return null;
    final semi = v.indexOf(';');
    final x = v.indexOf('x');
    if (semi < 0 || x < 0 || x > semi) return null;
    final w = int.tryParse(v.substring(0, x));
    final h = int.tryParse(v.substring(x + 1, semi));
    if (w == null || h == null || w <= 0 || h <= 0) return null;
    try {
      return PhotoThumb(width: w, height: h, jpeg: base64Decode(v.substring(semi + 1)));
    } on FormatException {
      return null;
    }
  }

  final int width;
  final int height;
  final Uint8List jpeg;

  double get aspectRatio => width / height;

  String encode() => '${width}x$height;${base64Encode(jpeg)}';
}

/// Follows (and can stop) one chat upload: the screen passes it to the
/// backend's `sendMessage`.
class UploadControl {
  /// 0..1 overall; `preparing` while the file is being shrunk first.
  void Function(double progress, {required bool preparing})? onProgress;

  /// Set by the backend once it picked the message id.
  String? messageId;

  /// The message is in the chat already, marked as uploading
  /// (`announceMessages`): the send fills in its file instead of writing it.
  bool announced = false;

  bool _cancelled = false;
  void Function()? _stop;
  bool get cancelled => _cancelled;

  /// What stops the running step (the upload task, the video compressor).
  // ignore: avoid_setters_without_getters
  set onCancel(void Function()? stop) => _stop = stop;

  void cancel() {
    if (_cancelled) return;
    _cancelled = true;
    _stop?.call();
  }

  void report(double progress, {bool preparing = false}) =>
      onProgress?.call(progress.clamp(0.0, 1.0), preparing: preparing);
}

/// The user stopped the upload: nothing was sent.
class SendCancelledException extends CloserException {
  const SendCancelledException() : super('Cancelled');
}

/// A chat photo, snap or voice message waiting on the phone for a
/// connection (`draft` points at the queue's copy of the file).
/// `error` is set when it couldn't go out (it waits for "Tap to retry"
/// instead of going by itself).
typedef QueuedChat = ({String id, ChatDraft draft, DateTime queuedAt, String? error});

/// A chat send that failed and was kept on the phone (the chat shows it
/// with "Tap to retry", even after the app restarts).
class SendFailedKeptException extends CloserException {
  const SendFailedKeptException(super.message);
}

/// A send was saved on the phone because there was no connection; it goes
/// out by itself once the phone is back online.
/// Google sign-in found no Google account on the phone: the app offers to
/// open Android's "add a Google account" screen.
class NoGoogleAccountException extends CloserException {
  const NoGoogleAccountException([super.message = 'Add a Google account to this phone to sign in.']);
}

class SendQueuedException extends CloserException {
  const SendQueuedException([super.message = 'No connection. It’ll send by itself when you’re back online 📶']);
}

/// A send that waited offline and then couldn't go out (daily limit
/// reached, unpaired, ...). Shown on Home until dismissed.
@immutable
class FailedSend {
  const FailedSend({required this.id, required this.what, required this.reason, required this.at});

  factory FailedSend.fromJson(Map<String, dynamic> j) => FailedSend(
    id: j['id'] as String? ?? '',
    what: j['what'] as String? ?? 'message',
    reason: j['reason'] as String? ?? '',
    at: DateTime.fromMillisecondsSinceEpoch(j['at'] as int? ?? 0),
  );

  final String id;

  /// What it was, for the user: "photo", "note", "voice message", "heart tap".
  final String what;

  /// Why it couldn't go out, as the server or app explained it.
  final String reason;
  final DateTime at;

  Map<String, dynamic> toJson() => {'id': id, 'what': what, 'reason': reason, 'at': at.millisecondsSinceEpoch};
}

// ------------------------------------------------------------ love capsules

/// What a [Capsule] is: one of the "100 reasons", a letter from the future,
/// or a surprise (note, photo, compliment or virtual gift).
enum CapsuleKind {
  reason,
  letter,
  surprise;

  static CapsuleKind parse(Object? v) => CapsuleKind.values.firstWhere((k) => k.name == v, orElse: () => letter);
}

/// Kinds of [CapsuleKind.surprise].
enum SurpriseType {
  note,
  photo,
  compliment,
  gift;

  static SurpriseType? parse(Object? v) => SurpriseType.values.where((t) => t.name == v).firstOrNull;
}

/// A sealed envelope: who wrote it, for whom, and when it opens. Everyone in
/// the pair can see envelopes; the [CapsuleContent] stays locked for the
/// receiver until [unlockAt] (enforced by Firestore rules).
///
/// `pairs/{pairId}/capsules/{id}` + `capsules/{id}/content/main`.
@immutable
class Capsule {
  const Capsule({
    required this.id,
    required this.kind,
    required this.authorId,
    required this.forUid,
    required this.createdAt,
    required this.unlockAt,
    this.title = '',
    this.surpriseType,
    this.openedAt,
  });

  factory Capsule.fromJson(String id, Map<String, dynamic> j) => Capsule(
    id: id,
    kind: CapsuleKind.parse(j['kind']),
    authorId: j['authorId'] as String? ?? '',
    forUid: j['forUid'] as String? ?? '',
    title: _typed(j['title']),
    surpriseType: SurpriseType.parse(j['surpriseType']),
    createdAt: _date(j['createdAt']) ?? DateTime.now(),
    unlockAt: _date(j['unlockAt']) ?? DateTime.now(),
    openedAt: _date(j['openedAt']),
  );

  static const maxTitle = 80;
  static const maxReasons = 100;

  final String id;
  final CapsuleKind kind;
  final String authorId;
  final String forUid;

  /// Shown on the sealed envelope ("Open when you miss me").
  final String title;
  final SurpriseType? surpriseType;
  final DateTime createdAt;
  final DateTime unlockAt;

  /// Set by the receiver the first time they open it.
  final DateTime? openedAt;

  bool isUnlocked(DateTime now) => !unlockAt.isAfter(now);

  @override
  bool operator ==(Object other) => other is Capsule && other.id == id && other.unlockAt == unlockAt;

  @override
  int get hashCode => Object.hash(id, unlockAt);

  /// Unlocked for [uid] and not opened yet.
  bool isNewFor(String? uid, DateTime now) => forUid == uid && isUnlocked(now) && openedAt == null;

  Map<String, dynamic> toJson() => {
    'kind': kind.name,
    'authorId': authorId,
    'forUid': forUid,
    'title': title,
    'surpriseType': surpriseType?.name,
    'createdAt': _ms(createdAt),
    'unlockAt': _ms(unlockAt),
    'openedAt': _ms(openedAt),
  };

  /// When the next reason should unlock, given the author's existing
  /// capsules: one reason a day at 08:00 in the reader's [timezone] (this
  /// phone's when unknown). The first one (or the first after a gap)
  /// unlocks today.
  static DateTime nextReasonUnlock(Iterable<Capsule> mine, DateTime now, {String? timezone}) {
    // 'UTC' is what a profile has before its phone reported a zone.
    final zone = timezone == null || timezone.isEmpty || timezone == 'UTC' ? null : timezone;
    DateTime wall(DateTime t) => zone == null ? t : wallClockIn(zone, t);
    DateTime at8(int y, int m, int d) => zone == null ? DateTime(y, m, d, 8) : instantIn(zone, y, m, d, 8, 0);
    final n = wall(now);
    final today8 = at8(n.year, n.month, n.day);
    final asap = now.isBefore(today8) ? today8 : now;
    final reasons = mine.where((c) => c.kind == CapsuleKind.reason).toList();
    if (reasons.isEmpty) return asap;
    final last = wall(reasons.map((c) => c.unlockAt).reduce((a, b) => a.isAfter(b) ? a : b));
    final next = at8(last.year, last.month, last.day + 1);
    final lastDay = DateTime(last.year, last.month, last.day);
    final today = DateTime(n.year, n.month, n.day);
    // Behind schedule (nothing queued for today yet): unlock today.
    if (lastDay.isBefore(today)) return asap;
    return next;
  }
}

/// The locked part of a [Capsule].
@immutable
class CapsuleContent {
  const CapsuleContent({this.text = '', this.photoPath, this.giftId});

  factory CapsuleContent.fromJson(Map<String, dynamic> j) =>
      CapsuleContent(text: _typed(j['text']), photoPath: j['photoPath'] as String?, giftId: j['giftId'] as String?);

  static const maxText = 2000;
  static const maxReason = 200;

  final String text;

  /// Storage ref (Firebase) or local file (local backend).
  final String? photoPath;

  /// [VirtualGift.id] for gift surprises.
  final String? giftId;

  Map<String, dynamic> toJson() => {'text': text, 'photoPath': photoPath, 'giftId': giftId};
}

@immutable
class VirtualGift {
  const VirtualGift(this.id, this.emoji, this.name);

  final String id;
  final String emoji;
  final String name;

  static const all = [
    VirtualGift('rose', '🌹', 'A rose'),
    VirtualGift('bouquet', '💐', 'A bouquet'),
    VirtualGift('teddy', '🧸', 'A teddy bear'),
    VirtualGift('chocolate', '🍫', 'Chocolate'),
    VirtualGift('coffee', '☕', 'A coffee'),
    VirtualGift('cake', '🍰', 'A slice of cake'),
    VirtualGift('balloon', '🎈', 'A balloon'),
    VirtualGift('star', '⭐', 'A star, named after you'),
    VirtualGift('hug', '🤗', 'A long hug'),
    VirtualGift('ring', '💍', 'A promise ring'),
    VirtualGift('pizza', '🍕', 'Pizza night'),
    VirtualGift('sunflower', '🌻', 'A sunflower'),
  ];

  static VirtualGift? byId(String? id) => all.where((g) => g.id == id).firstOrNull;
}

/// Ready-made compliments for [SurpriseType.compliment].
const compliments = [
  'Your laugh is my favourite sound 😊',
  'You make everything better just by being there',
  'I’m so proud of the person you are',
  'You’re even more beautiful on the inside ✨',
  'Talking to you is the best part of my day',
  'You have the kindest heart I know 💗',
  'You make me want to be a better person',
  'Everything is more fun with you',
  'You’re smarter than you give yourself credit for',
  'Your hugs fix everything 🤗',
];

// ----------------------------------------------------------------- timeline

/// A moment on "Our love timeline". `pairs/{pairId}/timeline/{id}`.
@immutable
class TimelineEntry {
  const TimelineEntry({
    required this.id,
    required this.date,
    required this.title,
    required this.createdBy,
    this.emoji = '💞',
    this.note = '',
    this.photoPath,
    this.auto = false,
  });

  factory TimelineEntry.fromJson(String id, Map<String, dynamic> j) => TimelineEntry(
    id: id,
    // The day itself (dateKey), so a partner in another timezone sees the
    // same date; older entries only have the instant.
    date: _dayOf(j['dateKey'], j['date']) ?? DateTime.now(),
    title: _typed(j['title']),
    emoji: j['emoji'] as String? ?? '💞',
    note: _typed(j['note']),
    photoPath: j['photoPath'] as String?,
    createdBy: j['createdBy'] as String? ?? '',
  );

  static const maxTitle = 60;
  static const maxNote = 500;

  /// [key] unless an older app moved the date without it (the instant is
  /// then more than a day and a half away from that day).
  static DateTime? _dayOf(Object? key, Object? at) {
    final day = parseDayKey(key);
    final when = _date(at);
    if (day == null || when == null) return day ?? when;
    return day.difference(when).inHours.abs() > 36 ? when : day;
  }

  /// Ideas for a new moment: best friends get none about kisses or rings.
  static List<(String, String)> presetsFor(PairMode mode) => mode == PairMode.friends ? _friendPresets : _couplePresets;

  static const _friendPresets = [
    ('💬', 'Our first conversation'),
    ('🤝', 'The day we met'),
    ('📸', 'Our first photo together'),
    ('🎉', 'Our first party'),
    ('✈️', 'Our first trip'),
    ('🏡', 'We became roommates'),
    ('🎓', 'We graduated'),
    ('🎂', 'A birthday to remember'),
    ('🌟', 'An unforgettable day'),
  ];

  static const _couplePresets = [
    ('💬', 'Our first conversation'),
    ('☕', 'Our first date'),
    ('💋', 'Our first kiss'),
    ('💞', 'We became official'),
    ('✈️', 'Our first trip'),
    ('🏡', 'We moved in together'),
    ('💍', 'We got engaged'),
    ('🎂', 'A birthday to remember'),
    ('🌟', 'An unforgettable day'),
  ];

  final String id;
  final DateTime date;
  final String title;
  final String emoji;
  final String note;
  final String? photoPath;
  final String createdBy;

  /// Generated by the app (the day you paired, your anniversary…), not stored.
  final bool auto;

  Map<String, dynamic> toJson() => {
    'date': _ms(date),
    'dateKey': dayKey(date),
    'title': title,
    'emoji': emoji,
    'note': note,
    'photoPath': photoPath,
    'createdBy': createdBy,
  };
}

// ------------------------------------------------------------------- shrine

@immutable
class ShrineFavorite {
  const ShrineFavorite(this.label, this.value);

  factory ShrineFavorite.fromJson(Map<String, dynamic> j) =>
      ShrineFavorite(_typed(j['label']), j['value'] as String? ?? '');

  final String label;
  final String value;

  Map<String, dynamic> toJson() => {'label': label, 'value': value};

  @override
  bool operator ==(Object other) => other is ShrineFavorite && other.label == label && other.value == value;

  @override
  int get hashCode => Object.hash(label, value);
}

/// "My love shrine": a space each member builds for the other one.
/// `pairs/{pairId}/shrines/{ownerUid}` — only the owner writes it.
@immutable
class Shrine {
  const Shrine({
    required this.ownerUid,
    this.title = '',
    this.theme = 'rose',
    this.coverPath,
    this.photos = const [],
    this.favorites = const [],
    this.messages = const [],
    this.pinnedItemIds = const [],
    this.updatedAt,
  });

  factory Shrine.fromJson(String ownerUid, Map<String, dynamic> j) => Shrine(
    ownerUid: ownerUid,
    title: _typed(j['title']),
    theme: j['theme'] as String? ?? 'rose',
    coverPath: j['coverPath'] as String?,
    photos: (j['photos'] as List?)?.cast<String>() ?? const [],
    favorites: (j['favorites'] as List?)?.map((f) => ShrineFavorite.fromJson(_map(f))).toList() ?? const [],
    messages: (j['messages'] as List?)?.cast<String>() ?? const [],
    pinnedItemIds: (j['pinnedItemIds'] as List?)?.cast<String>() ?? const [],
    updatedAt: _date(j['updatedAt']),
  );

  static const maxPhotos = 9;
  static const maxFavorites = 12;
  static const maxMessages = 20;
  static const maxPinned = 12;
  static const maxTitle = 60;
  static const maxText = 300;

  static const themes = ['rose', 'lavender', 'sunset', 'midnight', 'mint'];

  static const favoriteLabels = [
    'Food',
    'Song',
    'Movie',
    'Colour',
    'Place',
    'Flower',
    'Drink',
    'Smell',
    'Memory',
    'Thing about you',
  ];

  final String ownerUid;
  final String title;
  final String theme;
  final String? coverPath;
  final List<String> photos;
  final List<ShrineFavorite> favorites;
  final List<String> messages;
  final List<String> pinnedItemIds;
  final DateTime? updatedAt;

  bool get isEmpty =>
      coverPath == null && photos.isEmpty && favorites.isEmpty && messages.isEmpty && pinnedItemIds.isEmpty;

  Shrine copyWith({
    String? title,
    String? theme,
    String? Function()? coverPath,
    List<String>? photos,
    List<ShrineFavorite>? favorites,
    List<String>? messages,
    List<String>? pinnedItemIds,
  }) => Shrine(
    ownerUid: ownerUid,
    title: title ?? this.title,
    theme: theme ?? this.theme,
    coverPath: coverPath == null ? this.coverPath : coverPath(),
    photos: photos ?? this.photos,
    favorites: favorites ?? this.favorites,
    messages: messages ?? this.messages,
    pinnedItemIds: pinnedItemIds ?? this.pinnedItemIds,
    updatedAt: updatedAt,
  );

  Map<String, dynamic> toJson() => {
    'title': title,
    'theme': theme,
    'coverPath': coverPath,
    'photos': photos,
    'favorites': favorites.map((f) => f.toJson()).toList(),
    'messages': messages,
    'pinnedItemIds': pinnedItemIds,
    'updatedAt': _ms(updatedAt),
  };
}

// ------------------------------------------------------------- date planner

/// How many dates you want per week or month.
@immutable
class DateGoal {
  const DateGoal({required this.count, this.perMonth = false});

  factory DateGoal.fromJson(Map<String, dynamic> j) =>
      DateGoal(count: (j['count'] as num?)?.toInt().clamp(1, maxCount) ?? 1, perMonth: j['per'] == 'month');

  static const maxCount = 14;

  final int count;
  final bool perMonth;

  /// "2 dates a week"; best friends have hangouts.
  String labelFor(PairMode mode) =>
      '$count ${mode == PairMode.friends ? 'hangout' : 'date'}${count == 1 ? '' : 's'} a ${perMonth ? 'month' : 'week'}';

  /// Start of the current goal period (Sunday, or the 1st of the month).
  DateTime periodStart(DateTime now) => perMonth ? DateTime(now.year, now.month) : startOfWeek(now);

  DateTime periodEnd(DateTime now) {
    final s = periodStart(now);
    return perMonth ? DateTime(s.year, s.month + 1) : s.add(const Duration(days: 7));
  }

  /// The period before the one that starts at [start].
  DateTime previousStart(DateTime start) =>
      perMonth ? DateTime(start.year, start.month - 1) : start.subtract(const Duration(days: 7));

  Map<String, dynamic> toJson() => {'count': count, 'per': perMonth ? 'month' : 'week'};
}

/// A date idea from the built-in catalogue.
@immutable
class DateIdea {
  const DateIdea(this.id, this.emoji, this.title, {this.virtual = false, this.vibe = 'cozy'});

  final String id;
  final String emoji;
  final String title;
  final bool virtual;

  /// cozy · active · food · creative · adventure
  final String vibe;
}

const dateIdeas = [
  DateIdea('picnic', '🧺', 'Sunset picnic'),
  DateIdea('cook', '🍝', 'Cook a new recipe together', vibe: 'food'),
  DateIdea('stargaze', '🌌', 'Stargazing night'),
  DateIdea('museum', '🖼️', 'Museum or gallery afternoon', vibe: 'creative'),
  DateIdea('hike', '🥾', 'Hike to a view', vibe: 'active'),
  DateIdea('arcade', '🕹️', 'Arcade or bowling night', vibe: 'active'),
  DateIdea('market', '🧀', 'Explore a food market', vibe: 'food'),
  DateIdea('daytrip', '🚆', 'Day trip somewhere new', vibe: 'adventure'),
  DateIdea('pottery', '🏺', 'Pottery or painting class', vibe: 'creative'),
  DateIdea('karaoke', '🎤', 'Karaoke night', vibe: 'active'),
  DateIdea('breakfast', '🥞', 'Breakfast in bed'),
  DateIdea('bikes', '🚲', 'Bike ride and ice cream', vibe: 'active'),
  DateIdea('movie_v', '🎬', 'Watch a movie in sync', virtual: true),
  DateIdea('dinner_v', '🍜', 'Dinner over video call', virtual: true, vibe: 'food'),
  DateIdea('game_v', '🎮', 'Play an online game together', virtual: true, vibe: 'active'),
  DateIdea('quiz_v', '❓', 'Play 36 questions', virtual: true),
  DateIdea('tour_v', '🌍', 'Take a virtual museum tour', virtual: true, vibe: 'creative'),
  DateIdea('cook_v', '👩‍🍳', 'Cook the same recipe on video', virtual: true, vibe: 'food'),
  DateIdea('playlist_v', '🎧', 'Make a playlist for each other', virtual: true, vibe: 'creative'),
  DateIdea('walk_v', '📞', 'Walk and talk on the phone', virtual: true, vibe: 'active'),
  DateIdea('stars_v', '✨', 'Stargaze on a call', virtual: true),
  DateIdea('letters_v', '💌', 'Write each other a letter, read it live', virtual: true, vibe: 'creative'),
];

/// The ideas for a couple's date, or for best friends to hang out.
List<DateIdea> dateIdeasFor(PairMode mode) => [
  for (final i in dateIdeas)
    if (i.id == 'breakfast' && mode == PairMode.friends)
      const DateIdea('brunch', '🥞', 'Brunch somewhere new', vibe: 'food')
    else
      i,
];

// -------------------------------------------------------------------- to-dos

/// A shared to-do list. `pairs/{pairId}/todoLists/{id}`.
@immutable
class TodoList {
  const TodoList({required this.id, required this.title, required this.createdBy, this.emoji = '📝', this.createdAt});

  factory TodoList.fromJson(String id, Map<String, dynamic> j) => TodoList(
    id: id,
    title: _typed(j['title']),
    emoji: j['emoji'] as String? ?? '📝',
    createdBy: j['createdBy'] as String? ?? '',
    createdAt: _date(j['createdAt']),
  );

  static const maxTitle = 40;

  final String id;
  final String title;
  final String emoji;
  final String createdBy;
  final DateTime? createdAt;

  Map<String, dynamic> toJson() => {
    'title': title,
    'emoji': emoji,
    'createdBy': createdBy,
    'createdAt': _ms(createdAt),
  };
}

/// A shared task. `pairs/{pairId}/todos/{id}`.
@immutable
class Todo {
  const Todo({
    required this.id,
    required this.listId,
    required this.text,
    required this.createdBy,
    this.assignee,
    this.due,
    this.doneBy,
    this.doneAt,
    this.createdAt,
  });

  factory Todo.fromJson(String id, Map<String, dynamic> j) => Todo(
    id: id,
    listId: j['listId'] as String? ?? '',
    text: _typed(j['text']),
    assignee: j['assignee'] as String?,
    // A day, not a moment: the key keeps it the same day for both partners.
    due: parseDayKey(j['dueKey']) ?? _date(j['due']),
    doneBy: j['doneBy'] as String?,
    doneAt: _date(j['doneAt']),
    createdBy: j['createdBy'] as String? ?? '',
    createdAt: _date(j['createdAt']),
  );

  static const maxText = 200;

  final String id;
  final String listId;
  final String text;

  /// uid of who should do it; null = both of you.
  final String? assignee;
  final DateTime? due;
  final String? doneBy;
  final DateTime? doneAt;
  final String createdBy;
  final DateTime? createdAt;

  bool get isDone => doneAt != null || doneBy != null;

  bool isFor(String? uid) => assignee == null || assignee == uid;

  bool isOverdue(DateTime now) {
    final d = due;
    if (d == null || isDone) return false;
    return DateTime(d.year, d.month, d.day).isBefore(DateTime(now.year, now.month, now.day));
  }

  Map<String, dynamic> toJson() => {
    'listId': listId,
    'text': text,
    'assignee': assignee,
    'due': _ms(due),
    'doneBy': doneBy,
    'doneAt': _ms(doneAt),
    'createdBy': createdBy,
    'createdAt': _ms(createdAt),
  };
}

// ------------------------------------------------------------------ wishlist

enum WishCategory {
  gift('🎁', 'Gift'),
  date('💑', 'Date idea'),
  restaurant('🍽️', 'Restaurant'),
  travel('✈️', 'Travel'),
  experience('🎟️', 'Experience'),
  other('✨', 'Other');

  WishCategory(this.emoji, this.label);

  final String emoji;
  final String label;

  /// Best friends have ideas for a hangout, not for a date.
  String emojiFor(PairMode mode) => this == date && mode == PairMode.friends ? '👯' : emoji;

  String labelFor(PairMode mode) => this == date && mode == PairMode.friends ? 'Hangout idea' : label;

  static WishCategory parse(Object? v) => WishCategory.values.firstWhere((c) => c.name == v, orElse: () => other);
}

/// Something one of you wants, or something you want to do together.
/// `pairs/{pairId}/wishes/{id}`.
///
/// Gifts belong to [ownerUid] (the person who wants it); the partner can
/// secretly claim it (`wishClaims/{wishId}`, readable only by the claimer).
/// Everything else is shared ([ownerUid] null) and can be ticked off.
@immutable
class Wish {
  const Wish({
    required this.id,
    required this.title,
    required this.createdBy,
    this.category = WishCategory.other,
    this.note = '',
    this.url = '',
    this.price = '',
    this.photoPath,
    this.ownerUid,
    this.doneAt,
    this.createdAt,
  });

  factory Wish.fromJson(String id, Map<String, dynamic> j) => Wish(
    id: id,
    title: _typed(j['title']),
    category: WishCategory.parse(j['category']),
    note: _typed(j['note']),
    url: j['url'] as String? ?? '',
    price: j['price'] as String? ?? '',
    photoPath: j['photoPath'] as String?,
    ownerUid: j['ownerUid'] as String?,
    createdBy: j['createdBy'] as String? ?? '',
    doneAt: _date(j['doneAt']),
    createdAt: _date(j['createdAt']),
  );

  static const maxTitle = 80;
  static const maxNote = 300;
  static const maxUrl = 500;
  static const maxPrice = 20;

  final String id;
  final String title;
  final WishCategory category;
  final String note;
  final String url;
  final String price;
  final String? photoPath;

  /// Gifts: who wants it. Null for shared wishes.
  final String? ownerUid;
  final String createdBy;

  /// Shared wishes: when you did it together. Gifts: when it was received.
  final DateTime? doneAt;
  final DateTime? createdAt;

  bool get isGift => category == WishCategory.gift;

  Map<String, dynamic> toJson() => {
    'title': title,
    'category': category.name,
    'note': note,
    'url': url,
    'price': price,
    'photoPath': photoPath,
    'ownerUid': ownerUid,
    'createdBy': createdBy,
    'doneAt': _ms(doneAt),
    'createdAt': _ms(createdAt),
  };
}

// --------------------------------------------------------------------- chat

enum MessageType {
  text,
  photo,
  voice,

  /// A disappearing photo: opens [ChatMessage.viewLimit] times, then the
  /// file is deleted. Can't be saved.
  snap,

  /// A system line ("📸 Sam took a screenshot"), see [ChatEvent].
  event;

  static MessageType parse(Object? v) => MessageType.values.firstWhere((t) => t.name == v, orElse: () => text);
}

/// Disappearing messages: how long new chat messages are kept. A pair
/// setting (either member changes it); each message keeps the setting it
/// was sent with.
enum ChatTtl {
  /// Deleted once the partner has seen it and left the chat.
  viewed,
  day,
  week,
  month,
  year,
  never;

  /// New pairs (and pairs that never chose) delete chats after a day.
  static const fallback = ChatTtl.day;

  /// Shown when the partner set it and you try to change it.
  static const lockedMessage = 'Only the person who set this can change it. Ask them to change it.';

  static ChatTtl parse(Object? v) => values.firstWhere((t) => t.name == v, orElse: () => fallback);

  /// For messages: those sent before this setting existed have none (kept).
  static ChatTtl? tryParse(Object? v) => values.where((t) => t.name == v).firstOrNull;

  Duration? get duration => switch (this) {
    day => const Duration(days: 1),
    week => const Duration(days: 7),
    month => const Duration(days: 30),
    year => const Duration(days: 365),
    viewed || never => null,
  };

  String get label => switch (this) {
    viewed => 'After viewing',
    day => '24 hours',
    week => '7 days',
    month => '1 month',
    year => '1 year',
    never => 'Never',
  };

  /// Fits on the app bar chip.
  String get short => switch (this) {
    viewed => 'Seen',
    day => '24h',
    week => '7d',
    month => '1mo',
    year => '1y',
    never => 'Off',
  };

  /// For a request: "make messages disappear after 7 days".
  String get wish => switch (this) {
    never => 'auto-delete off',
    _ => 'auto-delete: $choice',
  };

  /// Chat lines, short: "set auto-delete: 7 days" / "turned auto-delete off".
  String get sentence => switch (this) {
    never => 'turned auto-delete off',
    _ => 'set auto-delete: $choice',
  };

  /// The setting in a couple of words: "7 days", "after seen", "off".
  String get choice => switch (this) {
    viewed => 'after seen',
    never => 'off',
    _ => label,
  };
}

/// What a [MessageType.event] message reports.
enum ChatEvent {
  /// Someone took a screenshot while the chat or a snap was open.
  screenshot,

  /// Someone started recording the screen while the chat was open.
  recording,

  /// Someone saved a chat photo to their phone.
  saved,

  /// Someone changed disappearing messages (the new [ChatTtl] is the text).
  ttl,

  /// The partner asks whoever owns the disappearing setting to change it
  /// (the wanted [ChatTtl] is the text). The owner can accept it in the chat.
  ttlRequest,

  /// The owner said no to a [ttlRequest] (replyTo points at it; the text is
  /// the setting that was asked for).
  ttlDecline,

  /// An audio call finished (written by the server). The sender is who
  /// called; the text is the [CallStatus] name and durationMs its length.
  call;

  static ChatEvent? parse(Object? v) => ChatEvent.values.where((e) => e.name == v).firstOrNull;
}

/// What Insights counts on the server rather than loading (see
/// CloserBackend.countActivity).
enum ActivityKind {
  chat,
  items;

  /// Message types that are something said (not events like a call line).
  static const chatTypes = ['text', 'photo', 'voice', 'snap'];
}

/// What a reply points at, copied into the reply so it still shows if the
/// original is deleted.
@immutable
class ReplyRef {
  const ReplyRef({required this.id, required this.senderId, required this.preview});

  factory ReplyRef.fromJson(Map<String, dynamic> j) => ReplyRef(
    id: j['id'] as String? ?? '',
    senderId: j['senderId'] as String? ?? '',
    preview: j['preview'] == _oldSnap ? snap : _typed(j['preview']),
  );

  final String id;
  final String senderId;

  /// Short text: the message start, "📷 Photo", "🎤 Voice message" or
  /// "🎥 Snap".
  final String preview;

  /// A video snap's summary (functions/src/chat.ts looks for its emoji).
  static const snap = '🎥 Snap';

  /// The same in messages from before the ghost was replaced.
  static const _oldSnap = '👻 Snap';

  /// About a video snap, not a photo.
  bool get isSnap => preview == snap;

  /// The rules allow at most this many characters (firestore.rules, replyTo).
  static const maxPreview = 200;

  Map<String, dynamic> toJson() => {
    'id': id,
    'senderId': senderId,
    'preview': preview.length > maxPreview ? '${preview.substring(0, maxPreview - 1)}…' : preview,
  };
}

/// One message in the private chat. `pairs/{pairId}/messages/{id}`.
@immutable
class ChatMessage {
  const ChatMessage({
    required this.id,
    required this.senderId,
    required this.createdAt,
    this.type = MessageType.text,
    this.text = '',
    this.mediaPath,
    this.durationMs = 0,
    this.replyTo,
    this.reactions = const {},
    this.deletedAt,
    this.viewLimit = 0,
    this.views = 0,
    this.event,
    this.ttl,
    this.savedBy,
    this.savedFrom,
    this.unsavedAt,
    this.pending = false,
    this.thumb,
    this.album,
    this.uploading = false,
    this.callAnswered = false,
    this.played = false,
    this.hiddenFor = const {},
  });

  factory ChatMessage.fromJson(String id, Map<String, dynamic> j, {bool pending = false}) => ChatMessage(
    id: id,
    senderId: j['senderId'] as String? ?? '',
    type: MessageType.parse(j['type']),
    text: _typed(j['text']),
    mediaPath: j['mediaPath'] as String?,
    durationMs: (j['durationMs'] as num?)?.toInt() ?? 0,
    replyTo: j['replyTo'] == null ? null : ReplyRef.fromJson(_map(j['replyTo'])),
    reactions: _map(j['reactions']).map((k, v) => MapEntry(k, drawableEmoji('$v'))),
    deletedAt: _date(j['deletedAt']),
    viewLimit: (j['viewLimit'] as num?)?.toInt() ?? 0,
    views: (j['views'] as num?)?.toInt() ?? 0,
    event: ChatEvent.parse(j['event']),
    ttl: ChatTtl.tryParse(j['ttl']),
    savedBy: j['saved'] == true ? j['savedBy'] as String? ?? '' : null,
    savedFrom: ChatTtl.tryParse(j['savedFrom']),
    // Just unsaved, server time not back yet (or offline): count from now,
    // so an old message doesn't vanish meanwhile.
    unsavedAt: _date(j['unsavedAt']) ?? (j.containsKey('unsavedAt') ? DateTime.now() : null),
    // Server timestamps are null until written; show those as "now".
    createdAt: _date(j['createdAt']) ?? DateTime.now(),
    pending: pending,
    thumb: PhotoThumb.parse(j['thumb']),
    callAnswered: j['answered'] == true,
    played: j['played'] == true,
    hiddenFor: {...?(j['hiddenFor'] as List?)?.whereType<String>()},
    album: j['album'] as String?,
    uploading: j['uploading'] == true,
  );

  static const maxText = 2000;

  /// In the chat already while its photo, video or voice file is still
  /// uploading from the sender's phone: it shows at once (like Messenger)
  /// and opens once the file is up.
  final bool uploading;

  /// Photos sent together (picked at once): `<albumId>.<index>`. The chat
  /// shows a run of them as one grid, like Messenger. Each photo is still its
  /// own message (delete, save and reply work per photo).
  final String? album;

  /// The album this photo belongs to, if any.
  String? get albumId {
    final a = album;
    if (a == null || type != MessageType.photo) return null;
    final dot = a.lastIndexOf('.');
    return dot <= 0 ? null : a.substring(0, dot);
  }

  /// Its place in the album (0 = first picked).
  int get albumIndex {
    final a = album;
    final dot = a?.lastIndexOf('.') ?? -1;
    return dot < 0 ? 0 : int.tryParse(a!.substring(dot + 1)) ?? 0;
  }

  /// Photos: a tiny blurred stand-in and the photo's shape, shown while the
  /// real photo loads (never on snaps: that would give them away).
  final PhotoThumb? thumb;

  /// Longest voice message (5 minutes).
  static const maxVoiceMs = 5 * 60 * 1000;

  /// A snap or view-limited photo opens at most this many times.
  static const maxSnapViews = 3;

  /// Longest video snap.
  static const maxVideoSeconds = 15;

  /// How long a snap stays on screen each time it's opened.
  static const snapSeconds = 10;

  final String id;
  final String senderId;
  final MessageType type;
  final String text;

  /// Photo or voice file: storage ref (Firebase) or local path.
  final String? mediaPath;
  final int durationMs;
  final ReplyRef? replyTo;

  /// uid → emoji.
  final Map<String, String> reactions;
  final DateTime? deletedAt;

  /// Snaps: how many times the partner may open it (1 to 3).
  final int viewLimit;

  /// Snaps: how many times the partner has opened it.
  final int views;

  /// Events: what happened (sent by the person who did it).
  final ChatEvent? event;

  /// Disappearing setting it was sent with (null: older message, kept).
  /// A saved message has [ChatTtl.never] while saved.
  final ChatTtl? ttl;

  /// Who saved it (swipe right): saved messages never disappear. Null when
  /// not saved.
  final String? savedBy;

  /// The disappearing setting it had before it was saved; unsaving puts it
  /// back.
  final ChatTtl? savedFrom;

  /// When it was last unsaved: its disappearing time counts from here, so
  /// an old message doesn't vanish the moment it's unsaved.
  final DateTime? unsavedAt;
  final DateTime createdAt;

  /// Not yet confirmed by the server (sent offline).
  final bool pending;

  /// Who deleted it for themselves only: gone from their chat, still in the
  /// other's.
  final Set<String> hiddenFor;

  bool get isDeleted => deletedAt != null;

  /// A call line nobody needs telling about (answered or declined): only a
  /// missed call counts as unread or makes a notice.
  bool get isQuietCall => event == ChatEvent.call && !isMissedCall;

  /// A call from the partner nobody picked up: worth a "Call back". One that
  /// was picked up but never connected isn't missed.
  bool get isMissedCall => event == ChatEvent.call && CallStatus.parse(text) == CallStatus.missed && !callAnswered;

  /// A call line for a call that was picked up (set by the server), even if
  /// the audio never connected.
  final bool callAnswered;

  /// A voice note its recipient has played ("after viewing" chats keep it
  /// until then).
  final bool played;
  bool get isSaved => savedBy != null;

  /// Seen in full by its recipient, for "after viewing" chats: a snap opened
  /// its last time and a voice note played. Anything else once read.
  bool get consumed => switch (type) {
    MessageType.snap => snapUsedUp,
    MessageType.voice => played || (!uploading && mediaPath == null) || createdAt.isBefore(playedSince),
    _ => true,
  };

  /// Voice notes from before apps marked them played went once read.
  static final playedSince = DateTime.utc(2026, 12, 6, 11);

  /// Text, photos, voice and snaps can be saved (events, deleted messages
  /// and used-up snaps have nothing to keep). A saved snap only skips the
  /// disappearing schedule: it still opens as many times as its sender chose.
  bool get canSave => !isDeleted && !pending && !uploading && type != MessageType.event && !snapUsedUp;
  bool get isSnap => type == MessageType.snap;

  /// A video snap (the ghost button). Other snaps are view-limited photos
  /// (picked with the photo button). Video snaps carry their length.
  bool get isVideoSnap => isSnap && durationMs > 0;
  bool get isEvent => type == MessageType.event;

  /// When a timed message disappears (null: kept, or "after viewing").
  /// Counted from the later of sending and the last unsave.
  DateTime? get expiresAt => switch (ttl?.duration) {
    final d? => (unsavedAt != null && unsavedAt!.isAfter(createdAt) ? unsavedAt! : createdAt).add(d),
    null => null,
  };

  bool isExpired(DateTime now) => expiresAt?.isBefore(now) ?? false;

  /// Snap opened as many times as allowed (or its file is gone), saved or
  /// not.
  bool get snapUsedUp => isSnap && !uploading && (mediaPath == null || views >= viewLimit);
  int get snapViewsLeft => isSnap ? (viewLimit - views).clamp(0, maxSnapViews) : 0;

  /// One-line summary for replies and notifications.
  String get preview => switch (type) {
    _ when isDeleted => 'Deleted message',
    MessageType.photo => text.isEmpty ? '📷 Photo' : '📷 ${_short(text)}',
    MessageType.voice => '🎤 Voice message',
    MessageType.snap => isVideoSnap ? ReplyRef.snap : '📷 Photo',
    MessageType.event => switch (event) {
      ChatEvent.screenshot => '📸 Took a screenshot',
      ChatEvent.recording => '🔴 Recorded the screen',
      ChatEvent.saved => '⬇️ Saved a photo',
      ChatEvent.ttl => '⏱️ Changed disappearing messages',
      ChatEvent.ttlRequest => '⏱️ Asked to change disappearing messages',
      ChatEvent.ttlDecline => '⏱️ Kept disappearing messages as they are',
      ChatEvent.call => CallStatus.parse(text) == CallStatus.ended || callAnswered ? 'Call' : 'Missed call',
      null => '✨ Update the app to see this',
    },
    MessageType.text => _short(text),
  };

  static String _short(String t) => t.length > 80 ? '${t.substring(0, 79)}…' : t;

  /// What the partner is told about this message (a banner or notification),
  /// worded for them as the push is (functions/src/chat.ts `preview`).
  String get noticeText {
    if (isDeleted) return preview;
    final what = (replyTo?.isSnap ?? false) ? 'snap' : 'photo';
    return switch (type) {
      MessageType.snap => isVideoSnap ? '🎥 Sent you a snap' : '📷 Sent you a photo',
      MessageType.event => switch (event) {
        ChatEvent.screenshot =>
          replyTo == null ? '📸 Took a screenshot of the chat' : '📸 Took a screenshot of your $what',
        ChatEvent.recording => replyTo == null ? '🔴 Recorded the chat screen' : '🔴 Recorded the screen on your $what',
        ChatEvent.saved => '⬇️ Saved your photo',
        ChatEvent.ttlRequest => '⏱️ Asked you to change disappearing messages',
        ChatEvent.call when isMissedCall => 'Missed call',
        _ => preview,
      },
      _ => preview,
    };
  }

  Map<String, dynamic> toJson() => {
    'senderId': senderId,
    'type': type.name,
    'text': text,
    'mediaPath': mediaPath,
    'durationMs': durationMs,
    'replyTo': replyTo?.toJson(),
    'reactions': reactions,
    'deletedAt': _ms(deletedAt),
    'viewLimit': viewLimit,
    'views': views,
    'event': event?.name,
    'ttl': ttl?.name,
    if (savedBy != null) ...{'saved': true, 'savedBy': savedBy, 'savedFrom': savedFrom?.name ?? ChatTtl.never.name},
    if (unsavedAt != null) 'unsavedAt': _ms(unsavedAt),
    'createdAt': _ms(createdAt),
    'album': ?album,
    if (uploading) 'uploading': true,
    if (callAnswered) 'answered': true,
    if (played) 'played': true,
    if (hiddenFor.isNotEmpty) 'hiddenFor': hiddenFor.toList(),
  };
}

/// What the app needs to send a message. [localPath] is a picked photo or
/// a recorded voice file, uploaded by the backend.
@immutable
class ChatDraft {
  const ChatDraft({
    this.type = MessageType.text,
    this.text = '',
    this.localPath,
    this.durationMs = 0,
    this.replyTo,
    this.viewLimit = 0,
    this.event,
    this.ttl,
    this.album,
  });

  final MessageType type;
  final String text;
  final String? localPath;

  /// Photos picked together: `<albumId>.<index>` (see [ChatMessage.album]).
  final String? album;
  final int durationMs;
  final ReplyRef? replyTo;

  /// Snaps: 1 to 3 views.
  final int viewLimit;

  /// Events only.
  final ChatEvent? event;

  /// Disappearing setting; null = the pair's current one (backend fills it).
  final ChatTtl? ttl;

  ChatDraft withTtl(ChatTtl t) => ChatDraft(
    type: type,
    text: text,
    localPath: localPath,
    durationMs: durationMs,
    replyTo: replyTo,
    viewLimit: viewLimit,
    event: event,
    ttl: t,
    album: album,
  );

  /// Photos and photo snaps upload as a jpg.
  bool get isImage => type == MessageType.photo || (type == MessageType.snap && !isVideo);

  /// Video snaps (with their length in [durationMs]) upload as an mp4.
  bool get isVideo => type == MessageType.snap && durationMs > 0;
}

/// Per-member chat state: last read time and "typing…".
/// `pairs/{pairId}/chatState/{uid}`.
@immutable
class ChatState {
  const ChatState({
    this.readAt,
    this.typingUntil,
    this.openUntil,
    this.typingAt,
    this.openAt,
    this.deliveredAt,
    this.hidden = const {},
  });

  factory ChatState.fromJson(Map<String, dynamic> j) => ChatState(
    readAt: _date(j['readAt']),
    deliveredAt: _date(j['deliveredAt']),
    typingUntil: _date(j['typingUntil']),
    openUntil: _date(j['openUntil']),
    typingAt: _date(j['typingAt']),
    openAt: _date(j['openAt']),
    hidden: {...?(j['hidden'] as List?)?.whereType<String>()},
  );

  /// "After viewing" messages this member saw, then left the chat while the
  /// partner was still in it: gone for them, still there for the partner
  /// until they leave too (then they're deleted).
  final Set<String> hidden;

  final DateTime? readAt;
  final DateTime? typingUntil;

  /// Their phone last got your messages (the app opened, or a push came):
  /// "Delivered" before "Seen".
  final DateTime? deliveredAt;

  /// Set while the chat is on their screen (refreshed every minute), so
  /// "after viewing" messages aren't deleted under them.
  final DateTime? openUntil;

  /// When [typingUntil] / [openUntil] were written, by the server's clock:
  /// the phone's own may run minutes behind, which made it never "in the
  /// chat" (and "after viewing" messages went while they read them).
  final DateTime? typingAt;
  final DateTime? openAt;

  static DateTime? _later(DateTime? a, DateTime? b) => a == null ? b : (b == null || a.isAfter(b) ? a : b);

  bool isTyping(DateTime now) => _later(typingUntil, typingAt?.add(const Duration(seconds: 6)))?.isAfter(now) ?? false;
  bool isInChat(DateTime now) => _later(openUntil, openAt?.add(const Duration(seconds: 90)))?.isAfter(now) ?? false;

  Map<String, dynamic> toJson() => {
    'readAt': _ms(readAt),
    'deliveredAt': _ms(deliveredAt),
    'typingUntil': _ms(typingUntil),
    'openUntil': _ms(openUntil),
    'typingAt': _ms(typingAt),
    'openAt': _ms(openAt),
    if (hidden.isNotEmpty) 'hidden': hidden.toList(),
  };
}

// ---------------------------------------------------------- goodnight ritual

/// One member's goodnight: a message, the best moment of their day, an
/// optional voice note and a kiss.
@immutable
class GoodnightEntry {
  const GoodnightEntry({
    this.message = '',
    this.moment = '',
    this.momentPhotoPath,
    this.voicePath,
    this.voiceMs = 0,
    this.kiss = false,
    this.sentAt,
  });

  factory GoodnightEntry.fromJson(Map<String, dynamic> j) => GoodnightEntry(
    message: _typed(j['message']),
    moment: _typed(j['moment']),
    momentPhotoPath: j['momentPhotoPath'] as String?,
    voicePath: j['voicePath'] as String?,
    voiceMs: (j['voiceMs'] as num?)?.toInt() ?? 0,
    kiss: j['kiss'] as bool? ?? false,
    sentAt: _date(j['sentAt']),
  );

  static const maxText = 500;

  final String message;

  /// Favourite moment of the day.
  final String moment;
  final String? momentPhotoPath;
  final String? voicePath;
  final int voiceMs;
  final bool kiss;
  final DateTime? sentAt;

  bool get isEmpty =>
      message.trim().isEmpty && moment.trim().isEmpty && momentPhotoPath == null && voicePath == null && !kiss;

  Map<String, dynamic> toJson() => {
    'message': message,
    'moment': moment,
    'momentPhotoPath': momentPhotoPath,
    'voicePath': voicePath,
    'voiceMs': voiceMs,
    'kiss': kiss,
    'sentAt': _ms(sentAt),
  };
}

/// The goodnight ritual for one night. `pairs/{pairId}/goodnights/{night}`
/// where night is the yyyy-mm-dd the evening started (before 05:00 still
/// counts as the night before).
@immutable
class Goodnight {
  const Goodnight({required this.night, this.entries = const {}});

  factory Goodnight.fromJson(String night, Map<String, dynamic> j) =>
      Goodnight(night: night, entries: _map(j['entries']).map((k, v) => MapEntry(k, GoodnightEntry.fromJson(_map(v)))));

  /// The ritual opens at 18:00; until 05:00 it still belongs to that night.
  static const opensAtHour = 18;
  static const nightEndsHour = 5;

  final String night;

  /// uid → entry.
  final Map<String, GoodnightEntry> entries;

  bool doneBy(String? uid) => uid != null && entries[uid] != null;

  bool complete(List<String> members) => members.isNotEmpty && members.every(doneBy);

  /// The night key for [now]: today, or yesterday before 05:00.
  static String keyFor(DateTime now) {
    final d = now.hour < nightEndsHour ? now.subtract(const Duration(days: 1)) : now;
    return '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
  }

  /// Tonight's ritual for whoever is asking: the doc for [now]'s night on
  /// this phone, or, when the partner lives in another timezone and their
  /// own night (on their clock) is a different date, theirs. That one
  /// counts once either of you wrote in it, so a goodnight said in the
  /// partner's morning answers their night. Same timezone: always this
  /// phone's night, as before.
  static Goodnight? tonight(
    List<Goodnight> all,
    DateTime now, {
    String? me,
    String? partnerUid,
    String? partnerTimezone,
  }) {
    final key = keyFor(now);
    final exact = all.where((g) => g.night == key).firstOrNull;
    if (exact != null && (exact.doneBy(partnerUid) || exact.doneBy(me))) return exact;
    final zone = partnerTimezone;
    if (zone == null || zone.isEmpty || zone == 'UTC') return exact;
    final theirKey = keyFor(wallClockIn(zone, now));
    if (theirKey == key) return exact;
    final theirs = all.where((g) => g.night == theirKey).firstOrNull;
    if (theirs != null && (theirs.doneBy(partnerUid) || theirs.doneBy(me))) return theirs;
    return exact;
  }

  /// Evening (18:00–05:00), when the ritual is meant to happen.
  static bool isEvening(DateTime now) => now.hour >= opensAtHour || now.hour < nightEndsHour;

  Map<String, dynamic> toJson() => {'entries': entries.map((k, v) => MapEntry(k, v.toJson()))};
}

// --------------------------------------------------------------- mood log

/// One day's mood for one member. `pairs/{pairId}/moods/{uid}_{yyyy-mm-dd}`
/// (the last mood set that day wins).
@immutable
class MoodEntry {
  const MoodEntry({required this.uid, required this.date, required this.emoji, required this.label});

  factory MoodEntry.fromJson(Map<String, dynamic> j) => MoodEntry(
    uid: j['uid'] as String? ?? '',
    date: j['date'] as String? ?? '',
    emoji: drawableEmoji(j['emoji'] as String? ?? '🙂'),
    label: _typed(j['label']),
  );

  final String uid;

  /// yyyy-mm-dd
  final String date;
  final String emoji;
  final String label;

  /// 1 (low) .. 5 (great), for the mood trend.
  int get score => scoreFor(label);

  static int scoreFor(String label) => switch (label.toLowerCase()) {
    'loved' || 'excited' => 5,
    'happy' || 'calm' => 4,
    'sleepy' || 'hungry' || 'cold' => 3,
    'stressed' || 'busy' || 'tired' => 2,
    'sad' || 'sick' => 1,
    _ => 3,
  };

  Map<String, dynamic> toJson() => {'uid': uid, 'date': date, 'emoji': emoji, 'label': label};
}

// ------------------------------------------------------------------ calls

/// Where an audio call is (pairs/{pairId}/calls/{callId}, written by the
/// startCall / answerCall / endCall functions).
enum CallStatus {
  ringing,
  accepted,
  declined,
  missed,
  ended;

  bool get isOver => this != ringing && this != accepted;

  static CallStatus parse(Object? v) => values.firstWhere((s) => s.name == v, orElse: () => ended);
}

@immutable
class Call {
  const Call({
    required this.id,
    required this.callerId,
    required this.calleeId,
    required this.status,
    this.answeredAt,
    this.ringingAt,
  });

  factory Call.fromJson(String id, Map<String, dynamic> j) => Call(
    id: id,
    callerId: j['callerId'] as String? ?? '',
    calleeId: j['calleeId'] as String? ?? '',
    status: CallStatus.parse(j['status']),
    answeredAt: _date(j['answeredAt']),
    ringingAt: _date(j['ringingAt']),
  );

  final String id;
  final String callerId;
  final String calleeId;
  final CallStatus status;
  final DateTime? answeredAt;

  /// When the partner's phone started ringing (null: not reached yet).
  final DateTime? ringingAt;
}

/// What the app needs to join a call's Agora channel (the channel is the
/// call id).
@immutable
class CallJoin {
  const CallJoin({
    required this.callId,
    required this.appId,
    required this.token,
    required this.uid,
    this.ringMs = 45000,
    this.answered = false,
    this.limitMs,
  });

  factory CallJoin.fromJson(Map<String, dynamic> j) => CallJoin(
    callId: j['callId'] as String? ?? '',
    appId: j['appId'] as String? ?? '',
    token: j['token'] as String? ?? '',
    uid: (j['uid'] as num?)?.toInt() ?? 0,
    ringMs: (j['ringMs'] as num?)?.toInt() ?? 45000,
    answered: j['answered'] == true,
    limitMs: (j['limitMs'] as num?)?.toInt(),
  );

  final String callId;
  final String appId;
  final String token;
  final int uid;
  final int ringMs;

  /// The partner was calling at the same moment: startCall picked up their
  /// call instead of starting a new one.
  final bool answered;

  /// Call time the pair has left today (null: no limit, e.g. the local
  /// backend). The server stops renewing the call's token after it.
  final int? limitMs;
}
