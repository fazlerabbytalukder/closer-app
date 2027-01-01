import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/plan/calendar_screens.dart';
import 'package:closer_app/features/plan/event_popup_notice.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Dates that count toward the goal: date events whose day is in
/// [from, to) and that have happened (or been rated).
int datesBetween(List<Countdown> events, DateTime from, DateTime to, DateTime now) => events.where((e) {
  if (!e.isDate) return false;
  final d = e.date;
  return !d.isBefore(from) && d.isBefore(to) && (e.done || e.date.isBefore(now));
}).length;

/// How many goal periods in a row (before the current one) hit the goal.
int goalStreak(List<Countdown> events, DateGoal goal, DateTime now) {
  var streak = 0;
  var start = goal.previousStart(goal.periodStart(now));
  for (var i = 0; i < 104; i++) {
    final end = goal.perMonth ? DateTime(start.year, start.month + 1) : start.add(const Duration(days: 7));
    if (datesBetween(events, start, end, now) < goal.count) break;
    streak++;
    start = goal.previousStart(start);
  }
  // The current period counts once the goal is already reached.
  if (datesBetween(events, goal.periodStart(now), goal.periodEnd(now), now) >= goal.count) streak++;
  return streak;
}

/// Deep pink used for the date-night actions (same as the love screens).
const _datePink = Color(0xFFD6246E);

/// Date planner & date-night goals (F18): plan virtual or in-person dates,
/// pick from ideas or your wishlist, set a goal and rate how it went.
class DatePlannerScreen extends ConsumerWidget {
  const DatePlannerScreen({super.key});

  Future<void> _plan(BuildContext context, WidgetRef ref) async {
    final wishes = (ref.read(wishesProvider).value ?? const <Wish>[])
        .where((w) => w.category == WishCategory.date && w.doneAt == null)
        .toList();
    final friends = ref.read(pairModeProvider) == PairMode.friends;
    final picked = await showSoftSheet<(String, String, bool)>(
      context,
      header: SoftSheetHeader(
        icon: const AppIcon(AppIcons.favoriteFilled),
        title: context.l10n.dateWhat(friends ? 'hangout' : 'date'),
        subtitle: context.l10n.datePickIdea,
        tone: SoftTone.pink,
      ),
      children: [_IdeaPicker(wishes: wishes)],
    );
    if (picked == null || !context.mounted) return;
    final (emoji, title, virtual) = picked;
    final q = Uri(
      queryParameters: {
        'category': 'date',
        if (title.isNotEmpty) 'title': title,
        if (emoji.isNotEmpty) 'emoji': emoji,
        'virtual': virtual ? '1' : '0',
      },
    ).query;
    await context.push('/calendar/edit?$q');
  }

  Future<void> _setGoal(BuildContext context, WidgetRef ref, DateGoal? current) async {
    var count = current?.count ?? 1;
    var perMonth = current?.perMonth ?? false;
    final mode = ref.read(pairModeProvider);
    final friends = mode == PairMode.friends;
    final result = await showSoftSheet<DateGoal?>(
      context,
      header: SoftSheetHeader(
        icon: const Text('🎯', style: TextStyle(fontSize: 22)),
        title: friends ? context.l10n.dateGoalHangout : context.l10n.dateGoalDate,
        subtitle: friends ? context.l10n.dateOftenHangout : context.l10n.dateOftenDate,
        tone: SoftTone.pink,
      ),
      children: [
        StatefulBuilder(
          builder: (ctx, setSheet) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: _Choice(
                      label: context.l10n.datePerWeek,
                      selected: !perMonth,
                      onTap: () => setSheet(() => perMonth = false),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _Choice(
                      label: context.l10n.datePerMonth,
                      selected: perMonth,
                      onTap: () => setSheet(() => perMonth = true),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(color: choiceGround(ctx), borderRadius: BorderRadius.circular(18)),
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _RoundButton(
                          icon: AppIcons.remove,
                          tooltip: context.l10n.dateFewer,
                          onTap: count > 1 ? () => setSheet(() => count--) : null,
                        ),
                        SizedBox(
                          width: 92,
                          child: Text(
                            context.l10n.digits(count),
                            textAlign: TextAlign.center,
                            style: ctx.tt.displaySmall?.copyWith(fontWeight: FontWeight.w600, color: _ink(ctx)),
                          ),
                        ),
                        _RoundButton(
                          icon: AppIcons.add,
                          tooltip: context.l10n.dateMore,
                          onTap: count < DateGoal.maxCount ? () => setSheet(() => count++) : null,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      DateGoal(count: count, perMonth: perMonth).labelIn(context.l10n, mode),
                      style: ctx.tt.bodyMedium?.copyWith(color: ctx.cc.muted, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              PillButton(
                label: context.l10n.dateSaveGoal,
                height: 50,
                color: _datePink,
                onPressed: () => Navigator.pop(ctx, DateGoal(count: count, perMonth: perMonth)),
              ),
              if (current != null) ...[
                const SizedBox(height: 4),
                TextButton(
                  onPressed: () => Navigator.pop(ctx, const DateGoal(count: 0)),
                  style: TextButton.styleFrom(foregroundColor: SoftTone.red.icon),
                  child: Text(context.l10n.dateRemoveGoal),
                ),
              ],
            ],
          ),
        ),
      ],
    );
    if (result == null || !context.mounted) return;
    await runAction(context, () => ref.read(backendProvider).setDateGoal(result.count == 0 ? null : result));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(pairModeProvider);
    final friends = mode == PairMode.friends;
    final title = friends ? context.l10n.dateHangouts : context.l10n.dateNight;
    if (!ref.watch(eventsProvider).hasValue) return SkeletonScaffold(title: title);
    final events = ref.watch(eventsProvider).value ?? const <Countdown>[];
    final pair = ref.watch(pairProvider).value;
    final me = ref.watch(authUidProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final now = DateTime.now();
    final dates = events.where((e) => e.isDate).toList();
    final upcoming = dates.where((e) => !e.isPast(now)).toList()..sort((a, b) => a.date.compareTo(b.date));
    final past = dates.where((e) => e.isPast(now)).toList()..sort((a, b) => b.date.compareTo(a.date));
    final toRate = past.where((e) => me != null && !e.ratings.containsKey(me)).toList();
    final goal = pair?.dateGoal;
    final monthStart = DateTime(now.year, now.month);
    final thisMonth = datesBetween(events, monthStart, DateTime(now.year, now.month + 1), now);
    final allRatings = [for (final e in past) ...e.ratings.values];
    final avg = allRatings.isEmpty ? null : allRatings.reduce((a, b) => a + b) / allRatings.length;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    // Our own design in the app's Figma style (no frame for this screen):
    // light header, a violet-to-pink goal card, three soft stat cards, dates
    // to rate, what's coming up, past dates, and a deep pink "Plan a date"
    // pill in the bottom-right corner.
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              PlainPageHeader(title: title, titleSize: 22),
              Expanded(
                child: ListView(
                  // Below the last card there's room for the floating button, if it's there.
                  padding: EdgeInsets.fromLTRB(20, 8, 20, bottomInset + (upcoming.isEmpty ? 24 : 100)),
                  children: [
                    const EventPopupNotice(),
                    _GoalCard(
                      goal: goal,
                      mode: mode,
                      events: events,
                      now: now,
                      onEdit: () => _setGoal(context, ref, goal),
                    ),
                    const SizedBox(height: 14),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: _Stat(
                              icon: AppIcons.calendarMonthFilled,
                              tone: SoftTone.violet,
                              value: context.l10n.digits(thisMonth),
                              label: context.l10n.dateThisMonth,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _Stat(
                              icon: AppIcons.favoriteFilled,
                              tone: SoftTone.pink,
                              value: context.l10n.digits(past.length),
                              label: friends ? context.l10n.dateHangoutsIn : context.l10n.dateSoFar,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _Stat(
                              icon: AppIcons.starFilled,
                              tone: SoftTone.yellow,
                              value: avg == null ? '–' : context.l10n.decimal(avg),
                              label: context.l10n.dateAvg,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (toRate.isNotEmpty) ...[
                      _SectionTitle(
                        context.l10n.dateHow,
                        subtitle: context.l10n.dateRate(friends ? 'hangout' : 'date'),
                      ),
                      for (final e in toRate.take(3)) _RateCard(event: e, name: name),
                    ],
                    _SectionTitle(
                      context.l10n.calComingUp,
                      action: _SmallPill(
                        label: context.l10n.dateCalendar,
                        icon: AppIcons.calendarMonthFilled,
                        onTap: () => context.push('/calendar'),
                      ),
                    ),
                    if (upcoming.isEmpty)
                      _NoDates(friends: friends, onPlan: () => _plan(context, ref))
                    else
                      for (final e in upcoming) EventTile(event: e),
                    if (past.isNotEmpty) ...[
                      _SectionTitle(friends ? context.l10n.dateOurHangouts : context.l10n.dateOurDates),
                      for (final e in past.take(20)) _PastDate(event: e, me: me, name: name),
                    ],
                  ],
                ),
              ),
            ],
          ),
          // With nothing planned the button is on the card that says so: here
          // it would cover that card on a small screen.
          if (upcoming.isNotEmpty)
            PositionedDirectional(
              end: 20,
              bottom: (bottomInset > 20 ? bottomInset : 20) + 4,
              child: _PlanDateButton(
                label: friends ? context.l10n.datePlanHangout : context.l10n.datePlanDate,
                onTap: () => _plan(context, ref),
              ),
            ),
        ],
      ),
    );
  }
}

Color _ink(BuildContext context) => Theme.of(context).brightness == Brightness.dark ? Colors.white : Brand.ink;

/// Violet-to-pink hero card: an invite to set a goal, or the goal's
/// progress ring, how it's going and the streak.
class _GoalCard extends StatelessWidget {
  const _GoalCard({
    required this.goal,
    required this.mode,
    required this.events,
    required this.now,
    required this.onEdit,
  });

  final DateGoal? goal;
  final PairMode mode;
  final List<Countdown> events;
  final DateTime now;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final g = goal;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final white70 = Colors.white.withValues(alpha: 0.82);
    final friends = mode == PairMode.friends;
    Widget body;
    if (g == null) {
      body = Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.22), shape: BoxShape.circle),
            alignment: Alignment.center,
            child: const Text('🎯', style: TextStyle(fontSize: 32)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  friends ? context.l10n.dateSetHangout : context.l10n.dateSetDate,
                  style: context.tt.titleLarge?.copyWith(fontSize: 19, color: Colors.white, height: 1.15),
                ),
                const SizedBox(height: 4),
                Text(
                  context.l10n.dateLikeOne(friends ? 'hangout' : 'date'),
                  style: context.tt.bodySmall?.copyWith(fontSize: 13, height: 1.35, color: white70),
                ),
                const SizedBox(height: 12),
                _WhitePill(label: context.l10n.dateSetGoal, icon: AppIcons.add),
              ],
            ),
          ),
        ],
      );
    } else {
      final done = datesBetween(events, g.periodStart(now), g.periodEnd(now), now);
      final planned = events
          .where((e) => e.isDate && !e.date.isBefore(now) && e.date.isBefore(g.periodEnd(now)))
          .length;
      final streak = goalStreak(events, g, now);
      final reached = done >= g.count;
      final period = g.perMonth ? 'month' : 'week';
      body = Row(
        children: [
          SizedBox(
            width: 82,
            height: 82,
            child: Stack(
              fit: StackFit.expand,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: (done / g.count).clamp(0, 1)),
                  duration: 900.ms,
                  curve: Curves.easeOutCubic,
                  builder: (_, v, _) => CircularProgressIndicator(
                    value: v,
                    strokeWidth: 9,
                    backgroundColor: Colors.white.withValues(alpha: 0.25),
                    color: Colors.white,
                    strokeCap: StrokeCap.round,
                  ),
                ),
                Center(
                  child: reached
                      ? const Text('🎉', style: TextStyle(fontSize: 30))
                      : Text(
                          '${context.l10n.digits(done)}/${context.l10n.digits(g.count)}',
                          style: context.tt.titleLarge?.copyWith(fontSize: 21, color: Colors.white),
                        ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  g.labelIn(context.l10n, mode),
                  style: context.tt.titleLarge?.copyWith(fontSize: 19, color: Colors.white, height: 1.15),
                ),
                const SizedBox(height: 4),
                Text(
                  reached
                      ? context.l10n.dateReached(period, friends ? '🙌' : '💞')
                      : planned > 0
                      ? context.l10n.datePlanned(period, context.l10n.digits(planned))
                      : context.l10n.dateToGo(period, context.l10n.digits(g.count - done)),
                  style: context.tt.bodySmall?.copyWith(fontSize: 13, height: 1.35, color: white70),
                ),
                if (streak > 1) ...[
                  const SizedBox(height: 10),
                  _WhitePill(label: context.l10n.dateStreak(period, context.l10n.digits(streak))),
                ],
              ],
            ),
          ),
        ],
      );
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x59E45CB0), blurRadius: 30, offset: Offset(0, 16), spreadRadius: -12)],
      ),
      child: Material(
        borderRadius: BorderRadius.circular(28),
        clipBehavior: Clip.antiAlias,
        child: Ink(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Brand.heroStart, Color(0xFFE45CB0)],
            ),
          ),
          child: InkWell(
            onTap: onEdit,
            child: Stack(
              children: [
                // Soft decor circles, like the other hero cards.
                const PositionedDirectional(end: -30, top: -40, child: _Bubble(size: 130)),
                const PositionedDirectional(end: 60, bottom: -50, child: _Bubble(size: 90)),
                Padding(padding: EdgeInsetsDirectional.fromSTEB(18, 18, g == null ? 18 : 46, 18), child: body),
                if (g != null)
                  PositionedDirectional(
                    top: 12,
                    end: 12,
                    child: Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.22), shape: BoxShape.circle),
                      child: const AppIcon(AppIcons.tune, size: 18, color: Colors.white, twoTone: true),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.09), shape: BoxShape.circle),
  );
}

/// Small white pill on the hero card ("+ Set goal", the streak).
class _WhitePill extends StatelessWidget {
  const _WhitePill({required this.label, this.icon});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(icon == null ? 12 : 10, 6, 13, 6),
      decoration: const ShapeDecoration(color: Colors.white, shape: StadiumBorder()),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[AppIcon(icon, size: 17, color: _datePink), const SizedBox(width: 3)],
          Text(
            label,
            style: context.tt.labelMedium?.copyWith(color: _datePink, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

/// White stat card: tinted icon tile, big number, muted label.
class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.tone, required this.value, required this.label});

  final IconData icon;
  final SoftTone tone;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return _WhiteCard(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTile(icon: icon, tone: tone, size: 36, filled: true),
          const SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: context.tt.headlineSmall?.copyWith(fontSize: 24, height: 1.1, color: _ink(context)),
            ),
          ),
          const SizedBox(height: 2),
          FitText(
            label,
            style: context.tt.bodySmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

class _Hearts extends StatelessWidget {
  const _Hearts({required this.value, this.onTap, this.size = 26});

  final int value;
  final ValueChanged<int>? onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 1; i <= 5; i++)
          GestureDetector(
            onTap: onTap == null ? null : () => onTap!(i),
            child: Padding(
              padding: const EdgeInsets.all(3),
              child: Semantics(
                button: onTap != null,
                label: context.l10n.dateHearts(i),
                child: AppIcon(i <= value ? AppIcons.favoriteFilled : AppIcons.favorite, size: size, color: Brand.pink),
              ),
            ),
          ),
      ],
    );
  }
}

/// A past date waiting for your rating: emoji tile, title and day, then a
/// pink strip of hearts to tap.
class _RateCard extends ConsumerWidget {
  const _RateCard({required this.event, required this.name});

  final Countdown event;
  final String name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: _WhiteCard(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                _EmojiTile(emoji: event.emoji, tone: SoftTone.pink),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event.title,
                        textDirection: writtenDirection(event.title),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.tt.titleSmall,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        context.l10n.date('EEEE d MMMM').format(event.date),
                        style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 6),
              decoration: BoxDecoration(color: SoftTone.pink.fill(context), borderRadius: BorderRadius.circular(18)),
              alignment: Alignment.center,
              child: _Hearts(
                value: 0,
                size: 30,
                onTap: (v) async {
                  hapticMedium();
                  final ok = await runAction(context, () => ref.read(backendProvider).rateDate(event.id, v));
                  if (ok && context.mounted) {
                    final emoji = ref.read(pairModeProvider) == PairMode.friends ? '🎉' : '💞';
                    showToast(context, v >= 4 ? context.l10n.dateGreat(emoji) : context.l10n.dateNoted);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A date you've had: emoji tile, title, day and where, and both ratings.
class _PastDate extends StatelessWidget {
  const _PastDate({required this.event, required this.me, required this.name});

  final Countdown event;
  final String? me;
  final String name;

  @override
  Widget build(BuildContext context) {
    final mine = me == null ? null : event.ratings[me];
    final theirs = event.ratings.entries.where((e) => e.key != me).map((e) => e.value).firstOrNull;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: _WhiteCard(
        onTap: () => context.push('/calendar/edit?id=${event.id}'),
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            _EmojiTile(emoji: event.emoji, tone: event.isVirtual ? SoftTone.blue : SoftTone.pink),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.title,
                    textDirection: writtenDirection(event.title),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.tt.titleSmall,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${context.l10n.date('d MMM yyyy').format(event.date)} · ${event.isVirtual ? context.l10n.calOnlineIn : context.l10n.calInPersonIn}',
                    style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
                  ),
                  if (mine != null || theirs != null) ...[
                    const SizedBox(height: 7),
                    // Below the title: next to it they cut it short.
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        if (mine != null) _RatingChip(who: context.l10n.chatYou, value: mine),
                        if (theirs != null) _RatingChip(who: name, value: theirs),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "You ♥ 4" in a small pink pill.
class _RatingChip extends StatelessWidget {
  const _RatingChip({required this.who, required this.value});

  final String who;
  final int value;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final fg = dark ? Colors.white : SoftTone.pink.icon;
    return Container(
      padding: const EdgeInsets.fromLTRB(9, 3, 9, 3),
      decoration: ShapeDecoration(color: SoftTone.pink.fill(context), shape: const StadiumBorder()),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              who,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.tt.labelSmall?.copyWith(color: fg, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(width: 4),
          const AppIcon(AppIcons.favoriteFilled, size: 12, color: Brand.pink),
          const SizedBox(width: 2),
          Text(
            context.l10n.digits(value),
            style: context.tt.labelSmall?.copyWith(color: fg, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

/// Empty "Coming up": a white card with a yellow idea tile and the button to
/// plan the first one.
class _NoDates extends StatelessWidget {
  const _NoDates({required this.friends, required this.onPlan});

  final bool friends;
  final VoidCallback onPlan;

  @override
  Widget build(BuildContext context) {
    return _WhiteCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Row(
            children: [
              const _EmojiTile(emoji: '💡', tone: SoftTone.yellow),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      friends ? context.l10n.dateNoneHangout : context.l10n.dateNoneDate,
                      style: context.tt.titleSmall,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      context.l10n.datePutIn,
                      style: context.tt.bodySmall?.copyWith(height: 1.35, color: context.cc.muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          PillButton(
            label: friends ? context.l10n.datePlanHangout : context.l10n.datePlanDate,
            icon: AppIcons.favoriteFilled,
            height: 50,
            glow: false,
            color: _datePink,
            onPressed: onPlan,
          ),
        ],
      ),
    );
  }
}

/// 46px rounded tile with an emoji on a soft tint.
class _EmojiTile extends StatelessWidget {
  const _EmojiTile({required this.emoji, required this.tone});

  final String emoji;
  final SoftTone tone;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(15)),
      child: Text(emoji, style: const TextStyle(fontSize: 22)),
    );
  }
}

/// White card with radius 22 and the soft violet lift; tappable if [onTap].
class _WhiteCard extends StatelessWidget {
  const _WhiteCard({required this.child, required this.padding, this.onTap});

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(22), boxShadow: dark ? null : softCardShadow),
      child: Material(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(22),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// Section title with an optional muted line and an action on the right.
class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.subtitle, this.action});

  final String title;
  final String? subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.tt.titleMedium?.copyWith(fontSize: 18)),
                if (subtitle != null) Text(subtitle!, style: context.tt.bodySmall?.copyWith(color: context.cc.muted)),
              ],
            ),
          ),
          ?action,
        ],
      ),
    );
  }
}

/// Small lavender pill with a violet icon and label ("Calendar").
class _SmallPill extends StatelessWidget {
  const _SmallPill({required this.label, required this.icon, required this.onTap});

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final fg = dark ? Colors.white : Brand.royal;
    return Material(
      color: SoftTone.violet.fill(context),
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(10, 7, 14, 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(icon, size: 17, color: fg),
              const SizedBox(width: 5),
              Text(label, style: context.tt.labelMedium?.copyWith(color: fg)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Deep pink "♥ Plan a date" pill with a soft glow (bottom-right corner).
class _PlanDateButton extends StatelessWidget {
  const _PlanDateButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x80D6246E), blurRadius: 28, offset: Offset(0, 14), spreadRadius: -10)],
      ),
      child: Material(
        color: _datePink,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 54,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 22, 0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppIcon(AppIcons.favoriteFilled, size: 20, color: Colors.white),
                  const SizedBox(width: 8),
                  Text(label, style: context.tt.labelLarge?.copyWith(fontSize: 15, color: Colors.white)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Lavender round +/- button for the goal counter.
class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.icon, required this.tooltip, required this.onTap});

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Tooltip(
      message: tooltip,
      child: Opacity(
        opacity: onTap == null ? 0.4 : 1,
        child: Material(
          color: SoftTone.violet.fill(context),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 48,
              height: 48,
              child: AppIcon(icon, size: 24, color: dark ? Colors.white : Brand.royal),
            ),
          ),
        ),
      ),
    );
  }
}

/// White pill choice with an optional leading emoji or icon; solid violet
/// when chosen.
class _Choice extends StatelessWidget {
  const _Choice({required this.label, required this.selected, required this.onTap, this.leading});

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? Colors.white : context.cs.onSurface;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? Brand.royal : choiceGround(context),
        shape: const StadiumBorder(),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 45),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (leading case final l?) ...[
                  IconTheme.merge(
                    data: IconThemeData(color: fg, size: 18),
                    child: l,
                  ),
                  const SizedBox(width: 6),
                ],
                Flexible(
                  child: FitText(
                    label,
                    style: context.tt.labelLarge?.copyWith(color: fg, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Pick a date idea: built-in ideas (in person / online) or date ideas from
/// your wishlist. Pops (emoji, title, virtual).
class _IdeaPicker extends ConsumerStatefulWidget {
  const _IdeaPicker({required this.wishes});

  final List<Wish> wishes;

  @override
  ConsumerState<_IdeaPicker> createState() => _IdeaPickerState();
}

class _IdeaPickerState extends ConsumerState<_IdeaPicker> {
  bool _virtual = false;

  @override
  Widget build(BuildContext context) {
    final mode = ref.watch(pairModeProvider);
    final ideas = dateIdeasFor(mode).where((i) => i.virtual == _virtual).toList();
    final emoji = EventCategory.date.emojiFor(mode);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final perRow = context.textGrowth > 1.2 ? 1 : 2;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: _Choice(
                label: context.l10n.calInPerson,
                leading: const AppIcon(AppIcons.favoriteFilled),
                selected: !_virtual,
                onTap: () => setState(() => _virtual = false),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _Choice(
                label: context.l10n.calOnline,
                leading: const AppIcon(AppIcons.videocam),
                selected: _virtual,
                onTap: () => setState(() => _virtual = true),
              ),
            ),
          ],
        ),
        if (widget.wishes.isNotEmpty && !_virtual) ...[
          const SizedBox(height: 14),
          Text(context.l10n.dateFromWish, style: context.tt.titleSmall),
          const SizedBox(height: 10),
          for (final w in widget.wishes) ...[
            ChoiceSurface(
              onTap: () => Navigator.pop(context, (emoji, w.title, false)),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    _EmojiTile(emoji: w.category.emojiFor(mode), tone: SoftTone.pink),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(w.title, textDirection: writtenDirection(w.title), style: context.tt.titleSmall),
                    ),
                    AppIcon(AppIcons.chevronRight, color: context.cc.muted),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ],
        const SizedBox(height: 14),
        Text(context.l10n.dateIdeas, style: context.tt.titleSmall),
        const SizedBox(height: 8),
        // Two to a row; one with big text.
        for (var row = 0; row < ideas.length; row += perRow)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (n, i) in ideas.skip(row).take(perRow).indexed) ...[
                    if (n > 0) const SizedBox(width: 8),
                    Expanded(
                      child: ChoiceSurface(
                        onTap: () => Navigator.pop(context, (i.emoji, context.l10n.content(i.title), i.virtual)),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(minHeight: 48),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
                            child: Row(
                              children: [
                                Text(i.emoji, style: const TextStyle(fontSize: 18)),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    context.l10n.content(i.title),
                                    style: context.tt.labelMedium?.copyWith(fontWeight: FontWeight.w700, height: 1.2),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        const SizedBox(height: 6),
        PillButton(
          label: context.l10n.dateOwn,
          icon: AppIcons.editFilled,
          height: 50,
          glow: false,
          color: SoftTone.violet.fill(context),
          foreground: dark ? Colors.white : Brand.royal,
          onPressed: () => Navigator.pop(context, (emoji, '', _virtual)),
        ),
      ],
    );
  }
}
