import 'dart:async';
import 'dart:math' as math;

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/ads.dart';
import 'package:closer_app/core/services/event_alarms.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/plan/event_popup_notice.dart';
import 'package:closer_app/features/plan/when_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Dot / accent colour per event category.
Color categoryColor(EventCategory c) => switch (c) {
  EventCategory.date => const Color(0xFFFF6B8A),
  EventCategory.meetup => const Color(0xFF7B6CF6),
  EventCategory.trip => const Color(0xFF2F7BE6),
  EventCategory.call => const Color(0xFF5DBB63),
  EventCategory.birthday => const Color(0xFFFFB547),
  EventCategory.anniversary => const Color(0xFFE5506F),
  EventCategory.other => const Color(0xFF8A90A0),
};

String _dayKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Shared calendar (F12, with the F7 countdowns merged in): countdowns on
/// top, a month grid, the selected day, and what's coming up.
class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  late DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);
  late DateTime _selected = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

  void _add([DateTime? day]) => context.push('/calendar/edit?date=${_dayKey(day ?? _selected)}');

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(eventsProvider).hasValue || !ref.watch(countdownsProvider).hasValue) {
      return SkeletonScaffold(title: context.l10n.calTitle);
    }
    final events = ref.watch(eventsProvider).value ?? const <Countdown>[];
    final countdowns = ref.watch(countdownsProvider).value ?? const <Countdown>[];
    final now = DateTime.now();
    final onSelected = events.where((e) => e.occursOn(_selected)).toList()
      ..sort(
        (a, b) => (a.hasTime ? a.date.hour * 60 + a.date.minute : -1).compareTo(
          b.hasTime ? b.date.hour * 60 + b.date.minute : -1,
        ),
      );
    final isToday = _isSameDay(_selected, now);
    // Today's own plans are right above while today is picked.
    final upcoming =
        events.where((e) => !e.isPast(now) && e.daysLeft(now) <= 60 && !(isToday && e.occursOn(now))).toList()
          ..sort((a, b) => a.nextMoment(now).compareTo(b.nextMoment(now)));

    final bottomInset = MediaQuery.paddingOf(context).bottom;
    // Our own design in the Figma style (no frame for this screen): light
    // header, countdown cards, a white month card with round day cells, the
    // picked day's plans, what's coming up, and a violet "Plan something"
    // pill in the bottom-right corner.
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              PlainPageHeader(title: context.l10n.calTitle, titleSize: 22),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(20, 8, 20, bottomInset + 100),
                  children: [
                    if (countdowns.isNotEmpty) ...[
                      SizedBox(
                        // The emoji tile, and two lines that grow with the text.
                        height: 80 + 52 * context.textGrowth,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          clipBehavior: Clip.none,
                          itemCount: countdowns.length,
                          separatorBuilder: (_, _) => const SizedBox(width: 10),
                          itemBuilder: (_, i) => _CountdownCard(c: countdowns[i], now: now, big: i == 0),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    const EventPopupNotice(),
                    _CalendarCard(
                      child: _MonthGrid(
                        month: _month,
                        selected: _selected,
                        events: events,
                        onMonth: (m) => setState(() => _month = m),
                        onDay: (d) => setState(() => _selected = d),
                        onLongPress: _add,
                      ),
                    ),
                    _SectionTitle(
                      isToday ? context.l10n.homeToday : context.l10n.date('EEEE d MMMM').format(_selected),
                      subtitle: isToday ? context.l10n.date('EEEE d MMMM').format(_selected) : null,
                      action: _SmallPill(label: context.l10n.commonAdd, icon: AppIcons.add, onTap: _add),
                    ),
                    if (onSelected.isEmpty)
                      _NothingPlanned(onTap: _add)
                    else
                      for (final e in onSelected) EventTile(event: e, day: _selected),
                    if (upcoming.isNotEmpty) ...[
                      _SectionTitle(context.l10n.calComingUp),
                      for (final e in upcoming.take(10)) EventTile(event: e),
                    ],
                    const SizedBox(height: 16),
                    const AdBanner(),
                  ],
                ),
              ),
            ],
          ),
          PositionedDirectional(
            end: 20,
            bottom: (bottomInset > 20 ? bottomInset : 20) + 4,
            child: _PlanButton(onTap: _add),
          ),
        ],
      ),
    );
  }
}

bool _isSameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

/// Category colour as a soft card fill (a dim version in dark mode).
Color _categoryTint(BuildContext context, EventCategory c) =>
    categoryColor(c).withValues(alpha: Theme.of(context).brightness == Brightness.dark ? 0.22 : 0.14);

/// The next countdowns. The first one is the brand violet-to-pink gradient
/// with white text; the rest are soft tints of their category colour.
class _CountdownCard extends StatelessWidget {
  const _CountdownCard({required this.c, required this.now, required this.big});

  final Countdown c;
  final DateTime now;
  final bool big;

  @override
  Widget build(BuildContext context) {
    final days = c.daysLeft(now);
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = categoryColor(c.category);
    final fg = big ? Colors.white : context.cs.onSurface;
    return SizedBox(
      width: big ? 210 : 148,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
          boxShadow: big && !dark
              ? const [BoxShadow(color: Color(0x4D7A45F0), blurRadius: 24, offset: Offset(0, 12), spreadRadius: -8)]
              : null,
        ),
        child: Material(
          color: big ? null : _categoryTint(context, c.category),
          borderRadius: BorderRadius.circular(26),
          clipBehavior: Clip.antiAlias,
          child: Ink(
            decoration: big
                ? const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Brand.heroStart, Color(0xFFE45CB0)],
                    ),
                  )
                : null,
            child: InkWell(
              onTap: () => context.push('/calendar/edit?id=${c.id}'),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: big ? Colors.white.withValues(alpha: 0.22) : context.cc.card,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(c.emoji, style: const TextStyle(fontSize: 20, height: 1)),
                    ),
                    const Spacer(),
                    Text(
                      days == 0 ? context.l10n.calTodayBang : context.l10n.commonDays(days),
                      style: context.tt.headlineSmall?.copyWith(
                        fontSize: big ? 24 : 20,
                        color: big ? Colors.white : (dark ? Colors.white : accent),
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      c.title,
                      textDirection: writtenDirection(c.title),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.tt.labelMedium?.copyWith(fontSize: 13, color: fg.withValues(alpha: 0.85)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// White card with radius 28 and the soft violet lift, around the month.
class _CalendarCard extends StatelessWidget {
  const _CalendarCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 12),
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(28),
        boxShadow: dark ? null : softCardShadow,
      ),
      child: child,
    );
  }
}

/// Section title ("Today", "Coming up") with an optional muted line under
/// it and an action on the right.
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

/// Small lavender pill with a violet icon and label ("+ Add").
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
              AppIcon(icon, size: 18, color: fg),
              const SizedBox(width: 4),
              Text(label, style: context.tt.labelMedium?.copyWith(color: fg)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Empty day: a white card with a lavender calendar tile, inviting a plan.
class _NothingPlanned extends StatelessWidget {
  const _NothingPlanned({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(22), boxShadow: dark ? null : softCardShadow),
      child: Material(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                const IconTile(icon: AppIcons.eventAvailable, tone: SoftTone.violet, size: 44, filled: true),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(context.l10n.calNothing, style: context.tt.titleSmall),
                      const SizedBox(height: 2),
                      Text(
                        context.l10n.calNothingHint,
                        style: context.tt.bodySmall?.copyWith(height: 1.35, color: context.cc.muted),
                      ),
                    ],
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

/// Violet "+ Plan something" pill with a soft glow (bottom-right corner).
class _PlanButton extends StatelessWidget {
  const _PlanButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x806A3DF0), blurRadius: 28, offset: Offset(0, 14), spreadRadius: -10)],
      ),
      child: Material(
        color: Brand.royal,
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
                  const AppIcon(AppIcons.add, size: 20, color: Colors.white),
                  const SizedBox(width: 8),
                  Text(
                    context.l10n.calPlanSomething,
                    style: context.tt.labelLarge?.copyWith(fontSize: 15, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MonthGrid extends StatelessWidget {
  const _MonthGrid({
    required this.month,
    required this.selected,
    required this.events,
    required this.onMonth,
    required this.onDay,
    required this.onLongPress,
  });

  final DateTime month;
  final DateTime selected;
  final List<Countdown> events;
  final ValueChanged<DateTime> onMonth;
  final ValueChanged<DateTime> onDay;
  final ValueChanged<DateTime> onLongPress;

  @override
  Widget build(BuildContext context) {
    final first = DateTime(month.year, month.month);
    final sunday = startOfWeek(first);
    final lead = daysBetween(sunday, first);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final cells = ((lead + daysInMonth) / 7).ceil() * 7;
    final today = DateTime.now();
    final weekdays = [
      for (var i = 0; i < 7; i++) _weekday(context.l10n, DateTime(sunday.year, sunday.month, sunday.day + i)),
    ];

    final thisMonth = month.year == today.year && month.month == today.month;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(6, 0, 0, 0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.date('MMMM').format(month),
                      style: context.tt.headlineSmall?.copyWith(fontSize: 21),
                    ),
                    Text(
                      context.l10n.digits(month.year),
                      style: context.tt.labelMedium?.copyWith(fontSize: 13, color: context.cc.muted),
                    ),
                  ],
                ),
              ),
              if (!thisMonth) ...[
                _SmallPill(
                  label: context.l10n.homeToday,
                  icon: AppIcons.todayFilled,
                  onTap: () {
                    onMonth(DateTime(today.year, today.month));
                    onDay(DateTime(today.year, today.month, today.day));
                  },
                ),
                const SizedBox(width: 6),
              ],
              _MonthArrow(
                icon: AppIcons.chevronLeft,
                tooltip: context.l10n.calPrevMonth,
                onTap: () => onMonth(DateTime(month.year, month.month - 1)),
              ),
              const SizedBox(width: 6),
              _MonthArrow(
                icon: AppIcons.chevronRight,
                tooltip: context.l10n.calNextMonth,
                onTap: () => onMonth(DateTime(month.year, month.month + 1)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            for (final w in weekdays)
              Expanded(
                child: Text(
                  w,
                  textAlign: TextAlign.center,
                  style: context.tt.labelSmall?.copyWith(fontWeight: FontWeight.w700, color: context.cc.muted),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        LayoutBuilder(
          builder: (context, box) => GridView(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              // On a small phone still room for the circle and the dots.
              mainAxisExtent: math.max(box.maxWidth / 7 / 0.92, _DayCell.height),
            ),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            // No safe-area padding: without an app bar the grid would take the
            // status bar inset as an empty row on top.
            padding: EdgeInsets.zero,
            children: [
              for (var i = 0; i < cells; i++)
                if (i < lead || i >= lead + daysInMonth)
                  const SizedBox.shrink()
                else
                  _DayCell(
                    day: DateTime(month.year, month.month, i - lead + 1),
                    selected: _isSameDay(selected, DateTime(month.year, month.month, i - lead + 1)),
                    today: _isSameDay(today, DateTime(month.year, month.month, i - lead + 1)),
                    events: events.where((e) => e.occursOn(DateTime(month.year, month.month, i - lead + 1))).toList(),
                    onTap: onDay,
                    onLongPress: onLongPress,
                  ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.selected,
    required this.today,
    required this.events,
    required this.onTap,
    required this.onLongPress,
  });

  /// The circle, the gap and the event dots.
  static const height = 38.0 + 3 + 5;

  final DateTime day;
  final bool selected;
  final bool today;
  final List<Countdown> events;
  final ValueChanged<DateTime> onTap;
  final ValueChanged<DateTime> onLongPress;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    // Picked: solid violet circle, white number. Today (not picked): a
    // lavender circle with a violet number. No rings or borders.
    final fill = selected
        ? Brand.royal
        : today
        ? SoftTone.violet.fill(context)
        : Colors.transparent;
    final number = selected
        ? Colors.white
        : today
        ? (dark ? Colors.white : Brand.royal)
        : context.cs.onSurface;
    return Semantics(
      button: true,
      selected: selected,
      label: '${context.l10n.date('EEEE d MMMM').format(day)}, ${context.l10n.calEvents(events.length)}',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onTap(day),
        onLongPress: () => onLongPress(day),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              width: 38,
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: fill,
                boxShadow: selected && !dark
                    ? const [
                        BoxShadow(color: Color(0x596A3DF0), blurRadius: 14, offset: Offset(0, 6), spreadRadius: -4),
                      ]
                    : null,
              ),
              child: Text(
                context.l10n.digits(day.day),
                style: context.tt.labelMedium?.copyWith(
                  fontSize: 14,
                  color: number,
                  fontWeight: selected || today ? FontWeight.w700 : FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 3),
            SizedBox(
              height: 5,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (final e in events.take(3))
                    Container(
                      width: 5,
                      height: 5,
                      margin: const EdgeInsets.symmetric(horizontal: 1),
                      decoration: BoxDecoration(shape: BoxShape.circle, color: categoryColor(e.category)),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Small lavender round button for the month arrows.
class _MonthArrow extends StatelessWidget {
  const _MonthArrow({required this.icon, required this.tooltip, required this.onTap});

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: SoftTone.violet.fill(context),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 36,
            height: 36,
            child: AppIcon(icon, size: 22, color: dark ? Colors.white : Brand.royal),
          ),
        ),
      ),
    );
  }
}

/// "Mo", or the shortest the language has (cutting its words in two could
/// break a letter).
String _weekday(AppLocalizations l10n, DateTime d) =>
    l10n.localeName == 'en' ? l10n.date('E').format(d).substring(0, 2) : l10n.date('EEEEE').format(d);

/// The reminder in words, on this phone's clock.
String _remindText(AppLocalizations l10n, int minutes, {required bool hasTime, bool inside = false}) =>
    l10n.remindText(minutes, hasTime: hasTime, h24: phoneUses24h, inside: inside);

/// When an all-day event rings: "9 AM", or "09:00".
String _allDayClock(AppLocalizations l10n) =>
    l10n.date(phoneUses24h ? 'HH:mm' : 'h a').format(DateTime(2026, 1, 1, Countdown.alarmHourAllDay));

/// "4:00 PM for Sam" (with the day when it's another date there) when the
/// partner's clock shows something else at [instant]; null when it's the same.
String? partnerTimeAt(DateTime instant, AppUser? partner, String name, [AppLocalizations? l10n]) {
  final words = l10n ?? englishL10n;
  if (partner == null) return null;
  final theirs = otherWallClock(instant, partner.timezone);
  if (theirs == null) return null;
  final l = instant.toLocal();
  final sameDay = theirs.year == l.year && theirs.month == l.month && theirs.day == l.day;
  return words.calTimeFor('${sameDay ? '' : '${words.date('E').format(theirs)} '}${clockTime(theirs, words)}', name);
}

/// Asks, then deletes [event] for both. True once it's gone.
Future<bool> _deleteEvent(BuildContext context, WidgetRef ref, Countdown event) async {
  final backend = ref.read(backendProvider);
  final yes = await confirm(
    context,
    title: context.l10n.calDeleteTitle,
    body: context.l10n.calDeleteBody(event.title),
    ok: context.l10n.chatDelete,
    destructive: true,
  );
  if (!yes || !context.mounted) return false;
  return await runAction(context, () => backend.deleteCountdown(event.id));
}

/// One event in a list, with a bin to delete it from there. [day] shows "Day 2 of 4" for multi-day events.
class EventTile extends ConsumerWidget {
  const EventTile({required this.event, super.key, this.day});

  final Countdown event;
  final DateTime? day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final e = event;
    final now = DateTime.now();
    final start = e.nextOccurrence(now);
    // A set time is one moment for both: say what it is on their clock.
    final theirs = e.hasTime && e.endDate == null
        ? partnerTimeAt(
            e.repeatsYearly ? start : e.date,
            ref.watch(partnerProvider).value,
            context.l10n.partnerName(ref.watch(partnerNameProvider)),
            context.l10n,
          )
        : null;
    final when = [
      if (day == null) context.l10n.date('EEE d MMM').format(e.repeatsYearly ? start : e.date),
      if (e.endDate != null) context.l10n.calUntilIn(context.l10n.date('d MMM').format(e.endDate!)),
      if (e.hasTime && e.endDate == null) clockTime(e.date, context.l10n) else if (day != null) context.l10n.calAllDay,
      if (e.repeatsYearly) context.l10n.calEveryYearIn,
    ].join(' · ');
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = categoryColor(e.category);
    final tint = accent.withValues(alpha: dark ? 0.22 : 0.14);
    // White card: the emoji in a tile tinted by its category, title and
    // details, and a tinted "12d" pill for countdowns.
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: DecoratedBox(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(22), boxShadow: dark ? null : softCardShadow),
        child: Material(
          color: context.cc.card,
          borderRadius: BorderRadius.circular(22),
          child: InkWell(
            borderRadius: BorderRadius.circular(22),
            onTap: () => context.push('/calendar/edit?id=${e.id}'),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 4, 14),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: tint, borderRadius: BorderRadius.circular(15)),
                    child: Text(e.emoji, style: const TextStyle(fontSize: 22, height: 1)),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          e.title,
                          textDirection: writtenDirection(e.title),
                          style: context.tt.titleSmall?.copyWith(color: context.cs.onSurface),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          [
                            when,
                            if (e.place.isNotEmpty) e.place,
                            if (e.isDate && e.isVirtual)
                              context.l10n.calOnlineIn
                            else if (e.isDate)
                              context.l10n.calInPersonIn,
                          ].join(' · '),
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
                        ),
                        if (theirs != null)
                          Text(
                            theirs,
                            style: context.tt.bodySmall?.copyWith(
                              color: context.cs.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (e.showAsCountdown && !e.isPast(now)) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(color: tint, borderRadius: BorderRadius.circular(999)),
                      child: Text(
                        e.daysLeft(now) == 0
                            ? context.l10n.homeToday
                            : context.l10n.calDaysShort(context.l10n.digits(e.daysLeft(now))),
                        style: context.tt.labelMedium?.copyWith(color: dark ? Colors.white : accent),
                      ),
                    ),
                  ],
                  IconButton(
                    tooltip: context.l10n.calDeleteNamed(e.title),
                    icon: AppIcon(AppIcons.delete, size: 21, color: context.cc.muted),
                    onPressed: () => _deleteEvent(context, ref, e),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Add or edit a calendar event (or countdown, or date).
class EventEditScreen extends ConsumerStatefulWidget {
  const EventEditScreen({
    super.key,
    this.eventId,
    this.initialDate,
    this.category,
    this.title,
    this.emoji,
    this.isVirtual,
  });

  final String? eventId;
  final DateTime? initialDate;
  final EventCategory? category;
  final String? title;
  final String? emoji;
  final bool? isVirtual;

  @override
  ConsumerState<EventEditScreen> createState() => _EventEditScreenState();
}

class _EventEditScreenState extends ConsumerState<EventEditScreen> {
  final _title = TextEditingController();
  final _titleFocus = FocusNode();
  final _note = TextEditingController();
  final _place = TextEditingController();
  late DateTime _date;
  DateTime? _endDate;
  TimeOfDay _time = const TimeOfDay(hour: 19, minute: 0);
  bool _allDay = false;
  EventCategory _category = EventCategory.other;
  String _emoji = '📅';
  bool _yearly = false;
  bool _countdown = false;
  bool _virtual = false;
  int _remind = 60; // minutes before

  /// All-day: [_remind] is a picked day and clock time, not whole days.
  bool _remindClock = false;

  /// The reminder rings as an alarm on both phones.
  bool _alarm = false;

  /// The reminder was picked by hand: a category's default no longer
  /// replaces it.
  bool _remindPicked = false;
  Countdown? _existing;
  bool _busy = false;

  /// "More options" is open.
  bool _more = false;

  /// The kinds, the one it opened with first: always in sight on the row.
  late final List<EventCategory> _categories;

  static const _emojis = [
    '💑',
    '🤗',
    '✈️',
    '📞',
    '🎂',
    '💍',
    '🍽️',
    '🎬',
    '🎉',
    '🏖️',
    '🎄',
    '🎓',
    '🏠',
    '❤️',
    '🎁',
    '📅',
  ];

  /// Best friends get no couple and no ring.
  List<String> get _emojisForUs => ref.read(pairModeProvider) == PairMode.friends
      ? [
          for (final e in _emojis)
            switch (e) {
              '💑' => '👯',
              '💍' => '🏆',
              _ => e,
            },
        ]
      : _emojis;

  /// Reminder presets, in minutes before the moment.
  static const _remindPresets = [0, 5, 15, 30, 60, 120, 1440, 2880, 4320, 10080];

  /// All-day events are reminded by the daily job, so whole days only.
  static const _dayPresets = [0, 1440, 2880, 4320, 10080];

  bool get _isAllDay => _allDay || _endDate != null;

  /// All-day reminders round down to whole days, unless a clock time was picked.
  int get _effectiveRemind =>
      _isAllDay && !_remindClock ? (_remind ~/ Countdown.minutesPerDay) * Countdown.minutesPerDay : _remind;

  /// All-day, reminded at a picked time rather than in the morning.
  bool get _atClock => _isAllDay && _remindClock && _remind % Countdown.minutesPerDay != 0;
  static const _customRemind = -1;

  /// [_moment] in the year it next happens (a birthday saved as 1995).
  DateTime get _nextMoment {
    final m = _moment;
    if (!_yearly) return m;
    final now = DateTime.now();
    var next = m;
    for (var y = now.year - 1; !next.isAfter(now); y++) {
      next = DateTime(y, m.month, m.day, m.hour, m.minute);
    }
    return next;
  }

  DateTime get _moment => _isAllDay
      ? DateTime(_date.year, _date.month, _date.day)
      : DateTime(_date.year, _date.month, _date.day, _time.hour, _time.minute);

  /// A one-off event has to be in the future when it's new.
  bool get _inPast {
    if (_yearly || _existing != null) return false;
    final last = _endDate ?? _moment;
    final end = _isAllDay ? DateTime(last.year, last.month, last.day, 23, 59) : last;
    return end.isBefore(DateTime.now());
  }

  @override
  void initState() {
    super.initState();
    final list = ref.read(eventsProvider).value ?? const <Countdown>[];
    _existing = list.where((c) => c.id == widget.eventId).firstOrNull;
    final e = _existing;
    final now = DateTime.now();
    _date = widget.initialDate ?? DateTime(now.year, now.month, now.day + 1);
    if (e != null) {
      _title.text = e.title;
      _note.text = e.note;
      _place.text = e.place;
      _date = e.date;
      _endDate = e.endDate;
      _allDay = !e.hasTime;
      if (e.hasTime) _time = TimeOfDay.fromDateTime(e.date);
      _category = e.category;
      _emoji = e.emoji;
      _yearly = e.repeatsYearly;
      _countdown = e.showAsCountdown;
      _virtual = e.isVirtual;
      _remind = e.remindMinutesBefore;
      _remindClock = e.remindsAtClock;
      _alarm = e.alarm;
      // Its saved reminder was chosen: changing the category keeps it.
      _remindPicked = true;
      _more = e.note.isNotEmpty || (e.place.isNotEmpty && _category != EventCategory.date);
    } else {
      _category = widget.category ?? EventCategory.other;
      _emoji = widget.emoji ?? _category.emojiFor(ref.read(pairModeProvider));
      _title.text = widget.title ?? '';
      _virtual = widget.isVirtual ?? false;
      _applyCategoryDefaults(_category, keepEmoji: widget.emoji != null);
      _stillToCome();
    }
    _categories = [_category, ...EventCategory.values.where((c) => c != _category)];
    _initial = _snapshot;
  }

  /// Something new for today, in the evening: a time that's still to come.
  void _stillToCome() {
    final now = DateTime.now();
    if (_isAllDay || !_inPast || !DateUtils.isSameDay(_date, now)) return;
    final time = firstTimeFor(_date, now, evening: _time);
    if (time == null) {
      _allDay = true;
    } else {
      _time = time;
    }
  }

  /// What's on the form, to tell whether anything changed since it opened.
  String get _snapshot => [
    _title.text.trim(),
    _note.text.trim(),
    _place.text.trim(),
    _date,
    _endDate,
    _time,
    _allDay,
    _category,
    _emoji,
    _yearly,
    _countdown,
    _virtual,
    _remind,
    _remindClock,
    _alarm,
  ].join('|');
  late String _initial;
  bool get _dirty => !_busy && _snapshot != _initial;

  void _applyCategoryDefaults(EventCategory c, {bool keepEmoji = false}) {
    _category = c;
    if (!keepEmoji) _emoji = c.emojiFor(ref.read(pairModeProvider));
    // A reminder picked by hand (a custom one too) stays as it is.
    final keepRemind = _remindPicked;
    switch (c) {
      case EventCategory.birthday || EventCategory.anniversary:
        _yearly = true;
        _allDay = true;
        _countdown = true;
        if (!keepRemind) _remind = Countdown.minutesPerDay;
      case EventCategory.trip:
        _allDay = true;
        _countdown = true;
        if (!keepRemind) _remind = Countdown.minutesPerDay;
      case EventCategory.date || EventCategory.meetup || EventCategory.call:
        _allDay = false;
        if (!keepRemind) _remind = 60;
      case EventCategory.other:
        break;
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _titleFocus.dispose();
    _note.dispose();
    _place.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _busy = true);
    final e = _existing;
    // A rated date moved to a day still to come is being planned again: it
    // isn't done (that kept its alarm off). Hearts stay: each person's own.
    final again = e != null && e.done && _moment.isAfter(DateTime.now());
    final ok = await runAction(
      context,
      () => ref
          .read(backendProvider)
          .saveCountdown(
            Countdown(
              id: e?.id ?? '',
              title: _title.text.trim(),
              date: _moment,
              hasTime: !_isAllDay,
              emoji: _emoji,
              repeatsYearly: _yearly,
              remindMinutesBefore: _effectiveRemind,
              createdBy: e?.createdBy ?? '',
              category: _category,
              endDate: _endDate,
              note: _note.text.trim(),
              place: _place.text.trim(),
              isVirtual: _category == EventCategory.date && _virtual,
              showAsCountdown: _countdown,
              done: !again && (e?.done ?? false),
              ratings: e?.ratings ?? const {},
              alarm: _alarm,
            ),
          ),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (!ok) return;
    await askForEventPopups(context, ref, alarm: _alarm);
    if (mounted) context.pop();
  }

  /// "Remind us" choices as a small grid of times, then "Custom".
  Future<void> _pickRemind(List<int> values, int current) async {
    // Not one of the presets: it was set with "Custom".
    final custom = !values.contains(current);
    final l10n = context.l10n;
    (String, String) parts(int m) => switch (m) {
      < 60 => (l10n.digits(m), l10n.unitMin),
      < Countdown.minutesPerDay => (l10n.digits(m ~/ 60), l10n.unitHours(m ~/ 60)),
      _ when m % (7 * Countdown.minutesPerDay) == 0 => (
        l10n.digits(m ~/ (7 * Countdown.minutesPerDay)),
        l10n.unitWeeks(m ~/ (7 * Countdown.minutesPerDay)),
      ),
      _ => (l10n.digits(m ~/ Countdown.minutesPerDay), l10n.unitDays(m ~/ Countdown.minutesPerDay)),
    };
    final again = _isAllDay ? l10n.remindOnDayIn : l10n.remindAtTimeIn;
    final picked = await showSoftSheet<int>(
      context,
      header: SoftSheetHeader(
        icon: const AppIcon(AppIcons.notifications),
        title: context.l10n.remindTitle,
        subtitle: custom
            ? l10n.remindNow(_remindText(l10n, current, hasTime: !_isAllDay), again)
            : l10n.remindBoth(again),
      ),
      children: [
        Builder(
          builder: (ctx) => SoftPickGrid(
            columns: values.length > 6 ? 4 : 3,
            picks: [
              for (final m in values)
                SoftPick(
                  icon: m == 0 ? AppIcons.notificationsActive : null,
                  number: m == 0 ? null : parts(m).$1,
                  label: m == 0 ? (_isAllDay ? context.l10n.remindOnDay : context.l10n.remindAtTime) : parts(m).$2,
                  spoken: _remindText(l10n, m, hasTime: !_isAllDay),
                  selected: m == current,
                  onTap: () => Navigator.pop(ctx, m),
                ),
              SoftPick(
                icon: AppIcons.tune,
                label: context.l10n.remindCustom,
                selected: custom,
                onTap: () => Navigator.pop(ctx, _customRemind),
              ),
            ],
          ),
        ),
      ],
    );
    if (picked == null || !mounted) return;
    if (picked == _customRemind) {
      await _pickCustomRemind();
    } else {
      setState(() {
        _remind = picked;
        _remindClock = false;
        _remindPicked = true;
      });
    }
  }

  /// Turned all-day with a reminder in minutes or hours: it now goes by
  /// whole days, so say what it became instead of changing it quietly.
  void _sayWholeDays() {
    if (_remindClock || _remind % Countdown.minutesPerDay == 0) return;
    showHint(context, context.l10n.remindWholeDays(_remindText(context.l10n, _effectiveRemind, hasTime: false)));
  }

  Future<void> _pickCustomRemind() async {
    final picked = await showDialog<({int minutes, bool clock})>(
      context: context,
      builder: (_) => _CustomRemindDialog(initialMinutes: _effectiveRemind, daysOnly: _isAllDay, eventAt: _nextMoment),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _remind = picked.minutes;
      _remindClock = picked.clock;
      _remindPicked = true;
    });
  }

  /// Day and time in one sheet.
  Future<void> _pickWhen() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final now = DateTime.now();
    final wasAllDay = _isAllDay;
    final picked = await showWhenSheet(
      context,
      initial: (date: _date, end: _endDate, time: _time, allDay: _isAllDay),
      // Something new that happens once is still to come.
      firstDate: _existing == null && !_yearly ? now : DateTime(1900),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _date = picked.date;
      _endDate = picked.end;
      _time = picked.time;
      _allDay = picked.allDay;
    });
    if (_isAllDay && !wasAllDay) _sayWholeDays();
  }

  Future<void> _pickEmoji() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final picked = await showSoftSheet<String>(
      context,
      header: SoftSheetHeader(
        icon: Text(_emoji, style: const TextStyle(fontSize: 24)),
        title: context.l10n.calPickEmoji,
        subtitle: context.l10n.calPickEmojiHint,
      ),
      children: [
        Builder(
          builder: (ctx) => Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final e in _emojisForUs)
                Semantics(
                  button: true,
                  selected: _emoji == e,
                  child: Material(
                    color: _emoji == e ? SoftTone.violet.fill(ctx) : ctx.cc.card,
                    shape: CircleBorder(
                      side: BorderSide(color: _emoji == e ? ctx.cs.primary : Colors.transparent, width: 2),
                    ),
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => Navigator.pop(ctx, e),
                      child: SizedBox.square(
                        dimension: 56,
                        child: Center(
                          child: Text(e, textScaler: TextScaler.noScaling, style: const TextStyle(fontSize: 26)),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
    if (picked != null && mounted) setState(() => _emoji = picked);
  }

  Future<void> _delete() async {
    if (await _deleteEvent(context, ref, _existing!) && mounted) context.pop();
  }

  /// Pink card on the header edge: the emoji and the name (Figma "add event
  /// calendar").
  Widget _nameCard(String hint) => Container(
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      gradient: const LinearGradient(colors: [Color(0xFFFF8CC6), Color(0xFFFFA9D3)]),
      borderRadius: BorderRadius.circular(28),
      boxShadow: const [BoxShadow(color: Color(0x66FF5C9E), blurRadius: 30, offset: Offset(0, 18), spreadRadius: -12)],
    ),
    child: Stack(
      children: [
        // Peeks over the name field.
        PositionedDirectional(
          end: 14,
          top: 6,
          child: Image.asset('assets/home/progress_mascot.png', width: 76, height: 84, matchTextDirection: true),
        ),
        Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                constraints: const BoxConstraints(minHeight: 44),
                padding: const EdgeInsetsDirectional.only(start: 4, end: 88),
                alignment: AlignmentDirectional.centerStart,
                child: Text(context.l10n.calPlanWhat, style: context.tt.titleMedium?.copyWith(color: Brand.ink)),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Tooltip(
                    message: context.l10n.calChangeEmoji,
                    child: Material(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: _pickEmoji,
                        child: SizedBox.square(
                          dimension: 50,
                          child: Center(
                            child: Text(_emoji, textScaler: TextScaler.noScaling, style: const TextStyle(fontSize: 24)),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: _nameField(hint)),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _nameField(String hint) {
    OutlineInputBorder edge([BorderSide side = BorderSide.none]) =>
        OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: side);
    return TextField(
      controller: _title,
      focusNode: _titleFocus,
      maxLength: Countdown.maxTitle,
      textCapitalization: TextCapitalization.sentences,
      style: context.tt.bodyLarge?.copyWith(color: Brand.ink, fontWeight: FontWeight.w700),
      decoration: InputDecoration(
        hintText: hint,
        hintMaxLines: 3,
        hintStyle: context.tt.bodyLarge?.copyWith(
          color: Brand.ink.withValues(alpha: 0.55),
          fontWeight: FontWeight.w600,
        ),
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        counterText: '',
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        border: edge(),
        enabledBorder: edge(),
        focusedBorder: edge(const BorderSide(color: Brand.royal, width: 1.6)),
        suffixIcon: Padding(
          padding: const EdgeInsetsDirectional.only(end: 14),
          child: Text(
            '${context.l10n.digits(_title.text.length)}/${context.l10n.digits(Countdown.maxTitle)}',
            style: context.tt.labelSmall?.copyWith(
              color: Brand.ink.withValues(alpha: 0.6),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        suffixIconConstraints: const BoxConstraints(minWidth: 20),
      ),
      onChanged: (_) => setState(() {}),
    );
  }

  /// A row of the form: tinted icon, what it is, what's chosen, and an arrow.
  Widget _choiceRow({
    required IconData icon,
    required SoftTone tone,
    required String title,
    required String value,
    required VoidCallback onTap,
    IconData arrow = AppIcons.chevronRight,
    bool open = false,
    String? error,
  }) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 14, 12),
      child: Row(
        children: [
          IconTile(icon: icon, tone: tone, size: 42, filled: true),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 1),
                Text(value, style: context.tt.bodyMedium?.copyWith(color: context.cc.muted)),
                if (error != null)
                  Text(
                    error,
                    style: context.tt.bodySmall?.copyWith(color: context.cs.error, fontWeight: FontWeight.w700),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          RotatedBox(
            quarterTurns: open ? 2 : 0,
            child: AppIcon(arrow, color: context.cs.primary),
          ),
        ],
      ),
    ),
  );

  /// Where it is, or its call link.
  Widget _placeField() {
    final online = _virtual && _category == EventCategory.date;
    return _FieldCard(
      controller: _place,
      maxLength: Countdown.maxPlace,
      icon: online ? AppIcons.link : AppIcons.place,
      hint: online ? context.l10n.calPlaceOnline : context.l10n.calPlace,
      onChanged: () => setState(() {}),
    );
  }

  /// What's set under "More options", so it needn't be opened to know.
  String get _moreSummary {
    final date = _category == EventCategory.date;
    final set = [
      if (!date && _place.text.trim().isNotEmpty) _place.text.trim(),
      if (_note.text.trim().isNotEmpty) context.l10n.calSetNotes,
      if (_yearly) context.l10n.calSetYearly,
      if (_countdown) context.l10n.calSetCountdown,
    ];
    if (set.isNotEmpty) return set.join(' · ');
    return date ? context.l10n.calMoreDate : context.l10n.calMoreAll;
  }

  void _add() {
    if (_title.text.trim().isEmpty) {
      showHint(context, context.l10n.calNameFirst);
      _titleFocus.requestFocus();
    } else if (_inPast) {
      unawaited(_pickWhen());
    } else {
      unawaited(_save());
    }
  }

  @override
  Widget build(BuildContext context) {
    final presets = _isAllDay ? _dayPresets : _remindPresets;
    final remind = _effectiveRemind;
    final plus = ref.watch(isPlusProvider);
    final countdownsUsed = (ref.watch(countdownsProvider).value ?? const <Countdown>[]).length;
    final countdownLocked =
        !plus && !_countdown && !(_existing?.showAsCountdown ?? false) && countdownsUsed >= FreeLimits.countdowns;
    final editing = _existing != null;
    final mode = ref.watch(pairModeProvider);
    // Opened before it was known whether you're best friends: their emoji.
    ref.listen(pairModeProvider, (before, after) {
      if (before == null || _emoji != _category.emojiFor(before)) return;
      final untouched = !_dirty;
      setState(() => _emoji = _category.emojiFor(after));
      if (untouched) _initial = _snapshot;
    });

    final dark = Theme.of(context).brightness == Brightness.dark;
    final hint = switch (_category) {
      EventCategory.date => context.l10n.calHintDate,
      EventCategory.trip => context.l10n.calHintTrip,
      EventCategory.call => context.l10n.calHintCall,
      EventCategory.birthday => context.l10n.calHintBirthday,
      _ => context.l10n.calHintOther,
    };
    final theirs = _isAllDay
        ? null
        : partnerTimeAt(
            _moment,
            ref.watch(partnerProvider).value,
            context.l10n.partnerName(ref.watch(partnerNameProvider)),
            context.l10n,
          );
    final l10n = context.l10n;
    final remindText = _remindText(l10n, remind, hasTime: !_isAllDay);
    final remindIn = _remindText(l10n, remind, hasTime: !_isAllDay, inside: true);
    final atOnce = _isAllDay ? l10n.remindOnDayIn : l10n.remindAtTimeIn;
    final allDayClock = _allDayClock(l10n);

    return DiscardGuard(
      isDirty: () => _dirty,
      what: DiscardWhat.changes,
      child: Scaffold(
        // Always in reach, above the keyboard too; toasts show over it.
        bottomNavigationBar: Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: PillButton(
                label: editing ? context.l10n.profileSave : context.l10n.calAddOurs,
                loading: _busy,
                glow: !dark,
                onPressed: _add,
              ),
            ),
          ),
        ),
        body: ClockFade(
          child: ListView(
            padding: const EdgeInsets.only(bottom: Space.l),
            children: [
              VioletPageHeader(
                title: editing
                    ? context.l10n.commonEdit
                    : _category == EventCategory.date
                    ? context.l10n.calPlanA(mode == PairMode.friends ? 'hangout' : 'date')
                    : context.l10n.calAdd,
                actions: [
                  if (editing)
                    IconButton(
                      tooltip: context.l10n.chatDelete,
                      color: Colors.white,
                      icon: const AppIcon(AppIcons.delete),
                      onPressed: _delete,
                    ),
                ],
                child: _nameCard(hint),
              ),
              // What kind: one line to swipe, the one it opened with first.
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                clipBehavior: Clip.none,
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
                child: Row(
                  children: [
                    for (final (i, c) in _categories.indexed) ...[
                      if (i > 0) const SizedBox(width: 8),
                      _ChoicePill(
                        leading: Text(c.emojiFor(mode), style: const TextStyle(fontSize: 15)),
                        label: c.labelIn(context.l10n, mode),
                        selected: _category == c,
                        onTap: () {
                          final wasAllDay = _isAllDay;
                          setState(() {
                            _applyCategoryDefaults(c);
                            _stillToCome();
                          });
                          // Birthdays, anniversaries and trips are all-day.
                          if (_isAllDay && !wasAllDay) _sayWholeDays();
                        },
                      ),
                    ],
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _SoftCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _choiceRow(
                            icon: AppIcons.calendarToday,
                            tone: SoftTone.pink,
                            title: _endDate == null
                                ? dayLabel(_date, l10n: l10n)
                                : rangeLabel(_date, _endDate!, l10n: l10n),
                            value: _endDate != null
                                ? context.l10n.commonDays(daysCovered(_date, _endDate!))
                                : _allDay
                                ? context.l10n.calAllDay
                                : timeOfDayText(_time, context.l10n),
                            error: _inPast ? context.l10n.calPassed : null,
                            onTap: _pickWhen,
                          ),
                          if (theirs != null)
                            Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(68, 0, 16, 12),
                              child: Text(
                                context.l10n.calTheirsNote(theirs),
                                style: context.tt.bodySmall?.copyWith(
                                  color: context.cs.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (_category == EventCategory.date) ...[
                      Row(
                        children: [
                          Expanded(
                            child: _ChoicePill(
                              leading: const AppIcon(AppIcons.favoriteFilled, size: 17),
                              label: context.l10n.calInPerson,
                              selected: !_virtual,
                              expand: true,
                              onTap: () => setState(() => _virtual = false),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _ChoicePill(
                              leading: const AppIcon(AppIcons.videocam, size: 18),
                              label: context.l10n.calOnline,
                              selected: _virtual,
                              expand: true,
                              onTap: () => setState(() => _virtual = true),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _placeField(),
                      const SizedBox(height: 12),
                    ],
                    _SoftCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          _choiceRow(
                            icon: AppIcons.notifications,
                            tone: SoftTone.yellow,
                            title: context.l10n.calRemindUs,
                            value: remindText,
                            onTap: () => _pickRemind(presets, remind),
                          ),
                          const _Hairline(),
                          _ToggleRow(
                            title: context.l10n.calAlarm,
                            subtitle: context.l10n.calAlarmHint,
                            value: _alarm,
                            onChanged: (v) {
                              setState(() => _alarm = v);
                              if (v) unawaited(EventAlarms.requestPermissions());
                            },
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(4, 10, 4, 14),
                      child: Text(
                        [
                          if (_alarm)
                            l10n.calRings(
                              _isAllDay && (remind == 0 || !_atClock)
                                  ? l10n.remindWhenAt(remindIn, allDayClock)
                                  : remindIn,
                            )
                          else if (remind == 0)
                            l10n.calNotified(atOnce)
                          else
                            l10n.calNotifiedTwice(remindIn, atOnce),
                          // An alarm at that very moment opens instead, with its sound.
                          if (!_alarm || remind != 0)
                            if (_isAllDay) l10n.calOpensDay(allDayClock) else l10n.calOpensTime,
                        ].join(' '),
                        style: context.tt.bodySmall?.copyWith(color: context.cc.muted, height: 1.4),
                      ),
                    ),
                    _SoftCard(
                      padding: EdgeInsets.zero,
                      child: Column(
                        children: [
                          Semantics(
                            expanded: _more,
                            child: _choiceRow(
                              icon: AppIcons.tune,
                              tone: SoftTone.violet,
                              title: context.l10n.calMore,
                              value: _moreSummary,
                              arrow: AppIcons.expandMore,
                              open: _more,
                              onTap: () => setState(() => _more = !_more),
                            ),
                          ),
                          if (_more) ...[
                            const _Hairline(),
                            _ToggleRow(
                              title: context.l10n.calRepeats,
                              subtitle: context.l10n.calRepeatsHint,
                              value: _yearly,
                              onChanged: (v) => setState(() => _yearly = v),
                            ),
                            const _Hairline(),
                            _ToggleRow(
                              title: context.l10n.calShowCountdown,
                              subtitle: countdownLocked
                                  ? context.l10n.calCountdownFree(FreeLimits.countdowns)
                                  : context.l10n.calCountdownHint,
                              value: _countdown,
                              onChanged: (v) {
                                if (v && countdownLocked) {
                                  context.push('/paywall?from=countdowns').ignore();
                                  return;
                                }
                                setState(() => _countdown = v);
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (_more) ...[
                      if (_category != EventCategory.date) ...[const SizedBox(height: 12), _placeField()],
                      const SizedBox(height: 12),
                      _FieldCard(
                        controller: _note,
                        maxLength: Countdown.maxNote,
                        icon: AppIcons.notes,
                        hint: context.l10n.calNotesHint,
                        multiline: true,
                        onChanged: () => setState(() {}),
                      ),
                    ],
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

/// White pill choice with a leading emoji or icon; solid violet when chosen.
class _ChoicePill extends StatelessWidget {
  const _ChoicePill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.leading,
    this.expand = false,
  });

  final Widget? leading;
  final String label;
  final bool selected;
  final bool expand;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final fg = selected ? Colors.white : context.cs.onSurface;
    return Semantics(
      button: true,
      selected: selected,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          boxShadow: dark || selected ? null : softCardShadow,
        ),
        child: Material(
          color: selected ? Brand.royal : context.cc.card,
          shape: const StadiumBorder(),
          child: InkWell(
            customBorder: const StadiumBorder(),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (leading case final l?) ...[
                    IconTheme.merge(
                      data: IconThemeData(color: fg),
                      child: l,
                    ),
                    const SizedBox(width: 6),
                  ],
                  // Smaller rather than cut, sharing a row with big text.
                  Flexible(
                    flex: expand ? 1 : 0,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        label,
                        style: context.tt.labelLarge?.copyWith(color: fg, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// White rounded card with a soft shadow.
class _SoftCard extends StatelessWidget {
  const _SoftCard({required this.child, this.padding = const EdgeInsets.all(14)});

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(22),
        boxShadow: dark ? null : softCardShadow,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

class _Hairline extends StatelessWidget {
  const _Hairline();

  @override
  Widget build(BuildContext context) =>
      Divider(height: 1, indent: 16, endIndent: 16, color: context.cs.outlineVariant.withValues(alpha: 0.5));
}

/// Title (+ muted line) with a lavender / violet switch on the right.
class _ToggleRow extends StatelessWidget {
  const _ToggleRow({required this.title, required this.value, required this.onChanged, this.subtitle});

  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onChanged == null ? null : () => onChanged!(!value),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 12, 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                  if (subtitle != null) Text(subtitle!, style: context.tt.bodySmall?.copyWith(color: context.cc.muted)),
                ],
              ),
            ),
            SoftSwitch(value: value, onChanged: onChanged),
          ],
        ),
      ),
    );
  }
}

/// White card text field with a violet leading icon and the count inside.
class _FieldCard extends StatelessWidget {
  const _FieldCard({
    required this.controller,
    required this.maxLength,
    required this.icon,
    required this.hint,
    required this.onChanged,
    this.multiline = false,
  });

  final TextEditingController controller;
  final int maxLength;
  final IconData icon;
  final String hint;
  final bool multiline;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    const none = OutlineInputBorder(borderSide: BorderSide.none);
    return Container(
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(22),
        boxShadow: dark ? null : softCardShadow,
      ),
      child: TextField(
        controller: controller,
        maxLength: maxLength,
        minLines: 1,
        maxLines: multiline ? 4 : 1,
        textCapitalization: multiline ? TextCapitalization.sentences : TextCapitalization.none,
        style: context.tt.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
        onChanged: (_) => onChanged(),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: context.tt.bodyLarge?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w600),
          counterText: '',
          border: none,
          enabledBorder: none,
          focusedBorder: none,
          filled: false,
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
          prefixIcon: AppIcon(icon, color: context.cs.primary, size: 22),
          suffixIcon: Padding(
            padding: const EdgeInsetsDirectional.only(end: 16),
            child: Text(
              '${context.l10n.digits(controller.text.length)}/${context.l10n.digits(maxLength)}',
              style: context.tt.labelSmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w700),
            ),
          ),
          suffixIconConstraints: const BoxConstraints(minWidth: 20),
        ),
      ),
    );
  }
}

/// "Remind us 45 minutes / 6 hours / 10 days before".
class _CustomRemindDialog extends StatefulWidget {
  const _CustomRemindDialog({required this.initialMinutes, required this.eventAt, this.daysOnly = false});

  final int initialMinutes;

  /// The event's moment (its day for all-day ones): a picked date and time
  /// becomes "this long before" it.
  final DateTime eventAt;

  /// All-day events: an amount in whole days (sent in the morning), or a
  /// day before it and a clock time.
  final bool daysOnly;

  @override
  State<_CustomRemindDialog> createState() => _CustomRemindDialogState();
}

class _CustomRemindDialogState extends State<_CustomRemindDialog> {
  static const _units = {'minutes': 1, 'hours': 60, 'days': Countdown.minutesPerDay};

  late final TextEditingController _amount;
  late String _unit;

  Map<String, int> get _choices => widget.daysOnly ? const {'days': Countdown.minutesPerDay} : _units;

  @override
  void initState() {
    super.initState();
    final m = widget.initialMinutes;
    if (widget.daysOnly) {
      _unit = 'days';
      final days = m ~/ Countdown.minutesPerDay;
      _amount = TextEditingController(text: '${days <= 0 ? 1 : days}');
    } else {
      _unit = m > 0 && m % Countdown.minutesPerDay == 0
          ? 'days'
          : m > 0 && m % 60 == 0
          ? 'hours'
          : 'minutes';
      final n = m <= 0 ? 30 : m ~/ _units[_unit]!;
      _amount = TextEditingController(text: '$n');
    }
    // Ready to type over (no deleting the old number first).
    _amount.selection = TextSelection(baseOffset: 0, extentOffset: _amount.text.length);
  }

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  String? _pickError;

  /// "Pick a date & time" instead of an amount: the reminder rings then.
  /// All-day events: a day before theirs (on the day itself they get
  /// "It's today") and a time.
  Future<void> _pickMoment() async {
    final now = DateTime.now();
    final at = widget.eventAt;
    final eventDay = DateTime(at.year, at.month, at.day);
    final last = widget.daysOnly ? DateTime(at.year, at.month, at.day - 1) : eventDay;
    final today = DateTime(now.year, now.month, now.day);
    if (last.isBefore(today)) {
      setState(() => _pickError = widget.daysOnly ? context.l10n.remindTooClose : context.l10n.remindPassed);
      return;
    }
    final initial = widget.daysOnly
        ? DateTime(at.year, at.month, at.day - 1, 20)
        : at.subtract(Duration(minutes: widget.initialMinutes > 0 ? widget.initialMinutes : 60));
    final day = await showDatePicker(
      context: context,
      firstDate: today,
      lastDate: last,
      initialDate: initial.isBefore(today)
          ? today
          : (initial.isAfter(last) ? last : DateTime(initial.year, initial.month, initial.day)),
      helpText: context.l10n.remindHelpOn,
    );
    if (day == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initial),
      helpText: context.l10n.remindHelpAt,
    );
    if (time == null || !mounted) return;
    final when = DateTime(day.year, day.month, day.day, time.hour, time.minute);
    final minutes = at.difference(when).inMinutes;
    final error = switch (minutes) {
      < 0 => context.l10n.remindErrBefore,
      > Countdown.maxRemindMinutes => context.l10n.remindErrMax,
      _ when !when.isAfter(now) => context.l10n.remindErrPassed,
      // Whole days go in the morning instead: midnight can't be told apart.
      _ when widget.daysOnly && minutes % Countdown.minutesPerDay == 0 => context.l10n.remindErrMidnight,
      _ => null,
    };
    if (error != null) {
      setState(() => _pickError = error);
      return;
    }
    Navigator.pop(context, (minutes: minutes, clock: widget.daysOnly));
  }

  int? get _minutes {
    final n = context.l10n.parseDigits(_amount.text.trim());
    if (n == null || n <= 0) return null;
    final m = n * _units[_unit]!;
    return m > Countdown.maxRemindMinutes ? null : m;
  }

  @override
  Widget build(BuildContext context) {
    final minutes = _minutes;
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 26, 22, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SoftSheetHeader(
              icon: const AppIcon(AppIcons.tune),
              tone: SoftTone.yellow,
              title: context.l10n.remindTitle,
              subtitle: widget.daysOnly ? context.l10n.remindAskDays : context.l10n.remindAskLong,
              centered: true,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _amount,
              autofocus: true,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: context.tt.headlineSmall?.copyWith(fontSize: 26),
              decoration: softFieldDecoration(context, hint: context.l10n.remindLongHint),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                for (final (i, u) in _choices.keys.indexed) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: _ChoicePill(
                      label: context.l10n.remindUnit(u),
                      selected: _unit == u,
                      expand: true,
                      onTap: () => setState(() => _unit = u),
                    ),
                  ),
                ],
              ],
            ),
            if (minutes == null && _amount.text.trim().isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                  context.l10n.remindMax,
                  textAlign: TextAlign.center,
                  style: context.tt.bodySmall?.copyWith(color: context.cs.error, fontWeight: FontWeight.w700),
                ),
              ),
            const SizedBox(height: 6),
            TextButton.icon(
              onPressed: _pickMoment,
              icon: const AppIcon(AppIcons.eventFilled, size: 20),
              label: Text(
                widget.daysOnly ? context.l10n.remindOrDay : context.l10n.remindOrDate,
                style: context.tt.labelLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            if (_pickError != null)
              Text(
                _pickError!,
                textAlign: TextAlign.center,
                style: context.tt.bodySmall?.copyWith(color: context.cs.error, fontWeight: FontWeight.w700),
              ),
            const SizedBox(height: 14),
            PillButton(
              label: context.l10n.commonSet,
              height: 52,
              onPressed: minutes == null ? null : () => Navigator.pop(context, (minutes: minutes, clock: false)),
            ),
            const SizedBox(height: 6),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                context.l10n.commonCancel,
                style: context.tt.labelLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
