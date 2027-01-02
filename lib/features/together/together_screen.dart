import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/ads.dart';
import 'package:closer_app/core/services/always_with_me.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/plant_art.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Row colours from the Figma "together screen": tinted background with a
/// matching outline icon on a white tile.
enum _Tone {
  violet(Color(0xFFEFE9FF), Color(0xFF6A3DF0)),
  blue(Color(0xFFE3E6FF), Color(0xFF2F3BD6)),
  pink(Color(0xFFFFE3F0), Color(0xFFC2185B)),
  mint(Color(0xFFDDFBF4), Color(0xFF0F8F80)),
  yellow(Color(0xFFFFF1CC), Color(0xFF8A5A00));

  _Tone(this.background, this.icon);

  final Color background;
  final Color icon;
}

const _badgeColor = Color(0xFFD6246E);

/// Together tab, split into Play (daily games), Love (sealed letters,
/// reasons, surprises, timeline, shrine) and Plan (dates and the plant).
class TogetherScreen extends ConsumerStatefulWidget {
  const TogetherScreen({super.key});

  @override
  ConsumerState<TogetherScreen> createState() => _TogetherScreenState();
}

enum _Section { play, love, plan }

class _TogetherScreenState extends ConsumerState<TogetherScreen> {
  static const _prefKey = 'together_section';

  late _Section _section = _Section.values.firstWhere((s) => s.name == _readPref(), orElse: () => _Section.play);

  String? _readPref() {
    try {
      return ref.read(prefsProvider).getString(_prefKey);
    } on Object {
      return null;
    }
  }

  void _select(_Section s) {
    setState(() => _section = s);
    try {
      ref.read(prefsProvider).setString(_prefKey, s.name).ignore();
    } on Object {
      // Remembering the tab is only a convenience.
    }
  }

  @override
  Widget build(BuildContext context) {
    final pair = ref.watch(pairProvider).value;
    final me = ref.watch(authUidProvider).value;
    final fresh = ref.watch(newCapsulesProvider).length;
    final top = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ClockFade(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 120),
          children: [
            // Violet header with the title and mascots; the streak card
            // overlaps its rounded bottom edge.
            Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(left: 0, right: 0, top: 0, height: top + 160, child: const HeroBackdrop()),
                PositionedDirectional(
                  end: -8,
                  top: top - 10,
                  child: Image.asset('assets/together/header_mascots.png', width: 112, height: 124)
                      .animate(onPlay: loopUnlessStill(context, reverse: true))
                      .moveY(begin: 0, end: -5, duration: 1800.ms, curve: Curves.easeInOut),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(20, top + 22, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Clear of the mascots.
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: 88),
                        child: FitText(
                          context.l10n.togTitle,
                          style: context.tt.headlineLarge?.copyWith(color: Colors.white, fontSize: 40, height: 1.1),
                        ),
                      ),
                      SizedBox(height: pair != null ? 22 : 70),
                      if (pair != null) _StreakCard(streak: pair.streak, timezone: pair.timezone),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (pair != null) const _ForToday(),
                  _SectionSwitch(selected: _section, loveBadge: fresh, onSelect: _select),
                  const SizedBox(height: 16),
                  ...switch (_section) {
                    _Section.play => _play(context, me),
                    _Section.love => _love(context, me),
                    _Section.plan => _plan(context, pair),
                  },
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _gap(List<Widget> tiles) => [
    for (final (i, t) in tiles.indexed) ...[if (i > 0) const SizedBox(height: 14), t],
  ];

  List<Widget> _play(BuildContext context, String? me) {
    final q = ref.watch(todayQuestionProvider).value;
    final games = ref.watch(gamesProvider).value ?? const <Game>[];
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final myTurn = games
        .where(
          (g) =>
              (g.status == GameStatus.subjectTurn && g.subjectUid == me) ||
              (g.status == GameStatus.guesserTurn && g.guesserUid == me),
        )
        .length;
    return [
      ..._gap([
        _Tile(
          icon: AppIcons.wbSunny,
          tone: _Tone.yellow,
          title: context.l10n.togQuestion,
          subtitle: q == null
              ? context.l10n.togNewEvery
              : q.revealed
              ? context.l10n.togRevealedAnswers
              : q.myAnswer != null
              ? context.l10n.commonWaitingFor(name)
              : context.l10n.content(q.text),
          onTap: () => context.push('/question'),
        ),
        _MissMeterTile(name: name, me: me),
        _Tile(
          icon: AppIcons.psychologyAlt,
          tone: _Tone.violet,
          title: context.l10n.togKnowMe,
          subtitle: myTurn > 0 ? context.l10n.togGamesWaiting(myTurn) : context.l10n.togAnswerSelf(name),
          badge: myTurn > 0 ? context.l10n.digits(myTurn) : null,
          onTap: () => context.push('/games'),
        ),
        _Tile(
          icon: AppIcons.visibilityOff,
          tone: _Tone.blue,
          title: context.l10n.togAdmirer,
          subtitle: context.l10n.togAdmirerBody(name),
          onTap: () => context.push('/send?tab=note&secret=1'),
        ),
      ]),
      const SizedBox(height: Space.m),
      const AdBanner(),
      Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 10),
        child: Row(
          children: [
            Expanded(child: Text(context.l10n.togPast, style: context.tt.titleLarge?.copyWith(fontSize: 22))),
            TextButton(onPressed: () => context.push('/question/history'), child: Text(context.l10n.commonSeeAll)),
          ],
        ),
      ),
      const _PastPreview(),
    ];
  }

  List<Widget> _love(BuildContext context, String? me) {
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final now = ref.watch(clockProvider).value ?? DateTime.now();
    final capsules = ref.watch(capsulesProvider).value ?? const <Capsule>[];
    final timeline = ref.watch(timelineProvider).value ?? const <TimelineEntry>[];
    final shrines = ref.watch(shrinesProvider).value ?? const <String, Shrine>{};
    final partner = ref.watch(partnerUidProvider);
    final mode = ref.watch(pairModeProvider);

    int fresh(CapsuleKind k) => capsules.where((c) => c.kind == k && c.isNewFor(me, now)).length;
    final reasonsForMe = capsules
        .where((c) => c.kind == CapsuleKind.reason && c.forUid == me && c.isUnlocked(now))
        .length;
    final sealedLetters = capsules
        .where((c) => c.kind == CapsuleKind.letter && c.forUid == me && !c.isUnlocked(now))
        .length;
    final newReasons = fresh(CapsuleKind.reason);
    final newLetters = fresh(CapsuleKind.letter);
    final newSurprises = fresh(CapsuleKind.surprise);
    final partnerShrine = partner == null ? null : shrines[partner];

    final unread = ref.watch(unreadChatProvider);
    final tonight = ref.watch(tonightProvider);
    final saidGoodnight = tonight?.doneBy(me) ?? false;
    final partnerSaid = tonight?.doneBy(partner) ?? false;
    return _gap([
      _Tile(
        icon: AppIcons.chatBubble,
        tone: _Tone.violet,
        title: context.l10n.togChat,
        subtitle: unread > 0 ? context.l10n.togUnread(unread, name) : context.l10n.togChatBody,
        badge: unread > 0 ? context.l10n.digits(unread) : null,
        onTap: () => context.push('/chat'),
      ),
      _Tile(
        icon: AppIcons.bedtime,
        tone: _Tone.blue,
        title: context.l10n.togNightRitual,
        subtitle: saidGoodnight && partnerSaid
            ? context.l10n.togBothSaid
            : partnerSaid
            ? context.l10n.togSaidTurn(name)
            : saidGoodnight
            ? context.l10n.commonWaitingFor(name)
            : context.l10n.togNightBody(mode == PairMode.friends ? 'hug' : 'kiss'),
        badge: partnerSaid && !saidGoodnight ? '1' : null,
        onTap: () => context.push('/goodnight'),
      ),
      _Tile(
        icon: AppIcons.favorite,
        tone: _Tone.pink,
        title: mode == PairMode.couple ? context.l10n.reasonsLove : context.l10n.reasonsSpecial,
        subtitle: newReasons > 0
            ? context.l10n.togNewReason(name)
            : context.l10n.togReasonsOf(context.l10n.digits(reasonsForMe), name),
        badge: newReasons > 0 ? context.l10n.digits(newReasons) : null,
        onTap: () => context.push('/reasons'),
      ),
      _Tile(
        icon: AppIcons.mail,
        tone: _Tone.mint,
        title: context.l10n.togLetters,
        subtitle: newLetters > 0
            ? context.l10n.togLetterOpened
            : sealedLetters > 0
            ? context.l10n.togSealed(sealedLetters)
            : context.l10n.togWriteLater(name),
        badge: newLetters > 0 ? context.l10n.digits(newLetters) : null,
        onTap: () => context.push('/letters'),
      ),
      _Tile(
        icon: AppIcons.cardGiftcard,
        tone: _Tone.yellow,
        title: context.l10n.surTitle,
        subtitle: newSurprises > 0 ? context.l10n.togToUnwrap : context.l10n.togSurBody,
        badge: newSurprises > 0 ? context.l10n.digits(newSurprises) : null,
        onTap: () => context.push('/surprises'),
      ),
      _Tile(
        icon: AppIcons.history,
        tone: _Tone.mint,
        title: mode == PairMode.couple ? context.l10n.timeLove : context.l10n.timeFriends,
        subtitle: timeline.isEmpty
            ? context.l10n.togTimelineEmpty(mode == PairMode.friends ? 'friends' : 'couple')
            : context.l10n.togMoments(timeline.length),
        onTap: () => context.push('/timeline'),
      ),
      _Tile(
        icon: AppIcons.localFireDepartment,
        tone: _Tone.yellow,
        title: mode == PairMode.friends ? context.l10n.shrineFriends : context.l10n.shrineLove,
        subtitle: partnerShrine != null && !partnerShrine.isEmpty
            ? context.l10n.togShrineBuilt(name)
            : context.l10n.togShrineBody(name),
        onTap: () => context.push('/shrine'),
      ),
      _Tile(
        icon: AppIcons.locationOn,
        tone: _Tone.pink,
        title: context.l10n.alwaysTitle,
        subtitle: AlwaysWithMe.sinceLabel(
          ref.watch(pairProvider).value?.lastMetAt,
          now,
          mode: ref.watch(pairModeProvider),
          l10n: context.l10n,
        ),
        onTap: () => context.push('/always'),
      ),
    ]);
  }

  List<Widget> _plan(BuildContext context, Pair? pair) {
    final me = ref.watch(authUidProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final now = DateTime.now();
    final events = ref.watch(eventsProvider).value ?? const <Countdown>[];
    final next =
        (events.where((e) => !e.isPast(now)).toList()..sort((a, b) => a.nextMoment(now).compareTo(b.nextMoment(now))))
            .firstOrNull;
    final todos = ref.watch(todosProvider).value ?? const <Todo>[];
    final openTodos = todos.where((t) => !t.isDone).length;
    final forMe = todos.where((t) => !t.isDone && t.assignee == me).length;
    final wishes = ref.watch(wishesProvider).value ?? const <Wish>[];
    final openWishes = wishes.where((w) => w.doneAt == null).length;
    final goal = pair?.dateGoal;
    final nextDate =
        (events.where((e) => e.isDate && !e.isPast(now)).toList()..sort((a, b) => a.date.compareTo(b.date)))
            .firstOrNull;
    final datesDone = goal == null
        ? 0
        : events.where((e) => e.isDate && !e.date.isBefore(goal.periodStart(now)) && e.date.isBefore(now)).length;
    final days = next?.daysLeft(now);
    final mode = ref.watch(pairModeProvider);
    final friends = mode == PairMode.friends;
    return _gap([
      _Tile(
        icon: AppIcons.calendarMonth,
        tone: _Tone.violet,
        title: context.l10n.togCalendar,
        subtitle: next == null
            ? context.l10n.togCalendarBody(friends ? 'friends' : 'couple')
            : '${next.emoji} ${next.title} · ${days == 0
                  ? context.l10n.lowToday
                  : days == 1
                  ? context.l10n.lowTomorrow
                  : context.l10n.inDays(days!)}',
        onTap: () => context.push('/calendar'),
      ),
      _Tile(
        icon: AppIcons.restaurant,
        tone: _Tone.pink,
        title: friends ? context.l10n.dateHangouts : context.l10n.dateNight,
        subtitle: goal != null
            ? context.l10n.togGoalSoFar(
                goal.perMonth ? 'month' : 'week',
                goal.labelIn(context.l10n, mode),
                context.l10n.digits(datesDone),
              )
            : nextDate != null
            ? context.l10n.gameNext(nextDate.title)
            : context.l10n.togPlanWith(friends ? 'friends' : 'couple', name),
        onTap: () => context.push('/dates'),
      ),
      _Tile(
        icon: AppIcons.checklist,
        tone: _Tone.mint,
        title: context.l10n.todoTitle,
        subtitle: openTodos == 0
            ? context.l10n.togTodosBody
            : forMe > 0
            ? context.l10n.togOpenMine(context.l10n.digits(openTodos), context.l10n.digits(forMe))
            : context.l10n.togOpen(context.l10n.digits(openTodos)),
        badge: forMe > 0 ? context.l10n.digits(forMe) : null,
        onTap: () => context.push('/todos'),
      ),
      _Tile(
        icon: AppIcons.insights,
        tone: _Tone.blue,
        title: context.l10n.insightsTitle,
        subtitle: context.l10n.togInsightsBody,
        onTap: () => context.push('/insights'),
      ),
      _Tile(
        icon: AppIcons.autoAwesome,
        tone: _Tone.yellow,
        title: context.l10n.wishTitle,
        subtitle: openWishes == 0
            ? context.l10n.togWishBody(friends ? 'friends' : 'couple')
            : context.l10n.togWishes(openWishes),
        onTap: () => context.push('/wishlist'),
      ),
      _Tile(
        leading: PlantArt(stage: pair?.plant.stage ?? 0, health: pair?.plant.health ?? PlantHealth.healthy, size: 40),
        tone: _Tone.mint,
        title: context.l10n.plantTitle,
        subtitle: context.l10n.togStreak(
          context.l10n.digits(pair?.streak.count ?? 0),
          context.l10n.digits(pair?.streak.best ?? 0),
        ),
        onTap: () => context.push('/plant'),
      ),
    ]);
  }
}

/// The few things worth doing now, most pressing first, so nobody has to look
/// through three sections for them. Gone when there's nothing left.
class _ForToday extends ConsumerWidget {
  const _ForToday();

  static const _most = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(authUidProvider).value;
    final partner = ref.watch(partnerUidProvider);
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final now = ref.watch(clockProvider).value ?? DateTime.now();
    final unread = ref.watch(unreadChatProvider);
    final fresh = ref.watch(newCapsulesProvider).map((c) => c.kind).toSet();
    final myTurn = (ref.watch(gamesProvider).value ?? const <Game>[])
        .where(
          (g) =>
              (g.status == GameStatus.subjectTurn && g.subjectUid == me) ||
              (g.status == GameStatus.guesserTurn && g.guesserUid == me),
        )
        .length;
    final event = (ref.watch(eventsProvider).value ?? const <Countdown>[])
        .where((e) => !e.isPast(now) && e.daysLeft(now) == 0)
        .firstOrNull;
    final q = ref.watch(todayQuestionProvider).value;
    final tonight = ref.watch(tonightProvider);
    final miss = ref.watch(todayMissMeterProvider);
    final todos = (ref.watch(todosProvider).value ?? const <Todo>[]).where((t) => !t.isDone && t.assignee == me).length;

    final all = <(IconData, SoftTone, String, String, String)>[
      if (unread > 0)
        (
          AppIcons.chatBubble,
          SoftTone.violet,
          context.l10n.togNewMessages(unread),
          context.l10n.commonFrom(name),
          '/chat',
        ),
      if (fresh.contains(CapsuleKind.letter))
        (AppIcons.mail, SoftTone.mint, context.l10n.togReadLetter, context.l10n.togLetterFrom(name), '/letters'),
      if (fresh.contains(CapsuleKind.surprise))
        (AppIcons.cardGiftcard, SoftTone.yellow, context.l10n.togUnwrap, context.l10n.commonFrom(name), '/surprises'),
      if (event != null)
        (AppIcons.calendarMonth, SoftTone.pink, '${event.emoji} ${event.title}', context.l10n.togIsToday, '/calendar'),
      if (myTurn > 0)
        (
          AppIcons.psychologyAlt,
          SoftTone.violet,
          context.l10n.togYourTurn,
          context.l10n.togGamesWith(myTurn, name),
          '/games',
        ),
      if (q != null && !q.revealed && q.myAnswer == null)
        (AppIcons.wbSunny, SoftTone.yellow, context.l10n.togAnswerToday, context.l10n.content(q.text), '/question'),
      if (tonight != null && tonight.doneBy(partner) && !tonight.doneBy(me))
        (AppIcons.bedtime, SoftTone.blue, context.l10n.togNightBack, context.l10n.togAlready(name), '/goodnight'),
      if (fresh.contains(CapsuleKind.reason))
        (AppIcons.favorite, SoftTone.pink, context.l10n.togOpenReason, context.l10n.togNewOne(name), '/reasons'),
      if (todos > 0)
        (AppIcons.checklist, SoftTone.mint, context.l10n.togTodosFor(todos), context.l10n.togSharedList, '/todos'),
      if (miss == null || (!miss.revealed && miss.myValue == null))
        (AppIcons.speed, SoftTone.pink, context.l10n.togSayMiss(name), context.l10n.togSecond, '/miss-meter'),
    ];
    if (all.isEmpty) return const SizedBox.shrink();
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(28),
        boxShadow: dark ? null : softCardShadow,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 4),
              child: Text(context.l10n.togForToday, style: context.tt.titleMedium),
            ),
            for (final (icon, tone, title, subtitle, route) in all.take(_most))
              InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => context.push(route),
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 18, 8),
                  child: Row(
                    children: [
                      IconTile(icon: icon, tone: tone, size: 40, filled: true),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(title, style: context.tt.titleSmall),
                            Text(subtitle, style: context.tt.bodySmall?.copyWith(color: context.cc.muted)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      AppIcon(AppIcons.chevronRight, size: 20, color: context.cc.muted),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

/// Play / Love / Plan switch: white pill track, selected segment is a solid
/// violet pill (Figma).
class _SectionSwitch extends StatelessWidget {
  const _SectionSwitch({required this.selected, required this.loveBadge, required this.onSelect});

  final _Section selected;
  final int loveBadge;
  final ValueChanged<_Section> onSelect;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    Widget segment(_Section s, IconData icon, IconData selectedIcon, String label, {int badge = 0}) {
      final on = s == selected;
      final fg = on ? Colors.white : context.cs.onSurface;
      return Expanded(
        flex: badge > 0 ? 5 : 4,
        child: Semantics(
          button: true,
          selected: on,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onSelect(s),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: on ? Brand.purple : Brand.purple.withValues(alpha: 0),
                borderRadius: BorderRadius.circular(22),
              ),
              // Big text shrinks to fit: it ran over the next tab, which hid
              // the badge.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppIcon(on ? selectedIcon : icon, size: 20, color: fg),
                    const SizedBox(width: 8),
                    Text(label, style: context.tt.labelLarge?.copyWith(color: fg)),
                    if (badge > 0) ...[const SizedBox(width: 8), _CountBadge(context.l10n.digits(badge), size: 20)],
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      height: 54,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(27),
        boxShadow: dark ? null : softCardShadow,
      ),
      child: Row(
        children: [
          segment(_Section.play, AppIcons.casino, AppIcons.casinoFilled, context.l10n.togPlay),
          segment(_Section.love, AppIcons.favorite, AppIcons.favoriteFilled, context.l10n.togLove, badge: loveBadge),
          segment(_Section.plan, AppIcons.calendarToday, AppIcons.calendarTodayFilled, context.l10n.togPlan),
        ],
      ),
    );
  }
}

/// Round pink count badge.
class _CountBadge extends StatelessWidget {
  const _CountBadge(this.label, {this.size = 24});

  final String label;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      constraints: BoxConstraints(minWidth: size),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(color: _badgeColor, borderRadius: BorderRadius.circular(size / 2)),
      child: Text(
        label,
        style: context.tt.labelSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class _MissMeterTile extends ConsumerWidget {
  const _MissMeterTile({required this.name, required this.me});

  final String name;
  final String? me;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final m = ref.watch(todayMissMeterProvider);
    final partnerAnswered = m?.answeredBy.any((u) => u != me) ?? false;
    final subtitle = m == null
        ? context.l10n.togBothPick
        : m.revealed
        ? context.l10n.togWhoMore
        : m.myValue != null
        ? context.l10n.togWaitDots(name)
        : partnerAnswered
        ? context.l10n.togAnswered(name)
        : context.l10n.togBothPick;
    return _Tile(
      icon: AppIcons.speed,
      tone: _Tone.pink,
      title: context.l10n.togHowMiss,
      subtitle: subtitle,
      badge: partnerAnswered && m?.myValue == null && !(m?.revealed ?? false) ? '1' : null,
      onTap: () => context.push('/miss-meter'),
    );
  }
}

/// Tinted list row (Figma): white icon tile, title + subtitle, pink count
/// badge or a chevron.
class _Tile extends StatelessWidget {
  const _Tile({
    required this.tone,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.icon,
    this.leading,
    this.badge,
  });

  final IconData? icon;
  final Widget? leading;
  final _Tone tone;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final radius = BorderRadius.circular(24);
    return Material(
      color: dark ? Color.alphaBlend(tone.icon.withValues(alpha: 0.16), context.cs.surface) : tone.background,
      borderRadius: radius,
      child: InkWell(
        borderRadius: radius,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 13, 14, 13),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: dark ? context.cc.card : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child:
                    leading ??
                    AppIcon(
                      icon,
                      color: dark ? Color.lerp(tone.icon, Colors.white, 0.45)! : tone.icon,
                      size: 22,
                      twoTone: true,
                    ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.tt.titleSmall?.copyWith(fontSize: 15.5)),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.tt.bodyMedium?.copyWith(color: context.cc.muted, fontSize: 13.5),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (badge != null) _CountBadge(badge!) else AppIcon(AppIcons.chevronRight, color: context.cs.onSurface),
            ],
          ),
        ),
      ),
    );
  }
}

class _PastPreview extends ConsumerWidget {
  const _PastPreview();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final past = ref.watch(pastQuestionsProvider).value ?? const <DailyQuestion>[];
    if (past.isEmpty) {
      return Text(context.l10n.togCollect, style: context.tt.bodyMedium?.copyWith(color: context.cc.muted));
    }
    final dark = Theme.of(context).brightness == Brightness.dark;
    final radius = BorderRadius.circular(20);
    return Column(
      children: [
        for (final q in past.take(3))
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: DecoratedBox(
              decoration: BoxDecoration(borderRadius: radius, boxShadow: dark ? null : softCardShadow),
              child: Material(
                color: context.cc.card,
                borderRadius: radius,
                child: InkWell(
                  borderRadius: radius,
                  onTap: () => context.push('/question/history'),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            context.l10n.content(q.text),
                            style: context.tt.titleSmall,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(q.date.substring(5), style: context.tt.bodySmall?.copyWith(color: context.cc.muted)),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// White streak card on the header edge: mascot, title and this week's days.
class _StreakCard extends StatelessWidget {
  const _StreakCard({required this.streak, required this.timezone});

  final Streak streak;

  /// The pair's: streak days are counted there.
  final String timezone;

  @override
  Widget build(BuildContext context) {
    final now = wallClockIn(timezone);
    final today = DateTime(now.year, now.month, now.day);
    final counted = streak.countedDays();
    bool done(DateTime d) => counted.contains(dayKey(d));
    final frozen = streak.frozenDays();

    // In calendar days, not 24-hour steps.
    final sunday = startOfWeek(today);
    final week = [for (var i = 0; i < 7; i++) DateTime(sunday.year, sunday.month, sunday.day + i)];
    final labels = [for (var i = 0; i < 7; i++) context.l10n.weekday(i)];
    final frozenLabels = [
      for (var i = 0; i < 7; i++)
        if (frozen.contains(dayKey(week[i]))) labels[i],
    ];
    final hot = streak.count > 0;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(32),
        boxShadow: dark ? null : softCardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LayoutBuilder(
            builder: (context, box) {
              final stacked = box.maxWidth < 300 && MediaQuery.textScalerOf(context).scale(14) > 18;
              final summary = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hot ? context.l10n.togDayStreak(streak.count) : context.l10n.togStartStreak,
                    style: context.tt.headlineSmall?.copyWith(fontSize: 24),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    hot
                        ? context.l10n.togBestFreezes(streak.freezesLeft, context.l10n.digits(streak.best))
                        : context.l10n.togBothSend,
                    style: context.tt.bodyLarge?.copyWith(color: context.cc.muted, height: 1.35),
                  ),
                ],
              );
              return Flex(
                direction: stacked ? Axis.vertical : Axis.horizontal,
                crossAxisAlignment: stacked ? CrossAxisAlignment.start : CrossAxisAlignment.center,
                children: [
                  Image.asset('assets/together/streak_mascot.png', width: 78, height: 86)
                      .animate(onPlay: loopUnlessStill(context, reverse: true))
                      .moveY(begin: 0, end: -4, duration: 1600.ms, curve: Curves.easeInOut),
                  SizedBox(width: stacked ? 0 : 14, height: stacked ? 8 : 0),
                  if (stacked) summary else Expanded(child: summary),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.fromLTRB(6, 12, 6, 12),
            decoration: BoxDecoration(
              color: dark ? Brand.purple.withValues(alpha: 0.14) : Brand.grey100,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                for (var i = 0; i < 7; i++)
                  Expanded(
                    child: Column(
                      children: [
                        // The same height for all, so the dots stay in line.
                        SizedBox(
                          height: 17 * context.textGrowth,
                          child: FitText(
                            labels[i],
                            style: context.tt.labelSmall?.copyWith(color: context.cc.muted),
                            alignment: Alignment.center,
                          ),
                        ),
                        const SizedBox(height: 6),
                        _DayDot(
                          day: week[i].day,
                          done: done(week[i]),
                          frozen: frozen.contains(dayKey(week[i])),
                          today: week[i] == today,
                          future: week[i].isAfter(today),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          if (frozenLabels.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              context.l10n.togFreezeCovered(frozenLabels.reduce((a, b) => context.l10n.commonAnd(a, b))),
              textAlign: TextAlign.center,
              style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
            ),
          ],
        ],
      ),
    );
  }
}

class _DayDot extends StatelessWidget {
  const _DayDot({
    required this.day,
    required this.done,
    required this.frozen,
    required this.today,
    required this.future,
  });

  final int day;
  final bool done;

  /// Missed, but a freeze kept the streak.
  final bool frozen;
  final bool today;
  final bool future;

  @override
  Widget build(BuildContext context) {
    final filled = done || today;
    if (frozen && !filled) {
      return Semantics(
        label: context.l10n.togCoveredBy(context.l10n.digits(day)),
        excludeSemantics: true,
        child: Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(shape: BoxShape.circle, color: SoftTone.blue.fill(context)),
          child: const Text('❄️', textScaler: TextScaler.noScaling, style: TextStyle(fontSize: 15)),
        ),
      );
    }
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: filled ? Brand.purple : Colors.transparent,
        boxShadow: today ? [BoxShadow(color: Brand.purple.withValues(alpha: 0.35), blurRadius: 10)] : null,
      ),
      child: done && !today
          ? const AppIcon(AppIcons.check, size: 17, color: Colors.white)
          : Text(
              context.l10n.digits(day),
              style: context.tt.labelLarge?.copyWith(
                color: filled
                    ? Colors.white
                    : future
                    ? context.cc.muted
                    : context.cs.onSurface,
              ),
            ),
    );
  }
}
