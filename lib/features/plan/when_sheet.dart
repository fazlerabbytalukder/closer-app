import 'dart:math' as math;

import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:material_ui/material_ui.dart';

/// When something happens: at a time, all day, or over several days (with an end).
typedef EventWhen = ({DateTime date, DateTime? end, TimeOfDay time, bool allDay});

/// The time a new plan on [day] starts with: the evening, or the next full
/// hour once that has passed today. Null late at night: nothing is left of
/// the day to pick.
TimeOfDay? firstTimeFor(DateTime day, DateTime now, {TimeOfDay evening = const TimeOfDay(hour: 19, minute: 0)}) {
  if (!DateUtils.isSameDay(day, now)) return evening;
  if (DateTime(day.year, day.month, day.day, evening.hour, evening.minute).isAfter(now)) return evening;
  return now.hour >= 23 ? null : TimeOfDay(hour: now.hour + 1, minute: 0);
}

/// [time] on [day], or one still to come when it has passed today: as
/// [firstTimeFor], and late at night the next five minutes. In the day's last
/// minutes nothing is left, so it stays.
TimeOfDay timeStillToCome(DateTime day, DateTime now, TimeOfDay time) {
  final first = firstTimeFor(day, now, evening: time);
  if (first != null) return first;
  final minute = (now.minute ~/ 5 + 1) * 5;
  return minute < 60 ? TimeOfDay(hour: now.hour, minute: minute) : time;
}

/// "Tuesday 29 December", with the year when it isn't this one.
String dayLabel(DateTime d, {DateTime? now, AppLocalizations? l10n}) =>
    (l10n ?? englishL10n).date(d.year == (now ?? DateTime.now()).year ? 'EEEE d MMMM' : 'EEE d MMMM yyyy').format(d);

/// "29 Dec – 31 Dec", with the year when they don't end this one.
String rangeLabel(DateTime from, DateTime to, {DateTime? now, AppLocalizations? l10n}) {
  final words = l10n ?? englishL10n;
  final thisYear = to.year == (now ?? DateTime.now()).year;
  return '${words.date(from.year == to.year ? 'd MMM' : 'd MMM yyyy').format(from)} – '
      '${words.date(thisYear ? 'd MMM' : 'd MMM yyyy').format(to)}';
}

/// How many days it covers, both ends included.
int daysCovered(DateTime from, DateTime to) =>
    DateTime.utc(to.year, to.month, to.day).difference(DateTime.utc(from.year, from.month, from.day)).inDays + 1;

/// Day and time picked in one place. Null when it's closed without "Done".
Future<EventWhen?> showWhenSheet(BuildContext context, {required EventWhen initial, required DateTime firstDate}) =>
    showAppSheet<EventWhen>(
      context,
      // Up to the status bar on a short phone: day and time both in sight.
      maxHeight: _roomFor(context),
      builder: (_) => _WhenSheet(initial: initial, firstDate: DateUtils.dateOnly(firstDate)),
    );

double _roomFor(BuildContext context) {
  final screen = MediaQueryData.fromView(View.of(context));
  return screen.size.height - screen.padding.top - math.max(screen.padding.bottom, 10) - 12;
}

enum _Kind {
  time,
  day,
  days;

  String labelIn(AppLocalizations l10n) => switch (this) {
    time => l10n.whenTime,
    day => l10n.calAllDay,
    days => l10n.whenDays,
  };
}

class _WhenSheet extends StatefulWidget {
  const _WhenSheet({required this.initial, required this.firstDate});

  final EventWhen initial;
  final DateTime firstDate;

  @override
  State<_WhenSheet> createState() => _WhenSheetState();
}

class _WhenSheetState extends State<_WhenSheet> {
  late DateTime _date;
  late DateTime _end;
  late TimeOfDay _time = widget.initial.time;
  late _Kind _kind = widget.initial.end != null
      ? _Kind.days
      : widget.initial.allDay
      ? _Kind.day
      : _Kind.time;

  /// Several days: the calendar picks the last day, not the first.
  bool _pickingEnd = false;

  @override
  void initState() {
    super.initState();
    final date = DateUtils.dateOnly(widget.initial.date);
    _date = date.isBefore(widget.firstDate) ? widget.firstDate : date;
    final end = widget.initial.end;
    _end = end == null || end.isBefore(_date) ? DateUtils.addDaysToDate(_date, 2) : DateUtils.dateOnly(end);
  }

  void _pick(DateTime day) => setState(() {
    if (_kind == _Kind.days && _pickingEnd) {
      _end = day;
      return;
    }
    // The trip moves with its first day.
    final length = daysCovered(_date, _end) - 1;
    _date = day;
    _end = DateUtils.addDaysToDate(day, length);
    if (_kind == _Kind.days) _pickingEnd = true;
  });

  @override
  Widget build(BuildContext context) {
    final days = _kind == _Kind.days;
    final end = days && _pickingEnd;
    final now = DateTime.now();
    final first = end ? _date : widget.firstDate;
    final last = end ? DateUtils.addDaysToDate(_date, 365) : DateTime(now.year + 10, now.month, now.day);
    final shown = end ? _end : _date;
    final timed = _kind == _Kind.time;
    final above = [
      SoftSheetHeader(
        icon: const AppIcon(AppIcons.calendarToday),
        title: context.l10n.whenTitle,
        subtitle: switch (_kind) {
          _Kind.time => '${dayLabel(_date, l10n: context.l10n)}, ${timeOfDayText(_time, context.l10n)}',
          _Kind.day => '${dayLabel(_date, l10n: context.l10n)}, ${context.l10n.calAllDayIn}',
          _Kind.days =>
            '${rangeLabel(_date, _end, l10n: context.l10n)}, ${context.l10n.commonDays(daysCovered(_date, _end))}',
        },
      ),
      const SizedBox(height: 10),
      _Choices(
        labels: [for (final k in _Kind.values) k.labelIn(context.l10n)],
        selected: _kind.index,
        onSelect: (i) => setState(() {
          final kind = _Kind.values[i];
          if (kind == _Kind.time && _kind != kind) _time = timeStillToCome(_date, DateTime.now(), _time);
          _kind = kind;
          _pickingEnd = false;
        }),
      ),
      if (days) ...[
        const SizedBox(height: 8),
        _Choices(
          labels: [
            context.l10n.whenFrom(context.l10n.date('d MMM').format(_date)),
            context.l10n.whenUntil(context.l10n.date('d MMM').format(_end)),
          ],
          selected: end ? 1 : 0,
          onSelect: (i) => setState(() => _pickingEnd = i == 1),
        ),
      ],
      const SizedBox(height: 4),
    ];
    final calendar = _Card(
      child: CalendarDatePicker(
        // It only reads its day once: a new one for each end.
        key: ValueKey((end, first)),
        initialDate: shown.isAfter(last) ? last : shown,
        firstDate: first,
        lastDate: shown.isAfter(last) ? shown : last,
        onDateChanged: _pick,
      ),
    );
    final scaler = MediaQuery.textScalerOf(context);
    // The calendar's month line, then the weekdays and six weeks. Its rows
    // take the height they are given.
    double calendarHeight(double row) => 52 + 7 * row;
    final leastRow = math.max(24, scaler.scale(14) + 8).toDouble();
    final bestRow = math.max(40, leastRow).toDouble();
    final choices = scaler.scale(14) * 1.45 + 30;
    final around =
        math.max(38, scaler.scale(18) * 1.15 + scaler.scale(13) * 1.5 + 2) +
        10 +
        choices * (days ? 2 : 1) +
        (days ? 8 : 0) +
        4;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: LayoutBuilder(
          builder: (context, box) {
            final room = box.maxHeight - around - 10 - 52;
            Widget wheels(double rows) => _Card(
              child: TimeWheels(time: _time, rows: rows, onChanged: (t) => setState(() => _time = t)),
            );
            // Three rows of the wheels when there is room, a bit less if not.
            final rows = room - TimeWheels.heightOf(context, 3) >= calendarHeight(34) ? 3.0 : 2.3;
            final fits = room - (timed ? TimeWheels.heightOf(context, rows) : 0) >= calendarHeight(leastRow);
            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // All in sight: the calendar takes what the rest leaves.
                if (fits) ...[
                  ...above,
                  Flexible(
                    child: SizedBox(height: calendarHeight(bestRow), child: calendar),
                  ),
                  if (timed) wheels(rows),
                ] else
                  // Very big text on a small phone.
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [...above, calendar, if (timed) wheels(3)],
                      ),
                    ),
                  ),
                const SizedBox(height: 10),
                PillButton(
                  label: context.l10n.commonDone,
                  height: 52,
                  onPressed: () => Navigator.pop(context, (
                    date: _date,
                    end: days ? _end : null,
                    time: _time,
                    allDay: _kind != _Kind.time,
                  )),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Material(
    color: context.cc.card,
    borderRadius: BorderRadius.circular(22),
    clipBehavior: Clip.antiAlias,
    child: child,
  );
}

/// One pill track with a violet pill on the chosen part.
class _Choices extends StatelessWidget {
  const _Choices({required this.labels, required this.selected, required this.onSelect});

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) => Material(
    color: SoftTone.violet.fill(context),
    shape: const StadiumBorder(),
    child: Padding(
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          for (final (i, label) in labels.indexed)
            Expanded(
              child: Semantics(
                button: true,
                selected: i == selected,
                child: Material(
                  color: i == selected ? Brand.royal : Colors.transparent,
                  shape: const StadiumBorder(),
                  child: InkWell(
                    customBorder: const StadiumBorder(),
                    onTap: () => onSelect(i),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 11),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          label,
                          style: context.tt.labelLarge?.copyWith(
                            color: i == selected ? Colors.white : context.cs.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}

/// Hours and minutes to roll, with AM / PM beside them (none on a phone set
/// to 24-hour time).
class TimeWheels extends StatefulWidget {
  const TimeWheels({required this.time, required this.onChanged, super.key, this.rows = 3});

  final TimeOfDay time;
  final ValueChanged<TimeOfDay> onChanged;

  /// How many rows of numbers are in sight.
  final double rows;

  static double _extent(BuildContext context) => MediaQuery.textScalerOf(context).scale(22) + 18;

  static double heightOf(BuildContext context, double rows) => _extent(context) * rows;

  @override
  State<TimeWheels> createState() => _TimeWheelsState();
}

class _TimeWheelsState extends State<TimeWheels> {
  late final bool _h24 = MediaQuery.alwaysUse24HourFormatOf(context);
  late final _hours = FixedExtentScrollController(initialItem: widget.time.hour % (_h24 ? 24 : 12));
  late final _minutes = FixedExtentScrollController(initialItem: widget.time.minute);

  /// How many times the 12 hours have gone round.
  int _turn = 0;

  void _hourChanged(int i) {
    if (_h24) return widget.onChanged(widget.time.replacing(hour: i));
    // Rolled past 11: morning becomes evening, and back.
    final turn = (_hours.selectedItem / 12).floor();
    final pm = (widget.time.hour >= 12) ^ (turn - _turn).isOdd;
    _turn = turn;
    widget.onChanged(widget.time.replacing(hour: pm ? i + 12 : i));
  }

  @override
  void dispose() {
    _hours.dispose();
    _minutes.dispose();
    super.dispose();
  }

  Widget _wheel({
    required String name,
    required FixedExtentScrollController controller,
    required int count,
    required int value,
    required String Function(int) text,
    required ValueChanged<int> onChanged,
    required double extent,
  }) {
    void step(int by) => controller.animateToItem(
      controller.selectedItem + by,
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOut,
    );
    return SizedBox(
      width: extent * 1.7,
      child: Semantics(
        label: name,
        value: text(value),
        increasedValue: text((value + 1) % count),
        decreasedValue: text((value - 1) % count),
        onIncrease: () => step(1),
        onDecrease: () => step(-1),
        excludeSemantics: true,
        child: ListWheelScrollView.useDelegate(
          controller: controller,
          itemExtent: extent,
          physics: const FixedExtentScrollPhysics(),
          diameterRatio: 1.6,
          onSelectedItemChanged: onChanged,
          childDelegate: ListWheelChildLoopingListDelegate(
            children: [
              for (var i = 0; i < count; i++)
                Center(
                  child: Text(
                    text(i),
                    style: context.tt.titleLarge?.copyWith(
                      color: i == value ? context.cs.primary : context.cc.muted.withValues(alpha: 0.6),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.time;
    final extent = TimeWheels._extent(context);
    final pm = t.hour >= 12;
    void half({required bool pm}) => widget.onChanged(t.replacing(hour: t.hour % 12 + (pm ? 12 : 0)));
    return SizedBox(
      height: extent * widget.rows,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            height: extent,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(color: SoftTone.violet.fill(context), borderRadius: BorderRadius.circular(16)),
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(
              height: extent * widget.rows,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _wheel(
                    name: context.l10n.whenHour,
                    controller: _hours,
                    count: _h24 ? 24 : 12,
                    value: t.hour % (_h24 ? 24 : 12),
                    text: (i) => _h24 ? context.l10n.twoDigits(i) : context.l10n.digits(i == 0 ? 12 : i),
                    onChanged: _hourChanged,
                    extent: extent,
                  ),
                  Text(':', style: context.tt.titleLarge?.copyWith(color: context.cs.primary)),
                  _wheel(
                    name: context.l10n.whenMinute,
                    controller: _minutes,
                    count: 60,
                    value: t.minute,
                    text: (i) => context.l10n.twoDigits(i),
                    onChanged: (i) => widget.onChanged(widget.time.replacing(minute: i)),
                    extent: extent,
                  ),
                  if (!_h24) ...[
                    const SizedBox(width: 8),
                    SizedBox(
                      width: extent * 3.2,
                      child: _Choices(
                        labels: const ['AM', 'PM'],
                        selected: pm ? 1 : 0,
                        onSelect: (i) => half(pm: i == 1),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
