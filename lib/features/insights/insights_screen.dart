import 'dart:math' as math;

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/chat_media_cache.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/love/love_widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Chart colours from the Figma "insights screen": you in pink, your
/// partner in violet.
const _meColor = Color(0xFFFF5C9E);
const _partnerColor = Color(0xFF6A3DF0);

/// Something you did together, with who did it and when (for charts).
typedef Act = ({String uid, DateTime at, String kind});

/// Where the server's counts of messages and items are: only [ready] ones may
/// be shown as numbers, or "0 things shared" would mean "not counted yet".
enum Counts { counting, ready, failed }

/// Everything the insights are built from, gathered from the providers.
@immutable
class InsightData {
  const InsightData({
    required this.me,
    required this.partner,
    required this.pair,
    required this.acts,
    required this.items,
    required this.capsules,
    required this.events,
    required this.moods,
    required this.missMeters,
    required this.goodnights,
    required this.games,
    required this.timeline,
    this.counted = const {},
    this.counts = Counts.ready,
    this.firstItem,
  });

  final String me;
  final String partner;
  final Pair pair;
  final List<Act> acts;
  final List<Item> items;
  final List<Capsule> capsules;
  final List<Countdown> events;
  final List<MoodEntry> moods;
  final List<MissMeter> missMeters;
  final List<Goodnight> goodnights;
  final List<Game> games;
  final List<TimelineEntry> timeline;

  /// The pair's first item ever (the live list has only the newest).
  final Item? firstItem;

  /// Chat messages and items per chart week (oldest first), (mine, theirs),
  /// counted on the server instead of loaded (empty until [counts] is ready).
  final Map<ActivityKind, List<(int, int)>> counted;
  final Counts counts;

  /// Activity counts per week for the last [InsightsScreen.chartWeeks]
  /// weeks (oldest first), split into (mine, theirs).
  List<(DateTime, int, int)> weekly(DateTime now) {
    final weeks = chartWeeks(now);
    return [
      for (final (w, (start, end)) in weeks.indexed)
        () {
          final inWeek = acts.where((a) => !a.at.isBefore(start) && a.at.isBefore(end));
          var mine = inWeek.where((a) => a.uid == me).length;
          var theirs = inWeek.where((a) => a.uid == partner).length;
          for (final c in counted.values) {
            if (w < c.length) {
              mine += c[w].$1;
              theirs += c[w].$2;
            }
          }
          return (start, mine, theirs);
        }(),
    ];
  }

  /// (mine, theirs) for one kind of activity. Chat and items: over the
  /// chart's weeks (counted on the server).
  (int, int) split(String kind) {
    final c = switch (kind) {
      'chat' => counted[ActivityKind.chat],
      'items' => counted[ActivityKind.items],
      _ => null,
    };
    if (c != null) return c.fold((0, 0), (t, w) => (t.$1 + w.$1, t.$2 + w.$2));
    final k = acts.where((a) => a.kind == kind);
    return (k.where((a) => a.uid == me).length, k.where((a) => a.uid == partner).length);
  }
}

/// The chart's weeks, oldest first: [start, end) from Sunday to Sunday.
List<(DateTime, DateTime)> chartWeeks(DateTime now, {int weeks = InsightsScreen.chartWeeks}) {
  // Calendar days, not 24-hour steps: a daylight-saving week is 167 or 169
  // hours long.
  final sunday = startOfWeek(now);
  return [
    for (var w = weeks - 1; w >= 0; w--)
      (
        DateTime(sunday.year, sunday.month, sunday.day - 7 * w),
        DateTime(sunday.year, sunday.month, sunday.day - 7 * w + 7),
      ),
  ];
}

/// Chat messages and items per chart week, (mine, theirs): count queries
/// (about 32 reads) instead of loading weeks of messages. Without internet it
/// fails, and counts again once the phone is back online or the user asks.
final _countedProvider = FutureProvider.autoDispose<Map<ActivityKind, List<(int, int)>>>(retry: (_, _) => null, (
  ref,
) async {
  var counted = false;
  void network() {
    if (ChatMediaCache.online.value && !counted) ref.invalidateSelf();
  }

  ChatMediaCache.online.addListener(network);
  ref.onDispose(() => ChatMediaCache.online.removeListener(network));

  final me = ref.watch(authUidProvider).value;
  final pairId = ref.watch(pairIdProvider);
  final partner = ref.watch(partnerUidProvider);
  if (me == null || pairId == null || partner == null) return const {};
  final backend = ref.watch(backendProvider);
  final weeks = chartWeeks(DateTime.now());
  Future<List<(int, int)>> perWeek(ActivityKind kind) => Future.wait([
    for (final (from, to) in weeks)
      Future.wait([
        backend.countActivity(pairId, kind, uid: me, from: from, to: to),
        backend.countActivity(pairId, kind, uid: partner, from: from, to: to),
      ]).then((c) => (c[0], c[1])),
  ]);
  final results = await Future.wait([perWeek(ActivityKind.chat), perWeek(ActivityKind.items)])
      .timeout(Duration(seconds: ChatMediaCache.online.value ? 15 : 3));
  counted = true;
  return {ActivityKind.chat: results[0], ActivityKind.items: results[1]};
});

final _insightsProvider = Provider<InsightData?>((ref) {
  final me = ref.watch(authUidProvider).value;
  final pair = ref.watch(pairProvider).value;
  if (me == null || pair == null) return null;
  final partner = pair.partnerOf(me);
  final counted = ref.watch(_countedProvider);
  final items = ref.watch(itemsProvider).value ?? const <Item>[];
  final capsules = ref.watch(capsulesProvider).value ?? const <Capsule>[];
  final goodnights = ref.watch(goodnightsProvider).value ?? const <Goodnight>[];
  final events = ref.watch(eventsProvider).value ?? const <Countdown>[];
  final todos = ref.watch(todosProvider).value ?? const <Todo>[];
  // Chat messages and items are counted on the server (_countedProvider).
  final acts = <Act>[
    for (final c in capsules) (uid: c.authorId, at: c.createdAt, kind: 'love'),
    for (final g in goodnights)
      for (final e in g.entries.entries)
        if (e.value.sentAt != null) (uid: e.key, at: e.value.sentAt!, kind: 'goodnight'),
    for (final t in todos)
      if (t.doneBy != null && t.doneAt != null) (uid: t.doneBy!, at: t.doneAt!, kind: 'todos'),
  ];
  return InsightData(
    me: me,
    partner: partner,
    pair: pair,
    acts: acts,
    items: items,
    capsules: capsules,
    events: events,
    moods: ref.watch(moodLogProvider).value ?? const [],
    missMeters: ref.watch(missMetersProvider).value ?? const [],
    goodnights: goodnights,
    games: ref.watch(gamesProvider).value ?? const [],
    timeline: ref.watch(timelineProvider).value ?? const [],
    counted: counted.value ?? const {},
    counts: counted.hasValue
        ? Counts.ready
        : counted.isLoading
        ? Counts.counting
        : Counts.failed,
    firstItem: ref.watch(firstItemProvider).value,
  );
});

/// Relationship progress & insights (F17): milestones, activity, who does
/// what, mood trends and memorable moments.
///
/// Figma "insights screen": a white pill header, a pink hero with the
/// mascot, milestone cards (pink with a check when reached), lavender chart
/// cards, tinted number tiles and polaroid-style moments.
class InsightsScreen extends ConsumerWidget {
  const InsightsScreen({super.key});

  /// How far back the activity chart goes.
  static const chartWeeks = 8;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(deepItemsProvider);
    final d = ref.watch(_insightsProvider);
    final name = ref.watch(partnerNameProvider);
    if (d == null) {
      return const Scaffold(
        body: Column(
          children: [
            PlainPageHeader(title: 'Our insights', boxed: true),
            Expanded(child: SkeletonPage()),
          ],
        ),
      );
    }
    final now = DateTime.now();
    final since = d.pair.anniversary ?? d.pair.pairedAt;
    final days = daysBetween(since, now);
    final couple = d.pair.mode == PairMode.couple;

    return Scaffold(
      body: Column(
        children: [
          const PlainPageHeader(title: 'Our insights', boxed: true),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(20, 8, 20, MediaQuery.paddingOf(context).bottom + 32),
              children: [
                _Hero(
                  tally: DayTally(
                    days,
                    d.pair.anniversary == null ? 'on Duosy' : (couple ? 'together' : 'of friendship'),
                  ),
                  streak: d.pair.streak.count,
                  best: d.pair.streak.best,
                  taps: d.pair.stats.tapsSent,
                  friends: !couple,
                ),
                _Milestones(d: d, name: name),
                const _SectionTitle('Time together, week by week'),
                if (d.counts == Counts.failed) const _NotCounted() else _WeeklyChart(d: d, name: name, now: now),
                const _SectionTitle('Who does what'),
                switch (d.counts) {
                  Counts.counting => const _CountingRows(),
                  Counts.ready => _Participation(d: d, name: name),
                  Counts.failed => const _NotCounted(),
                },
                const _SectionTitle('Mood, last 2 weeks'),
                _MoodTrend(d: d, name: name, now: now),
                const _SectionTitle('By the numbers'),
                _Numbers(d: d, name: name),
                const _SectionTitle('Memorable moments'),
                _Moments(d: d),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

bool _isDark(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

/// Lavender panel behind the charts (Figma #F3EEFF, radius 30).
Color _panel(BuildContext context) => _isDark(context) ? context.cc.card : const Color(0xFFF3EEFF);

/// Bar track and divider lines inside a panel.
Color _track(BuildContext context) => _isDark(context) ? Colors.white12 : const Color(0xFFE6DEFA);

/// Section title (Fredoka 20) with an optional muted line under it.
class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 26, bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: context.tt.titleLarge?.copyWith(fontSize: 20, height: 1.2)),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(subtitle!, style: context.tt.bodyMedium?.copyWith(fontSize: 13, color: context.cc.muted)),
          ],
        ],
      ),
    );
  }
}

/// Lavender rounded panel that holds a chart.
class _Panel extends StatelessWidget {
  const _Panel({required this.child, this.padding = const EdgeInsets.fromLTRB(16, 18, 16, 16), this.onTap});

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _panel(context),
      borderRadius: BorderRadius.circular(30),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Pink hero: the day count, streak and love-tap pills, and the mascot
/// peeking in from the bottom right.
class _Hero extends StatelessWidget {
  const _Hero({
    required this.tally,
    required this.streak,
    required this.best,
    required this.taps,
    required this.friends,
  });

  final DayTally tally;
  final int streak;
  final int best;
  final int taps;
  final bool friends;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: _isDark(context)
            ? null
            : const [BoxShadow(color: Color(0x80FF5C9E), blurRadius: 30, offset: Offset(0, 16), spreadRadius: -14)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: ColoredBox(
          color: const Color(0xFFFF9CCB),
          child: Stack(
            children: [
              Positioned(
                right: -8,
                bottom: -22,
                child: IgnorePointer(
                  child: Image.asset('assets/together/streak_mascot.png', width: 104, height: 114)
                      .animate(onPlay: loopUnlessStill(context, reverse: true))
                      .moveY(begin: 0, end: -4, duration: 1800.ms, curve: Curves.easeInOut),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 100, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tally.big,
                      style: context.tt.displayMedium?.copyWith(fontSize: 48, height: 1, color: Brand.ink),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      tally.words,
                      style: context.tt.titleSmall?.copyWith(fontSize: 20, height: 1.2, color: Brand.ink),
                    ),
                    const SizedBox(height: 12),
                    _HeroPill(
                      icon: AppIcons.localFireDepartment,
                      iconColor: const Color(0xFFC2185B),
                      label: '$streak day streak · best $best',
                    ),
                    const SizedBox(height: 6),
                    _HeroPill(
                      icon: AppIcons.favoriteFilled,
                      iconColor: const Color(0xFFC2185B),
                      label: '$taps ${friends ? 'heart' : 'love'} tap${taps == 1 ? '' : 's'}',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroPill extends StatelessWidget {
  const _HeroPill({required this.icon, required this.iconColor, required this.label});

  final IconData icon;
  final Color iconColor;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 28,
      padding: const EdgeInsets.fromLTRB(10, 0, 13, 0),
      decoration: const ShapeDecoration(color: Colors.white, shape: StadiumBorder()),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(icon, size: 15, color: iconColor),
          const SizedBox(width: 6),
          Flexible(
            child: FitText(label, style: context.tt.labelMedium?.copyWith(fontSize: 13, color: Brand.ink)),
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    Widget dot(Color c, String label) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: c, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(label, style: context.tt.labelMedium?.copyWith(fontSize: 13, color: context.cs.onSurface)),
      ],
    );
    return Row(
      children: [
        dot(_meColor, 'You'),
        const SizedBox(width: 16),
        Flexible(child: dot(_partnerColor, name)),
      ],
    );
  }
}

class _Milestones extends StatelessWidget {
  const _Milestones({required this.d, required this.name});

  final InsightData d;
  final String name;

  @override
  Widget build(BuildContext context) {
    final first = d.firstItem;
    // Every item ever sent (the live list stops at the newest 200).
    final shared = math.max(d.pair.stats.itemsSent, d.items.length);
    final best = d.pair.streak.best;
    final datesDone = d.events.where((e) => e.isDate && (e.done || e.date.isBefore(DateTime.now()))).toList()
      ..sort((a, b) => a.date.compareTo(b.date));
    final lettersRead = d.capsules.where((c) => c.kind == CapsuleKind.letter && c.openedAt != null).toList()
      ..sort((a, b) => a.openedAt!.compareTo(b.openedAt!));
    final reasonsRevealed = d.capsules
        .where((c) => c.kind == CapsuleKind.reason && c.isUnlocked(DateTime.now()))
        .length;
    final list = <(IconData, String, bool, String)>[
      (AppIcons.phoneIphone, 'Connected on Duosy', true, DateFormat('d MMM yyyy').format(d.pair.pairedAt)),
      (
        AppIcons.photoCamera,
        'First photo',
        first != null,
        first == null ? 'Send one!' : DateFormat('d MMM yyyy').format(first.createdAt),
      ),
      (AppIcons.localFireDepartment, '7-day streak', best >= 7, best >= 7 ? 'Done' : '$best / 7'),
      (AppIcons.eco, '30-day streak', best >= 30, best >= 30 ? 'Done' : '$best / 30'),
      (AppIcons.workspacePremium, '100-day streak', best >= 100, best >= 100 ? 'Done' : '$best / 100'),
      (AppIcons.localFlorist, 'A whole year', best >= 365, best >= 365 ? 'Full bloom!' : '$best / 365'),
      (AppIcons.collections, '100 shared memories', shared >= 100, '${math.min(shared, 100)} / 100'),
      (
        AppIcons.favorite,
        d.pair.mode == PairMode.friends ? 'First hangout planned & done' : 'First date planned & done',
        datesDone.isNotEmpty,
        datesDone.isEmpty ? 'Plan one' : DateFormat('d MMM yyyy').format(datesDone.first.date),
      ),
      (
        AppIcons.mail,
        'First letter opened',
        lettersRead.isNotEmpty,
        lettersRead.isEmpty ? 'Write one' : DateFormat('d MMM yyyy').format(lettersRead.first.openedAt!),
      ),
      (
        AppIcons.volunteerActivism,
        '25 reasons revealed',
        reasonsRevealed >= 25,
        '${math.min(reasonsRevealed, 25)} / 25',
      ),
      (
        AppIcons.wbSunny,
        '50 daily questions',
        d.pair.stats.questionsAnswered >= 50,
        '${math.min(d.pair.stats.questionsAnswered, 50)} / 50',
      ),
    ];
    final done = list.where((m) => m.$3).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle('Milestones', subtitle: '$done of ${list.length} reached'),
        SizedBox(
          // Figma: 124 × 136 cards; bigger when the phone's text is.
          height: 136 + 52 * (_textScale(context) - 1),
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            itemCount: list.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (_, i) {
              final (icon, title, reached, sub) = list[i];
              return _MilestoneCard(
                icon: icon,
                title: title,
                sub: sub,
                reached: reached,
              ).animate(delay: (i * 40).ms).fadeIn().moveX(begin: 12, end: 0);
            },
          ),
        ),
      ],
    );
  }
}

/// How much bigger than designed small text is on this phone (1–2).
double _textScale(BuildContext context) => context.textGrowth.clamp(1, 2);

/// Figma milestone card: 124 × 136, radius 22. Reached: pink with a pink
/// ring and a check badge; not yet: white with a lavender icon tile.
class _MilestoneCard extends StatelessWidget {
  const _MilestoneCard({required this.icon, required this.title, required this.sub, required this.reached});

  final IconData icon;
  final String title;
  final String sub;
  final bool reached;

  @override
  Widget build(BuildContext context) {
    final dark = _isDark(context);
    const pink = Color(0xFFC2185B);
    return Container(
      width: 124 * math.min(_textScale(context), 1.5),
      padding: const EdgeInsets.fromLTRB(14, 14, 10, 12),
      decoration: BoxDecoration(
        color: reached ? SoftTone.pink.fill(context) : context.cc.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: reached ? const Color(0xFFFF8FC4) : Colors.transparent, width: 2),
        boxShadow: reached || dark ? null : softCardShadow,
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: reached ? (dark ? Colors.white12 : Colors.white) : SoftTone.violet.fill(context),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: AppIcon(
                  icon,
                  size: 20,
                  color: reached ? inkOn(context, pink) : (dark ? Colors.white70 : Brand.grey700),
                  twoTone: true,
                ),
              ),
              const Spacer(),
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.tt.titleSmall?.copyWith(fontSize: 13, height: 1.2),
              ),
              const SizedBox(height: 2),
              Text(
                sub,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.tt.labelSmall?.copyWith(color: context.cc.muted),
              ),
            ],
          ),
          if (reached)
            Positioned(
              top: -2,
              right: 0,
              child: Container(
                width: 20,
                height: 20,
                decoration: const BoxDecoration(color: pink, shape: BoxShape.circle),
                child: const AppIcon(AppIcons.check, size: 13, color: Colors.white),
              ),
            ),
        ],
      ),
    );
  }
}

/// The charts' place when the server couldn't be reached.
class _NotCounted extends ConsumerWidget {
  const _NotCounted();

  @override
  Widget build(BuildContext context, WidgetRef ref) => _EmptyPanel(
    icon: AppIcons.cloudOff,
    text: 'This needs the internet. Check your connection, then tap to try again.',
    onTap: () => ref.invalidate(_countedProvider),
  );
}

/// "Who does what" while it's being counted.
class _CountingRows extends StatelessWidget {
  const _CountingRows();

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Counting',
    child: const _Panel(
      child: Shimmer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(children: [SkeletonBox(width: 150, height: 18), Spacer(), SkeletonBox(width: 44, height: 18)]),
            SizedBox(height: 12),
            SkeletonBox(height: 8, radius: 4),
            SizedBox(height: 24),
            Row(children: [SkeletonBox(width: 120, height: 18), Spacer(), SkeletonBox(width: 44, height: 18)]),
            SizedBox(height: 12),
            SkeletonBox(height: 8, radius: 4),
          ],
        ),
      ),
    ),
  );
}

class _WeeklyChart extends StatelessWidget {
  const _WeeklyChart({required this.d, required this.name, required this.now});

  /// The placeholder bars, one per week, until the counts are in.
  static const _boneHeights = <double>[34, 58, 44, 82, 62, 96, 74, 112];

  final InsightData d;
  final String name;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final counting = d.counts == Counts.counting;
    final weeks = d.weekly(now);
    final maxV = weeks.map((w) => math.max(w.$2, w.$3)).fold<int>(1, math.max);
    final total = weeks.fold<int>(0, (s, w) => s + w.$2 + w.$3);
    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (counting)
            Semantics(
              label: 'Counting',
              child: const Shimmer(child: SkeletonBox(width: 190, height: 21, radius: 8)),
            )
          else
            Text(
              '$total thing${total == 1 ? '' : 's'} shared in 8 weeks',
              style: context.tt.titleSmall?.copyWith(fontSize: 16),
            ),
          const SizedBox(height: 2),
          Text(
            'Photos, notes, messages, ${d.pair.mode == PairMode.friends ? 'letters' : 'love notes'}, goodnights and finished to-dos',
            style: context.tt.bodySmall?.copyWith(fontSize: 13, height: 1.35, color: context.cc.muted),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 180,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final (i, (start, mine, theirs)) in weeks.indexed)
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: counting
                              ? [
                                  for (final h in [_boneHeights[i], _boneHeights[weeks.length - 1 - i]])
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 1.5),
                                      child: Shimmer(child: SkeletonBox(width: 10, height: h, radius: 5)),
                                    ),
                                ]
                              : [
                                  _Bar(value: mine / maxV, color: _meColor, delay: i * 60, tooltip: 'You: $mine'),
                                  const SizedBox(width: 3),
                                  _Bar(
                                    value: theirs / maxV,
                                    color: _partnerColor,
                                    delay: i * 60 + 30,
                                    tooltip: '$name: $theirs',
                                  ),
                                ],
                        ),
                        const SizedBox(height: 8),
                        // The month only where it begins, so the days have room.
                        MediaQuery.withClampedTextScaling(
                          maxScaleFactor: 1.3,
                          child: Text(
                            '${start.day}\n${i == 0 || weeks[i - 1].$1.month != start.month ? DateFormat('MMM').format(start) : ''}',
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            style: context.tt.labelSmall?.copyWith(fontSize: 11, height: 1.3, color: context.cc.muted),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _Legend(name: name),
        ],
      ),
    );
  }
}

/// One rounded bar; an empty week shows a small pale pill.
class _Bar extends StatelessWidget {
  const _Bar({required this.value, required this.color, required this.delay, required this.tooltip});

  final double value;
  final Color color;
  final int delay;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    if (value <= 0) {
      return Container(
        width: 10,
        height: 6,
        decoration: BoxDecoration(color: _track(context), borderRadius: BorderRadius.circular(5)),
      );
    }
    return Tooltip(
      message: tooltip,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value),
        duration: Duration(milliseconds: 700 + delay),
        curve: Curves.easeOutCubic,
        builder: (_, v, _) => Container(
          width: 10,
          height: 10 + 122 * v,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(5)),
        ),
      ),
    );
  }
}

/// Lavender panel with an icon tile and a line, for a chart with no data
/// yet.
class _EmptyPanel extends StatelessWidget {
  const _EmptyPanel({required this.icon, required this.text, this.onTap});

  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return _Panel(
      onTap: onTap,
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: _isDark(context) ? Colors.white12 : Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: AppIcon(icon, size: 22, color: _isDark(context) ? Colors.white : Brand.royal),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Text(text, style: context.tt.bodyMedium?.copyWith(height: 1.4, color: context.cs.onSurface)),
          ),
          if (onTap != null) AppIcon(AppIcons.chevronRight, color: context.cc.muted),
        ],
      ),
    );
  }
}

class _Participation extends StatelessWidget {
  const _Participation({required this.d, required this.name});

  final InsightData d;
  final String name;

  @override
  Widget build(BuildContext context) {
    final rows = [
      (AppIcons.photoCamera, 'Photos & notes', d.split('items')),
      (AppIcons.chatBubble, 'Chat messages', d.split('chat')),
      (AppIcons.mail, 'Reasons, letters & surprises', d.split('love')),
      (AppIcons.bedtime, 'Goodnights', d.split('goodnight')),
      (AppIcons.taskAlt, 'To-dos finished', d.split('todos')),
    ].where((r) => r.$3.$1 + r.$3.$2 > 0).toList();
    if (rows.isEmpty) {
      return const _EmptyPanel(icon: AppIcons.groups2, text: 'Start sharing and you’ll see who does what here.');
    }
    final numbers = context.tt.labelLarge?.copyWith(fontSize: 16);
    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, (icon, label, (mine, theirs))) in rows.indexed) ...[
            if (i > 0)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Divider(height: 1, thickness: 1, color: _track(context)),
              ),
            Row(
              children: [
                AppIcon(icon, size: 20, color: context.cs.onSurface),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.tt.titleSmall),
                ),
                const SizedBox(width: 8),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '$mine',
                        style: numbers?.copyWith(color: _meColor),
                      ),
                      TextSpan(
                        text: ' · ',
                        style: numbers?.copyWith(color: context.cs.onSurface),
                      ),
                      TextSpan(
                        text: '$theirs',
                        style: numbers?.copyWith(color: _partnerColor),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: SizedBox(
                height: 8,
                child: Row(
                  children: [
                    if (mine > 0)
                      Expanded(
                        flex: mine,
                        child: const ColoredBox(color: _meColor),
                      ),
                    if (theirs > 0)
                      Expanded(
                        flex: theirs,
                        child: const ColoredBox(color: _partnerColor),
                      ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 18),
          _Legend(name: name),
        ],
      ),
    );
  }
}

class _MoodTrend extends StatelessWidget {
  const _MoodTrend({required this.d, required this.name, required this.now});

  final InsightData d;
  final String name;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final days = [for (var i = 13; i >= 0; i--) DateTime(now.year, now.month, now.day - i)];
    String key(DateTime t) =>
        '${t.year.toString().padLeft(4, '0')}-${t.month.toString().padLeft(2, '0')}-${t.day.toString().padLeft(2, '0')}';
    List<int?> series(String uid) => [
      for (final day in days) d.moods.where((m) => m.uid == uid && m.date == key(day)).firstOrNull?.score,
    ];
    final mine = series(d.me);
    final theirs = series(d.partner);
    if (mine.every((v) => v == null) && theirs.every((v) => v == null)) {
      return _EmptyPanel(
        icon: AppIcons.sentimentSatisfiedAltFilled,
        text: 'Set your mood each day and your trends show up here 😊',
        onTap: () => context.push('/mood'),
      );
    }
    String common(String uid) {
      final counts = <String, int>{};
      for (final m in d.moods.where((m) => m.uid == uid)) {
        counts['${m.emoji} ${m.label}'] = (counts['${m.emoji} ${m.label}'] ?? 0) + 1;
      }
      if (counts.isEmpty) return '–';
      return counts.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
    }

    final line = context.tt.titleSmall?.copyWith(height: 1.45);
    return _Panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 110,
            child: CustomPaint(
              size: Size.infinite,
              painter: _MoodPainter(
                mine: mine,
                theirs: theirs,
                me: _meColor,
                partner: _partnerColor,
                grid: _track(context),
                ring: _panel(context),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                DateFormat('d MMM').format(days.first),
                style: context.tt.labelMedium?.copyWith(fontSize: 12, color: context.cc.muted),
              ),
              Text('Today', style: context.tt.labelMedium?.copyWith(fontSize: 12, color: context.cc.muted)),
            ],
          ),
          const SizedBox(height: 12),
          _Legend(name: name),
          const SizedBox(height: 12),
          Text('Your most common mood: ${common(d.me)}', style: line),
          Text('$name’s most common mood: ${common(d.partner)}', style: line),
        ],
      ),
    );
  }
}

class _MoodPainter extends CustomPainter {
  _MoodPainter({
    required this.mine,
    required this.theirs,
    required this.me,
    required this.partner,
    required this.grid,
    required this.ring,
  });

  final List<int?> mine;
  final List<int?> theirs;
  final Color me;
  final Color partner;
  final Color grid;

  /// Panel colour, drawn as a ring around each dot.
  final Color ring;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = grid
      ..strokeWidth = 1;
    for (var i = 1; i <= 5; i += 2) {
      final y = size.height - (i - 1) / 4 * (size.height - 12) - 6;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
    void line(List<int?> values, Color color) {
      final paint = Paint()
        ..color = color
        ..strokeWidth = 3.5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      final dot = Paint()..color = color;
      final halo = Paint()..color = ring;
      final path = Path();
      final dots = <Offset>[];
      var started = false;
      for (var i = 0; i < values.length; i++) {
        final v = values[i];
        if (v == null) continue;
        final x = values.length == 1 ? size.width / 2 : 6 + i / (values.length - 1) * (size.width - 12);
        final y = size.height - (v - 1) / 4 * (size.height - 12) - 6;
        if (started) {
          path.lineTo(x, y);
        } else {
          path.moveTo(x, y);
          started = true;
        }
        dots.add(Offset(x, y));
      }
      canvas.drawPath(path, paint);
      for (final o in dots) {
        canvas
          ..drawCircle(o, 6, halo)
          ..drawCircle(o, 4.5, dot);
      }
    }

    line(theirs, partner);
    line(mine, me);
  }

  @override
  bool shouldRepaint(_MoodPainter old) =>
      old.mine != mine || old.theirs != theirs || old.me != me || old.ring != ring || old.grid != grid;
}

class _Numbers extends StatelessWidget {
  const _Numbers({required this.d, required this.name});

  final InsightData d;
  final String name;

  @override
  Widget build(BuildContext context) {
    final s = d.pair.stats;
    final doneGames = d.games.where((g) => g.status == GameStatus.done).toList();
    final avgGame = doneGames.isEmpty
        ? null
        : doneGames.map((g) => g.score / math.max(1, g.questions.length)).reduce((a, b) => a + b) / doneGames.length;
    final revealed = d.missMeters.where((m) => m.revealed).toList();
    double? avgMiss(String uid) {
      final v = revealed.map((m) => m.values[uid]).whereType<int>().toList();
      return v.isEmpty ? null : v.reduce((a, b) => a + b) / v.length;
    }

    final dates = d.events.where((e) => e.isDate && e.isPast(DateTime.now())).toList();
    final dateWord = d.pair.mode == PairMode.friends ? 'hangouts' : 'dates';
    final ratings = [for (final e in dates) ...e.ratings.values];
    final bothGoodnight = math.max(s.goodnightsBoth, d.goodnights.where((g) => g.complete(d.pair.memberIds)).length);
    final missMe = avgMiss(d.me);
    final missThem = avgMiss(d.partner);
    final tiles = [
      (AppIcons.photoCamera, SoftTone.pink, '${s.itemsSent}', 'photos, notes & doodles'),
      (AppIcons.favorite, SoftTone.pink, '${s.tapsSent}', d.pair.mode == PairMode.friends ? 'heart taps' : 'love taps'),
      (AppIcons.wbSunny, SoftTone.yellow, '${s.questionsAnswered}', 'questions answered together'),
      (
        AppIcons.trackChanges,
        SoftTone.violet,
        avgGame == null ? '–' : '${(avgGame * 100).round()}%',
        'average quiz score',
      ),
      (
        AppIcons.sentimentSatisfiedAlt,
        SoftTone.blue,
        missMe == null ? '–' : '${missMe.round()}% · ${missThem?.round() ?? '–'}%',
        'miss-o-meter (you · $name)',
      ),
      (
        AppIcons.calendarToday,
        SoftTone.mint,
        '${dates.length}',
        ratings.isEmpty
            ? dateWord
            : '$dateWord · ${(ratings.reduce((a, b) => a + b) / ratings.length).toStringAsFixed(1)} ❤️ avg',
      ),
      (AppIcons.bedtime, SoftTone.blue, '$bothGoodnight', 'nights you both said goodnight'),
      (AppIcons.mail, SoftTone.pink, '${d.capsules.length}', 'reasons, letters & surprises'),
    ];
    Widget tile((IconData, SoftTone, String, String) t) {
      final (icon, tone, value, label) = t;
      return Container(
        constraints: const BoxConstraints(minHeight: 148),
        padding: const EdgeInsets.fromLTRB(16, 16, 14, 14),
        decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _isDark(context) ? Colors.white12 : Colors.white,
                borderRadius: BorderRadius.circular(13),
              ),
              child: AppIcon(icon, size: 20, color: _isDark(context) ? Colors.white : tone.icon),
            ),
            const SizedBox(height: 16),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(value, style: context.tt.headlineSmall?.copyWith(fontSize: 26, height: 1.1)),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.tt.labelMedium?.copyWith(fontSize: 13, height: 1.3, color: context.cc.muted),
            ),
          ],
        ),
      );
    }

    // Two per row (Figma: 169 × 148, 12 apart); a row grows with its text.
    return Column(
      children: [
        for (var i = 0; i < tiles.length; i += 2) ...[
          if (i > 0) const SizedBox(height: 12),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: tile(tiles[i])),
                const SizedBox(width: 12),
                Expanded(child: i + 1 < tiles.length ? tile(tiles[i + 1]) : const SizedBox()),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _Moments extends StatelessWidget {
  const _Moments({required this.d});

  final InsightData d;

  @override
  Widget build(BuildContext context) {
    final loved = d.items.where((i) => i.saveToMemories && i.reactions.isNotEmpty && i.thumbPath != null).toList()
      ..sort((a, b) => b.reactions.length.compareTo(a.reactions.length));
    final latest = [...d.timeline]..sort((a, b) => b.date.compareTo(a.date));
    if (loved.isEmpty && latest.isEmpty) {
      return const _EmptyPanel(
        icon: AppIcons.autoAwesome,
        text: 'React to photos and add moments to your timeline to see them here.',
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (loved.isNotEmpty)
          SizedBox(
            height: 176,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              padding: const EdgeInsets.symmetric(vertical: 6),
              itemCount: math.min(loved.length, 8),
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemBuilder: (_, n) {
                final i = loved[n];
                return _Polaroid(
                  path: i.thumbPath,
                  reactions: i.reactions.values.toSet().join(),
                  // Alternate a slight tilt, like photos on a board.
                  turn: n.isEven ? 0.007 : -0.007,
                  onTap: () => context.push('/item/${i.id}'),
                );
              },
            ),
          ),
        for (final t in latest.take(3))
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Material(
              color: context.cc.card,
              borderRadius: BorderRadius.circular(22),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => context.push('/timeline'),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: SoftTone.pink.fill(context),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(t.emoji, style: const TextStyle(fontSize: 22)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          t.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.tt.titleSmall,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        DateFormat('d MMM yyyy').format(t.date),
                        style: context.tt.labelSmall?.copyWith(color: context.cc.muted),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Figma moment card: a white frame (142 × 156, radius 20) with the photo
/// inside, a slight tilt, a violet glow and the reactions in a white pill.
class _Polaroid extends StatelessWidget {
  const _Polaroid({required this.path, required this.reactions, required this.turn, required this.onTap});

  final String? path;
  final String reactions;
  final double turn;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: AlwaysStoppedAnimation(turn),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 142,
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 22),
          decoration: BoxDecoration(
            color: _isDark(context) ? context.cc.card : Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: _isDark(context)
                ? null
                : const [BoxShadow(color: Color(0x476A3DF0), blurRadius: 30, offset: Offset(0, 14), spreadRadius: -12)],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox.square(dimension: 126, child: StoredImage(path)),
              ),
              Positioned(
                right: -4,
                bottom: -8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(99),
                    boxShadow: const [BoxShadow(color: Color(0x1F000000), blurRadius: 6, offset: Offset(0, 2))],
                  ),
                  child: Text(reactions, style: const TextStyle(fontSize: 14)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
