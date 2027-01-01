import 'dart:math' as math;

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/love/love_widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Stored moments plus a few the app knows about (the day you paired, your
/// anniversary, the first photo), oldest first.
final _allMomentsProvider = Provider<List<TimelineEntry>>((ref) {
  final pair = ref.watch(pairProvider).value;
  final stored = ref.watch(timelineProvider).value ?? const <TimelineEntry>[];
  final couple = pair?.mode != PairMode.friends;
  final auto = <TimelineEntry>[
    if (pair?.anniversary case final a?)
      TimelineEntry(
        id: 'auto_anniversary',
        date: a,
        title: couple ? 'Together since this day' : 'Friends since this day',
        emoji: couple ? '💞' : '🤝',
        createdBy: '',
        auto: true,
      ),
    if (pair != null)
      TimelineEntry(
        id: 'auto_paired',
        date: pair.pairedAt,
        title: 'We connected on Duosy',
        emoji: '📲',
        createdBy: '',
        auto: true,
      ),
    if (ref.watch(firstItemProvider).value case final first?)
      () {
        return TimelineEntry(
          id: 'auto_first_item',
          date: first.createdAt,
          title:
              'Our first ${first.type == ItemType.note
                  ? 'note'
                  : first.type == ItemType.doodle
                  ? 'doodle'
                  : 'photo'} on Duosy',
          emoji: '📸',
          photoPath: first.type == ItemType.photo || first.type == ItemType.location ? first.thumbPath : null,
          createdBy: first.senderId,
          auto: true,
        );
      }(),
  ];
  return [...stored, ...auto]..sort((a, b) => a.date.compareTo(b.date));
});

class TimelineScreen extends ConsumerWidget {
  const TimelineScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final moments = ref.watch(_allMomentsProvider);
    final stored = moments.where((m) => !m.auto).length;
    final pair = ref.watch(pairProvider).value;
    final title = pair?.mode == PairMode.friends ? context.l10n.timeFriends : context.l10n.timeLove;
    if (!ref.watch(timelineProvider).hasValue || !ref.watch(itemsProvider).hasValue) {
      return SkeletonScaffold(title: title);
    }

    final bottomInset = MediaQuery.paddingOf(context).bottom;
    // Figma "timeline screen": light header, pink intro card with the mascot,
    // a pink rail of moments ending in a dotted "what's next" tail, and a
    // deep pink "Add a moment" pill in the bottom-right corner.
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              PlainPageHeader(title: title, titleSize: 22),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(20, 8, 20, bottomInset + 100),
                  children: [
                    if (stored == 0) ...[
                      _IntroCard(friends: pair?.mode == PairMode.friends),
                      const SizedBox(height: 14),
                    ],
                    for (final (i, m) in moments.indexed) ...[
                      if (i == 0 || moments[i - 1].date.year != m.date.year) _YearMarker(year: m.date.year),
                      _MomentRow(moment: m, last: i == moments.length - 1)
                          .animate(delay: (40 * i).clamp(0, 400).ms)
                          .fadeIn(duration: 300.ms)
                          .moveX(begin: 16, end: 0, curve: Curves.easeOutCubic),
                    ],
                    const _TimelineTail(),
                  ],
                ),
              ),
            ],
          ),
          PositionedDirectional(
            end: 20,
            bottom: math.max(bottomInset, 20),
            child: _AddMomentButton(onTap: () => context.push('/timeline/edit')),
          ),
        ],
      ),
    );
  }
}

/// Figma timeline pinks.
const _timelinePink = Color(0xFFD6246E);
const _datePink = Color(0xFFA80F55);
const _railPink = Color(0xFFF3C6DB);

/// Pink card explaining the timeline, with the mascot peeking in from the
/// bottom-right corner (cut off by the card's edge, as in the Figma).
class _IntroCard extends StatelessWidget {
  const _IntroCard({required this.friends});

  final bool friends;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x80FF5C9E), blurRadius: 30, offset: Offset(0, 16), spreadRadius: -14)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: ColoredBox(
          color: const Color(0xFFFF9CCB),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 120),
            child: Stack(
              children: [
                PositionedDirectional(
                  end: -12,
                  top: 38,
                  child: IgnorePointer(
                    child: Image.asset('assets/together/streak_mascot.png', width: 100, height: 110)
                        .animate(onPlay: loopUnlessStill(context, reverse: true))
                        .moveY(begin: 0, end: -4, duration: 1800.ms, curve: Curves.easeInOut),
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(18, 19, 84, 17),
                  child: Text(
                    friends ? context.l10n.timeFriendsHint : context.l10n.timeLoveHint,
                    style: context.tt.bodyMedium?.copyWith(height: 1.5, color: Brand.ink),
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

/// Deep pink "+ Add a moment" pill (Figma: 54 tall, soft pink glow).
class _AddMomentButton extends StatelessWidget {
  const _AddMomentButton({required this.onTap});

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
        color: _timelinePink,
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
                  Text(context.l10n.timeAdd, style: context.tt.labelLarge?.copyWith(fontSize: 15, color: Colors.white)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Dotted line and a dashed circle after the last moment: room for what's
/// next.
class _TimelineTail extends StatelessWidget {
  const _TimelineTail();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: SizedBox(
          width: 44,
          child: Column(
            children: [
              for (var i = 0; i < 5; i++)
                Container(
                  width: 5,
                  height: 5,
                  margin: const EdgeInsets.only(bottom: 7),
                  decoration: const BoxDecoration(color: _railPink, shape: BoxShape.circle),
                ),
              const SizedBox(height: 1),
              const SizedBox(width: 24, height: 24, child: CustomPaint(painter: _DashedCirclePainter())),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedCirclePainter extends CustomPainter {
  const _DashedCirclePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFF8FC4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final r = size.width / 2 - 1;
    final c = size.center(Offset.zero);
    final circumference = 2 * math.pi * r;
    // Figma dash pattern 6 on, 4 off, fitted to a whole number of dashes.
    final count = (circumference / 10).round();
    final step = 2 * math.pi / count;
    final dash = step * 0.6;
    for (var i = 0; i < count; i++) {
      canvas.drawArc(Rect.fromCircle(center: c, radius: r), -math.pi / 2 + i * step, dash, false, paint);
    }
  }

  @override
  bool shouldRepaint(_DashedCirclePainter oldDelegate) => false;
}

class _YearMarker extends StatelessWidget {
  const _YearMarker({required this.year});

  final int year;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            height: 31,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.center,
            decoration: BoxDecoration(color: _timelinePink, borderRadius: BorderRadius.circular(999)),
            child: Text(
              context.l10n.digits(year),
              style: context.tt.titleMedium?.copyWith(color: Colors.white, height: 1),
            ),
          ),
        ],
      ),
    );
  }
}

class _MomentRow extends StatelessWidget {
  const _MomentRow({required this.moment, required this.last});

  final TimelineEntry moment;
  final bool last;

  /// Outline icon for the moments the app adds itself (Figma: phone for the
  /// day you connected, camera for the first photo); people's own moments
  /// keep the emoji they picked.
  static IconData? _autoIcon(TimelineEntry m) {
    if (!m.auto) return null;
    return switch (m.emoji) {
      '📲' => AppIcons.smartphone,
      '📸' => AppIcons.photoCamera,
      '🤝' => AppIcons.handshake,
      _ => AppIcons.favorite,
    };
  }

  @override
  Widget build(BuildContext context) {
    final m = moment;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final icon = _autoIcon(m);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 44,
            child: Column(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: context.cc.card,
                    border: Border.all(color: inkOn(context, _timelinePink), width: 2),
                  ),
                  child: icon != null
                      ? AppIcon(icon, size: 20, color: inkOn(context, _timelinePink))
                      : Text(m.emoji, style: const TextStyle(fontSize: 18)),
                ),
                if (!last)
                  Expanded(
                    child: Container(
                      width: 3,
                      margin: const EdgeInsets.only(top: 4),
                      decoration: BoxDecoration(
                        color: dark ? _timelinePink.withValues(alpha: 0.35) : _railPink,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: last ? 0 : 14),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: dark ? null : softCardShadow,
                ),
                child: Material(
                  color: context.cc.card,
                  borderRadius: BorderRadius.circular(24),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: m.auto ? null : () => context.push('/timeline/edit?id=${m.id}'),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 70),
                      child: Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(17, 14, 16, 14),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.date('d MMMM yyyy').format(m.date),
                              style: context.tt.labelMedium?.copyWith(
                                fontSize: 12,
                                height: 1.3,
                                color: dark ? Brand.pink : _datePink,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              m.auto ? context.l10n.content(m.title) : m.title,
                              textDirection: writtenDirection(m.auto ? context.l10n.content(m.title) : m.title),
                              style: context.tt.labelLarge?.copyWith(height: 1.3, color: context.cs.onSurface),
                            ),
                            if (m.note.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(
                                m.note,
                                textDirection: writtenDirection(m.note),
                                style: context.tt.bodyMedium?.copyWith(color: context.cc.muted),
                              ),
                            ],
                            if (m.photoPath != null) ...[
                              const SizedBox(height: Space.s),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: AspectRatio(aspectRatio: 16 / 10, child: StoredImage(m.photoPath)),
                              ),
                            ],
                          ],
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
    );
  }
}

/// Add or edit a moment.
class TimelineEditScreen extends ConsumerStatefulWidget {
  const TimelineEditScreen({super.key, this.entryId});

  final String? entryId;

  @override
  ConsumerState<TimelineEditScreen> createState() => _TimelineEditScreenState();
}

class _TimelineEditScreenState extends ConsumerState<TimelineEditScreen> {
  final _title = TextEditingController();
  final _note = TextEditingController();
  DateTime _date = DateTime.now();

  /// The emoji tapped (or saved before); the first of the row until then.
  String? _picked;
  String get _emoji => _picked ?? _emojis.first;
  String? _storedPhoto;
  String? _newPhoto;
  bool _removePhoto = false;
  bool _loaded = false;
  bool _busy = false;

  List<String> get _emojis => ref.read(pairModeProvider) == PairMode.friends ? _friendEmojis : _coupleEmojis;

  static const _friendEmojis = ['🤝', '💬', '📸', '🎉', '✈️', '🏡', '🎓', '🎂', '🌟', '☕', '🌅', '🐶', '😂', '🎄'];
  static const _coupleEmojis = ['💞', '💬', '☕', '💋', '✈️', '🏡', '💍', '🎂', '🌟', '🎉', '🌅', '🐶', '🎓', '🎄'];

  @override
  void dispose() {
    _title.dispose();
    _note.dispose();
    super.dispose();
  }

  TimelineEntry? get _existing => widget.entryId == null
      ? null
      : (ref.read(timelineProvider).value ?? const <TimelineEntry>[]).where((e) => e.id == widget.entryId).firstOrNull;

  void _load() {
    if (_loaded) return;
    final e = _existing;
    if (widget.entryId != null && e == null) return; // wait for data
    _loaded = true;
    if (e != null) {
      _title.text = e.title;
      _note.text = e.note;
      _date = e.date;
      _picked = e.emoji;
      _storedPhoto = e.photoPath;
    }
    _initial = _snapshot;
  }

  /// What's on the form, to tell whether anything changed since it opened.
  String get _snapshot => [_title.text.trim(), _note.text.trim(), _date, _picked, _newPhoto, _removePhoto].join('|');
  String? _initial;
  bool get _dirty => !_busy && _initial != null && _snapshot != _initial;

  Future<void> _save() async {
    setState(() => _busy = true);
    final backend = ref.read(backendProvider);
    final ok = await runAction(context, () async {
      var photo = _removePhoto ? null : _storedPhoto;
      if (_newPhoto != null) photo = await backend.uploadPhoto(_newPhoto!);
      await backend.saveTimelineEntry(
        TimelineEntry(
          id: widget.entryId ?? '',
          date: _date,
          title: _title.text,
          emoji: _emoji,
          note: _note.text,
          photoPath: photo,
          createdBy: _existing?.createdBy ?? '',
        ),
      );
    });
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      hapticMedium();
      context.pop();
    }
  }

  Future<void> _delete() async {
    final ok = await confirm(
      context,
      title: context.l10n.timeDelete,
      body: context.l10n.commonGoneBoth,
      ok: context.l10n.chatDelete,
      destructive: true,
    );
    if (!ok || !mounted) return;
    final done = await runAction(context, () => ref.read(backendProvider).deleteTimelineEntry(widget.entryId!));
    if (done && mounted) context.pop();
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(1950),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (d != null) setState(() => _date = d);
  }

  /// Chip tint for each preset, in the Figma's order.
  static const _presetTones = [
    SoftTone.violet,
    SoftTone.yellow,
    SoftTone.pink,
    SoftTone.pink,
    SoftTone.blue,
    SoftTone.mint,
    SoftTone.violet,
    SoftTone.yellow,
    SoftTone.mint,
  ];

  @override
  Widget build(BuildContext context) {
    ref.watch(timelineProvider);
    _load();
    final editing = widget.entryId != null;
    final dark = Theme.of(context).brightness == Brightness.dark;
    // Figma "new timeline screen": light header, tinted preset chips, white
    // rounded fields with counters under them, an emoji row, a pink date
    // card, the lavender photo pill and a deep pink save pill.
    return DiscardGuard(
      isDirty: () => _dirty,
      what: DiscardWhat.changes,
      child: Scaffold(
        body: Column(
          children: [
            PlainPageHeader(
              title: editing ? context.l10n.timeEdit : context.l10n.timeNew,
              titleSize: 22,
              actions: [
                if (editing) CircleIconButton(icon: AppIcons.delete, tooltip: context.l10n.chatDelete, onTap: _delete),
              ],
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(20, 8, 20, MediaQuery.paddingOf(context).bottom + 34),
                children: [
                  if (!editing) ...[
                    IdeaRow(
                      children: [
                        for (final (i, (e, t)) in [
                          for (final (e, t) in TimelineEntry.presetsFor(ref.watch(pairModeProvider)))
                            (e, context.l10n.content(t)),
                        ].indexed)
                          _PresetChip(
                            emoji: e,
                            label: t,
                            tone: _presetTones[i % _presetTones.length],
                            selected: _title.text.trim() == t,
                            onTap: () => setState(() {
                              _picked = e;
                              _title.text = t;
                            }),
                          ),
                      ],
                    ),
                    const SizedBox(height: 14),
                  ],
                  _SoftField(
                    controller: _title,
                    hint: context.l10n.timeWhat,
                    max: TimelineEntry.maxTitle,
                    radius: 27,
                    onChanged: () => setState(() {}),
                  ),
                  const SizedBox(height: 10),
                  _EmojiRow(
                    // A moment keeps the emoji it was given, also one that
                    // isn't offered any more (couple → best friends).
                    emojis: [if (_existing?.emoji case final was? when !_emojis.contains(was)) was, ..._emojis],
                    selected: _emoji,
                    onPick: (e) => setState(() => _picked = e),
                  ),
                  const SizedBox(height: 12),
                  _DateCard(date: _date, onTap: _pickDate),
                  const SizedBox(height: 14),
                  _SoftField(
                    controller: _note,
                    hint: context.l10n.timeStory,
                    max: TimelineEntry.maxNote,
                    radius: 22,
                    minLines: 2,
                    maxLines: 6,
                  ),
                  const SizedBox(height: 11),
                  if (_newPhoto != null || (_storedPhoto == null || _removePhoto))
                    PhotoField(path: _newPhoto, onChanged: (p) => setState(() => _newPhoto = p))
                  else
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: context.cc.card,
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: dark ? null : softCardShadow,
                      ),
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: AspectRatio(aspectRatio: 4 / 3, child: StoredImage(_storedPhoto)),
                          ),
                          PositionedDirectional(
                            top: 8,
                            end: 8,
                            child: CircleIconButton(
                              icon: AppIcons.close,
                              tooltip: context.l10n.sendRemovePhoto,
                              onTap: () => setState(() => _removePhoto = true),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 14),
                  PillButton(
                    label: editing ? context.l10n.chatSave : context.l10n.timeAddOurs,
                    color: _timelinePink,
                    loading: _busy,
                    onPressed: _save,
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

/// Tinted preset pill (Figma: 42 tall, emoji + bold label). The one that
/// matches the title gets a ring in its tone.
class _PresetChip extends StatelessWidget {
  const _PresetChip({
    required this.emoji,
    required this.label,
    required this.tone,
    required this.selected,
    required this.onTap,
  });

  final String emoji;
  final String label;
  final SoftTone tone;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: tone.fill(context),
      shape: StadiumBorder(side: BorderSide(color: selected ? tone.icon : Colors.transparent, width: 1.6)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 42,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(14, 0, 15, 0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(emoji, style: const TextStyle(fontSize: 15, height: 1)),
                const SizedBox(width: 5),
                Flexible(
                  child: FitText(
                    label,
                    style: context.tt.labelMedium?.copyWith(fontSize: 13, color: context.cs.onSurface),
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

/// White rounded field with a soft violet lift and its count under it on
/// the right (Figma "What happened?" and "The story").
class _SoftField extends StatelessWidget {
  const _SoftField({
    required this.controller,
    required this.hint,
    required this.max,
    required this.radius,
    this.minLines = 1,
    this.maxLines = 1,
    this.onChanged,
  });

  final TextEditingController controller;
  final String hint;
  final int max;
  final double radius;
  final int minLines;
  final int maxLines;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(radius), borderSide: BorderSide.none);
    final muted = dark ? context.cc.muted : Brand.grey700;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            boxShadow: dark ? null : softCardShadow,
          ),
          child: TextField(
            controller: controller,
            maxLength: max,
            minLines: minLines,
            maxLines: maxLines,
            onChanged: onChanged == null ? null : (_) => onChanged!(),
            textCapitalization: TextCapitalization.sentences,
            style: context.tt.bodyLarge?.copyWith(fontSize: 15),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: context.tt.bodyLarge?.copyWith(fontSize: 15, color: muted),
              filled: true,
              fillColor: context.cc.card,
              counterText: '',
              contentPadding: maxLines == 1
                  ? const EdgeInsets.fromLTRB(16, 16, 16, 16)
                  : const EdgeInsets.fromLTRB(14, 19, 14, 19),
              border: border,
              enabledBorder: border,
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
                borderSide: BorderSide(color: context.cs.primary, width: 1.6),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(top: 7, end: 7),
          child: ValueListenableBuilder(
            valueListenable: controller,
            builder: (context, value, _) => Text(
              '${context.l10n.digits(value.text.characters.length)}/${context.l10n.digits(max)}',
              textAlign: TextAlign.end,
              style: context.tt.labelSmall?.copyWith(color: muted),
            ),
          ),
        ),
      ],
    );
  }
}

/// Emoji picker row (Figma: 8 in view, white circles; the picked one has a
/// pink tint, a white gap and a deep pink ring). Scrolls for the rest.
class _EmojiRow extends StatelessWidget {
  const _EmojiRow({required this.emojis, required this.selected, required this.onPick});

  final List<String> emojis;
  final String selected;
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final extent = box.maxWidth / 8;
        return SizedBox(
          height: 49,
          child: ListView(
            scrollDirection: Axis.horizontal,
            itemExtent: extent,
            clipBehavior: Clip.none,
            children: [
              for (final e in emojis)
                Center(
                  child: Semantics(
                    button: true,
                    selected: e == selected,
                    child: GestureDetector(
                      onTap: () => onPick(e),
                      child: AnimatedContainer(
                        duration: 150.ms,
                        width: 49,
                        height: 49,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: e == selected ? _timelinePink : Colors.transparent, width: 2.5),
                        ),
                        child: Container(
                          width: 38,
                          height: 38,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: e == selected ? SoftTone.pink.fill(context) : context.cc.card,
                          ),
                          child: Text(e, style: const TextStyle(fontSize: 21, height: 1)),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// Pink date card (Figma: white calendar tile, bold date, "Tap to change
/// the date" and a pencil on the right).
class _DateCard extends StatelessWidget {
  const _DateCard({required this.date, required this.onTap});

  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: SoftTone.pink.fill(context),
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(color: context.cc.card, borderRadius: BorderRadius.circular(15)),
                child: AppIcon(AppIcons.calendarToday, size: 20, color: inkOn(context, _timelinePink)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FitText(
                      context.l10n.date('EEEE d MMMM yyyy').format(date),
                      style: context.tt.labelLarge?.copyWith(color: context.cs.onSurface, height: 1.3),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      context.l10n.timeTapDate,
                      style: context.tt.bodySmall?.copyWith(
                        fontSize: 13,
                        color: dark ? context.cc.muted : Brand.grey700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              AppIcon(AppIcons.edit, size: 18, color: context.cs.onSurface),
            ],
          ),
        ),
      ),
    );
  }
}
