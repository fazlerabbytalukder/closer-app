import 'dart:math' as math;

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart' show checkCapsule;
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/love/letter_share.dart';
import 'package:closer_app/features/love/love_widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Letters from the future: write now, they open on a date you choose.
class LettersScreen extends ConsumerWidget {
  const LettersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(capsulesProvider).hasValue) {
      return Scaffold(
        body: Column(
          children: [
            PlainPageHeader(title: context.l10n.lettersTitle, boxed: true),
            const Expanded(child: SkeletonList()),
          ],
        ),
      );
    }
    final me = ref.watch(authUidProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final now = ref.watch(clockProvider).value ?? DateTime.now();
    final letters = (ref.watch(capsulesProvider).value ?? const <Capsule>[])
        .where((c) => c.kind == CapsuleKind.letter)
        .toList();
    final forMe = letters.where((c) => c.forUid == me).toList()..sort((a, b) => a.unlockAt.compareTo(b.unlockAt));
    final byMe = letters.where((c) => c.authorId == me).toList()..sort((a, b) => a.unlockAt.compareTo(b.unlockAt));
    // Ready ones first, then sealed by date, then already-read ones.
    final ready = forMe.where((c) => c.isUnlocked(now) && c.openedAt == null).toList();
    final sealed = forMe.where((c) => !c.isUnlocked(now)).toList();
    final read = forMe.where((c) => c.openedAt != null).toList().reversed.toList();

    Widget section(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(2, 6, 2, 10),
      child: Text(text, style: context.tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
    );

    return Scaffold(
      // With no letters yet, the button is on the card.
      floatingActionButton: letters.isEmpty ? null : _WriteButton(onTap: () => context.push('/letters/write')),
      body: Column(
        children: [
          PlainPageHeader(title: context.l10n.lettersTitle, boxed: true),
          Expanded(
            child: letters.isEmpty
                ? ListView(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 110),
                    children: [
                      _PinkNoticeCard(
                        title: context.l10n.lettersEmpty,
                        body: context.l10n.lettersEmptyBody(name),
                        action: context.l10n.lettersWrite,
                        onAction: () => context.push('/letters/write'),
                      ),
                    ],
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 110),
                    children: [
                      if (forMe.isNotEmpty) section(context.l10n.lettersForYou(name)),
                      for (final c in [...ready, ...sealed, ...read])
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: c.openedAt == null
                              // Not read yet: the big pink card with a mascot.
                              ? _PinkLetterCard(
                                  title: c.title.isEmpty ? context.l10n.letterFrom(name) : c.title,
                                  pill: opensIn(c.unlockAt, now, l10n: context.l10n),
                                  ready: c.isUnlocked(now),
                                  onTap: () => context.push('/letters/${c.id}'),
                                )
                              : _LetterRow(
                                  title: c.title.isEmpty ? context.l10n.letterFrom(name) : c.title,
                                  subtitle: context.l10n.letterOpened(
                                    context.l10n.date('d MMM yyyy').format(c.openedAt!),
                                  ),
                                  tone: SoftTone.mint,
                                  icon: AppIcons.mail,
                                  onTap: () => context.push('/letters/${c.id}'),
                                ),
                        ),
                      if (byMe.isNotEmpty) ...[
                        if (forMe.isNotEmpty) const SizedBox(height: 8),
                        section(context.l10n.lettersByYou),
                      ],
                      for (final c in byMe)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _LetterRow(
                            title: c.title.isEmpty ? context.l10n.letterFor(name) : c.title,
                            subtitle: c.openedAt != null
                                ? context.l10n.letterRead(
                                    name,
                                    context.l10n.date('d MMM').format(c.openedAt!),
                                    ref.watch(pairModeProvider).warm,
                                  )
                                : c.isUnlocked(now)
                                ? context.l10n.letterDelivered(name)
                                : opensIn(
                                    c.unlockAt,
                                    now,
                                    readerZone: otherZone(ref.watch(partnerProvider).value?.timezone, now),
                                    forName: name,
                                    l10n: context.l10n,
                                  ),
                            tone: c.openedAt != null
                                ? SoftTone.mint
                                : (c.isUnlocked(now) ? SoftTone.pink : SoftTone.violet),
                            icon: c.isUnlocked(now) ? AppIcons.mail : AppIcons.lock,
                            onTap: () => context.push('/letters/${c.id}'),
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

/// Rounded pill choice: pastel or white fill; selected turns solid violet
/// with white text.
class _SoftChip extends StatelessWidget {
  const _SoftChip({
    required this.label,
    required this.fill,
    required this.selected,
    required this.onTap,
    this.icon,
    this.outlined = false,
  });

  final String label;
  final Color fill;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  /// Thin lavender border (for white pills on the lavender page).
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final fg = selected ? Colors.white : (dark ? Colors.white : Brand.ink);
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? Brand.royal : fill,
        shape: StadiumBorder(
          side: outlined && !selected
              ? BorderSide(color: context.cs.outlineVariant.withValues(alpha: 0.6))
              : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (selected) ...[
                  const AppIcon(AppIcons.check, size: 16, color: Colors.white),
                  const SizedBox(width: 5),
                ] else if (icon != null) ...[
                  AppIcon(icon, size: 16, color: dark ? Colors.white : Brand.royal),
                  const SizedBox(width: 6),
                ],
                Flexible(
                  child: FitText(
                    label,
                    style: context.tt.labelLarge?.copyWith(fontWeight: FontWeight.w700, color: fg),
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

/// Pink of the big letter card (Figma "letters countdown screen").
const _cardPink = Color(0xFFFF9CCB);

/// Violet "Write a letter" pill floating bottom-right.
class _WriteButton extends StatelessWidget {
  const _WriteButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        boxShadow: dark
            ? null
            : [
                BoxShadow(
                  color: Brand.royal.withValues(alpha: 0.35),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                  spreadRadius: -6,
                ),
              ],
      ),
      child: Material(
        color: Brand.royal,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppIcon(AppIcons.edit, size: 18, color: Colors.white),
                const SizedBox(width: 8),
                Text(
                  context.l10n.lettersWrite,
                  style: context.tt.labelLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A letter for you that isn't read yet: pink card, white lock (or mail)
/// circle, big title, white "Opens in …" pill and a mascot peeking in.
class _PinkLetterCard extends StatelessWidget {
  const _PinkLetterCard({required this.title, required this.pill, required this.ready, required this.onTap});

  final String title;
  final String pill;
  final bool ready;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    Widget card = Material(
      color: _cardPink,
      borderRadius: BorderRadius.circular(26),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            PositionedDirectional(
              end: 6,
              bottom: -8,
              child: Image.asset('assets/together/streak_mascot.png', width: 76, height: 84),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 96, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: AppIcon(ready ? AppIcons.mail : AppIcons.lock, size: 18, color: _letterPink),
                  ),
                  const SizedBox(height: 14),
                  Text(title, style: context.tt.titleLarge?.copyWith(color: Brand.ink, fontSize: 19, height: 1.2)),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(999)),
                    child: Text(
                      pill,
                      style: context.tt.labelMedium?.copyWith(color: _letterPink, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    if (ready) {
      card = card
          .animate(onPlay: loopUnlessStill(context, reverse: true))
          .shimmer(duration: 1800.ms, color: Colors.white.withValues(alpha: 0.5))
          .scaleXY(begin: 1, end: 1.015, duration: 900.ms, curve: Curves.easeInOut);
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x40FF6FAE), blurRadius: 24, offset: Offset(0, 12), spreadRadius: -8)],
      ),
      child: card,
    );
  }
}

/// Compact tinted row: white icon tile, title, coloured subtitle, chevron.
class _LetterRow extends StatelessWidget {
  const _LetterRow({
    required this.title,
    required this.subtitle,
    required this.tone,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final SoftTone tone;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: tone.fill(context),
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 12, 14),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: dark ? Colors.white.withValues(alpha: 0.12) : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: AppIcon(icon, size: 20, color: tone.ink(context), twoTone: true),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.tt.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: dark ? Colors.white : Brand.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    // Never cut: the date is at its end.
                    Text(
                      subtitle,
                      style: context.tt.labelMedium?.copyWith(color: tone.ink(context), fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              AppIcon(AppIcons.chevronRight, color: dark ? Colors.white : Brand.ink),
            ],
          ),
        ),
      ),
    );
  }
}

/// Write and seal a letter.
class WriteLetterScreen extends ConsumerStatefulWidget {
  const WriteLetterScreen({super.key});

  @override
  ConsumerState<WriteLetterScreen> createState() => _WriteLetterScreenState();
}

typedef _When = ({String label, DateTime at});

class _WriteLetterScreenState extends ConsumerState<WriteLetterScreen> {
  final _title = TextEditingController();
  final _text = TextEditingController();
  String? _photo;
  DateTime? _unlockAt;
  String? _whenLabel;
  bool _busy = false;
  bool get _dirty => !_busy && (_title.text.trim().isNotEmpty || _text.text.trim().isNotEmpty || _photo != null);

  bool get _friends => ref.watch(pairModeProvider) == PairMode.friends;

  List<String> get _titles => [
    context.l10n.letterTitleMiss,
    context.l10n.letterTitleSad,
    context.l10n.letterTitleSleep,
    if (_friends) context.l10n.letterTitleFriends else context.l10n.letterTitleCouple,
    context.l10n.letterTitleLaugh,
    context.l10n.letterTitleBirthday,
  ];

  @override
  void dispose() {
    _title.dispose();
    _text.dispose();
    super.dispose();
  }

  List<_When> _options(Pair? pair, List<Countdown> countdowns) {
    final now = DateTime.now();
    // 09:00 for the reader: a letter to a partner hours behind mustn't open
    // in their night. ('UTC' is a profile whose phone hasn't said yet.)
    final tz = ref.watch(partnerProvider).value?.timezone;
    final zone = tz == null || tz.isEmpty || tz == 'UTC' ? null : tz;
    final n = zone == null ? now : wallClockIn(zone, now);
    DateTime at9(int y, int m, int d) => zone == null ? DateTime(y, m, d, 9) : instantIn(zone, y, m, d, 9, 0);
    // The same day of a later month or year, or its last day ("in a month"
    // from 31 January is 28/29 February, not 3 March).
    DateTime onDay(int y, int m, int d) {
      final last = DateTime(y, m + 1, 0).day;
      final when = DateTime(y, m);
      return at9(when.year, when.month, d > last ? last : d);
    }

    final out = <_When>[
      (label: context.l10n.letterTomorrow, at: at9(n.year, n.month, n.day + 1)),
      (label: context.l10n.letterInWeek, at: at9(n.year, n.month, n.day + 7)),
      (label: context.l10n.letterInMonth, at: onDay(n.year, n.month + 1, n.day)),
      (label: context.l10n.letterInYear, at: onDay(n.year + 1, n.month, n.day)),
    ];
    final a = pair?.anniversary;
    if (a != null) {
      var next = onDay(n.year, a.month, a.day);
      if (!next.isAfter(now)) next = onDay(n.year + 1, a.month, a.day);
      out.add((label: _friends ? context.l10n.letterOurFriends : context.l10n.letterOurCouple, at: next));
    }
    for (final c in countdowns.take(3)) {
      final d = c.nextOccurrence(now);
      // A timed event at its time; an all-day one at 09:00 for the reader.
      final at = c.hasTime ? c.nextMoment(now) : at9(d.year, d.month, d.day);
      if (at.isAfter(now)) out.add((label: '${c.emoji} ${c.title}', at: at));
    }
    return out;
  }

  /// "Opens Friday 12 December 2026, 9:00 AM" on the reader's clock.
  String _opensStrip(DateTime at) {
    final l10n = context.l10n;
    final zone = otherZone(ref.watch(partnerProvider).value?.timezone);
    if (zone == null) return l10n.opensWhen(l10n.onDate(dateAndTime('EEEE d MMMM yyyy', at, l10n: l10n)));
    return l10n.opensWhen(
      l10n.timeTheirs(l10n.onDate(dateAndTime('EEEE d MMMM yyyy', wallClockIn(zone, at), l10n: l10n))),
    );
  }

  Future<void> _pickCustom() async {
    final now = DateTime.now();
    final day = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: DateTime(now.year + 20),
      helpText: context.l10n.letterWhenHelp,
    );
    if (day == null || !mounted) return;
    final time = await showTimePicker(context: context, initialTime: const TimeOfDay(hour: 9, minute: 0));
    if (!mounted) return;
    // The day and time picked are the reader's (said on the strip below).
    final zone = otherZone(ref.read(partnerProvider).value?.timezone, now);
    final (h, m) = (time?.hour ?? 9, time?.minute ?? 0);
    final at = zone == null
        ? DateTime(day.year, day.month, day.day, h, m)
        : instantIn(zone, day.year, day.month, day.day, h, m);
    if (!at.isAfter(now)) {
      showHint(context, context.l10n.letterFuture);
      return;
    }
    setState(() {
      _unlockAt = at;
      _whenLabel = 'custom';
    });
  }

  Future<void> _seal() async {
    final at = _unlockAt;
    if (at == null) {
      showHint(context, context.l10n.letterChoose);
      return;
    }
    setState(() => _busy = true);
    final backend = ref.read(backendProvider);
    final ok = await runAction(context, () async {
      final envelope = Capsule(
        id: '',
        kind: CapsuleKind.letter,
        authorId: '',
        forUid: '',
        title: _title.text.trim(),
        createdAt: DateTime.now(),
        unlockAt: at,
      );
      // Checked before the photo goes up: a letter with no words used to
      // upload it first, then fail (a stray file on every try).
      checkCapsule(envelope, CapsuleContent(text: _text.text.trim(), photoPath: _photo), reasonsWritten: 0);
      final photo = _photo == null ? null : await backend.uploadPhoto(_photo!);
      await backend.sendCapsule(envelope, CapsuleContent(text: _text.text.trim(), photoPath: photo));
    });
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      hapticMedium();
      final l10n = context.l10n;
      final zone = otherZone(ref.read(partnerProvider).value?.timezone);
      final when = opensWhen(at, DateTime.now(), l10n, readerZone: zone);
      showToast(context, when == null ? l10n.opensReady : l10n.letterSealed(ref.read(pairModeProvider).post, when));
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final pair = ref.watch(pairProvider).value;
    final countdowns = ref.watch(countdownsProvider).value ?? const <Countdown>[];
    final options = _options(pair, countdowns);

    final dark = Theme.of(context).brightness == Brightness.dark;
    const tones = [SoftTone.pink, SoftTone.violet, SoftTone.blue, SoftTone.mint, SoftTone.yellow, SoftTone.pink];

    Widget section(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(2, 0, 2, 10),
      child: Text(text, style: context.tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
    );

    return DiscardGuard(
      isDirty: () => _dirty,
      what: DiscardWhat.letter,
      child: Scaffold(
        body: Column(
          children: [
            PlainPageHeader(title: context.l10n.letterFor(name)),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
                children: [
                  // Envelope title: white field with a live counter, then
                  // pastel suggestion pills.
                  section(context.l10n.letterEnvelope),
                  ListenableBuilder(
                    listenable: _title,
                    builder: (context, _) => DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: dark ? null : softCardShadow,
                      ),
                      child: TextField(
                        controller: _title,
                        maxLength: Capsule.maxTitle,
                        textCapitalization: TextCapitalization.sentences,
                        style: context.tt.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
                        decoration: softFieldDecoration(
                          context,
                          hint: context.l10n.letterTitleMiss,
                          max: Capsule.maxTitle,
                          length: _title.text.length,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ListenableBuilder(
                    listenable: _title,
                    builder: (context, _) => IdeaRow(
                      children: [
                        for (final (i, t) in _titles.indexed)
                          _SoftChip(
                            label: t,
                            fill: tones[i % tones.length].fill(context),
                            selected: _title.text == t,
                            onTap: () => setState(() => _title.text = t),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  // The letter: pink sheet inside a white card, heart badge on
                  // the corner (same look as the opened letter).
                  section(context.l10n.letterYours),
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: context.cc.card,
                          borderRadius: BorderRadius.circular(28),
                          boxShadow: dark ? null : softCardShadow,
                        ),
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
                          decoration: BoxDecoration(
                            color: dark ? SoftTone.pink.fill(context) : const Color(0xFFFFF0F4),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: TextField(
                            controller: _text,
                            minLines: 8,
                            maxLines: 20,
                            maxLength: CapsuleContent.maxText,
                            buildCounter: (context, {required currentLength, required isFocused, required maxLength}) =>
                                Text(
                                  '${context.l10n.digits(currentLength)}/${context.l10n.digits(maxLength!)}',
                                  style: context.tt.labelSmall?.copyWith(color: context.cc.muted),
                                ),
                            textCapitalization: TextCapitalization.sentences,
                            style: TextStyle(
                              fontFamily: 'Nunito',
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              height: 1.55,
                              color: dark ? Colors.white : Brand.ink,
                            ),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              filled: false,
                              hintText: '${context.l10n.letterDear(name)}\n\n',
                              hintStyle: TextStyle(color: context.cc.muted, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),
                      PositionedDirectional(
                        end: -6,
                        top: -14,
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFF5C9E),
                            shape: BoxShape.circle,
                            boxShadow: [BoxShadow(color: Color(0x55FF5C9E), blurRadius: 14, offset: Offset(0, 6))],
                          ),
                          child: const AppIcon(AppIcons.favoriteFilled, color: Colors.white, size: 22),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  PhotoField(
                    path: _photo,
                    onChanged: (p) => setState(() => _photo = p),
                    label: context.l10n.letterPhoto,
                  ),
                  const SizedBox(height: 24),
                  section(context.l10n.letterWhen),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final o in options)
                        _SoftChip(
                          label: o.label,
                          fill: context.cc.card,
                          outlined: true,
                          selected: _whenLabel == o.label,
                          onTap: () => setState(() {
                            _unlockAt = o.at;
                            _whenLabel = o.label;
                          }),
                        ),
                      _SoftChip(
                        label: context.l10n.letterPickDate,
                        icon: AppIcons.calendarToday,
                        fill: context.cc.card,
                        outlined: true,
                        selected: _whenLabel == 'custom',
                        onTap: _pickCustom,
                      ),
                    ],
                  ),
                  if (_unlockAt != null) ...[
                    const SizedBox(height: 12),
                    // Chosen moment in a lavender strip.
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      decoration: BoxDecoration(
                        color: SoftTone.violet.fill(context),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          AppIcon(AppIcons.lockClock, size: 20, color: SoftTone.violet.ink(context), twoTone: true),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              _opensStrip(_unlockAt!),
                              style: context.tt.labelLarge?.copyWith(
                                color: dark ? Colors.white : SoftTone.violet.icon,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 26),
                  PillButton(
                    label: context.l10n.letterSeal,
                    icon: AppIcons.lock,
                    color: _letterPink,
                    loading: _busy,
                    onPressed: _seal,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    context.l10n.letterSealHint(name),
                    textAlign: TextAlign.center,
                    style: context.tt.bodySmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w600),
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

/// One letter: a sealed envelope with a countdown, or the opening animation
/// and the letter itself.
class LetterScreen extends ConsumerStatefulWidget {
  const LetterScreen({required this.capsuleId, super.key});

  final String capsuleId;

  @override
  ConsumerState<LetterScreen> createState() => _LetterScreenState();
}

class _LetterScreenState extends ConsumerState<LetterScreen> {
  bool _opening = false;

  void _open(Capsule c) {
    hapticMedium();
    setState(() => _opening = true);
    ref.read(backendProvider).markCapsuleOpened(c.id).ignore();
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(capsulesProvider).hasValue) {
      return Scaffold(
        body: Column(
          children: [
            PlainPageHeader(title: context.l10n.letterTitle, boxed: true),
            const Expanded(child: SkeletonList(cards: 2)),
          ],
        ),
      );
    }
    final me = ref.watch(authUidProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final now = ref.watch(clockProvider).value ?? DateTime.now();
    final c = (ref.watch(capsulesProvider).value ?? const <Capsule>[])
        .where((x) => x.id == widget.capsuleId)
        .firstOrNull;
    if (c == null) {
      return Scaffold(
        body: Column(
          children: [
            PlainPageHeader(title: context.l10n.letterTitle, boxed: true),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 14, 24, 16),
                children: [_PinkNoticeCard(title: context.l10n.letterGone, body: context.l10n.letterGoneBody)],
              ),
            ),
            const PeekingMascots(),
          ],
        ),
      );
    }
    final mine = c.authorId == me;
    final myName = ref.watch(meProvider).value?.displayName ?? context.l10n.letterMe;
    final canRead = mine || c.isUnlocked(now);
    final alreadyOpen = mine || c.openedAt != null || _opening;

    return Scaffold(
      body: Column(
        children: [
          PlainPageHeader(
            title: mine ? context.l10n.letterYoursFor(name) : context.l10n.replyFrom(name),
            boxed: !canRead,
            actions: [
              if (mine && !c.isUnlocked(now))
                CircleIconButton(
                  icon: AppIcons.delete,
                  tooltip: context.l10n.letterDelete,
                  onTap: () async {
                    final ok = await confirm(
                      context,
                      title: context.l10n.letterDeleteTitle,
                      body: context.l10n.letterDeleteBody(name),
                      ok: context.l10n.chatDelete,
                      destructive: true,
                    );
                    if (!ok || !context.mounted) return;
                    final done = await runAction(context, () => ref.read(backendProvider).deleteCapsule(c.id));
                    if (done && context.mounted) context.pop();
                  },
                ),
            ],
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 14, 24, 16),
              children: [
                if (!canRead)
                  _Sealed(capsule: c, now: now, name: name)
                else if (!alreadyOpen)
                  _Unopened(capsule: c, name: name, onOpen: () => _open(c))
                else ...[
                  LetterPaper(capsule: c, signature: mine ? context.l10n.letterYou : name, animate: _opening),
                  // Your own isn't out in the world before they can read it.
                  if (c.isUnlocked(now)) ...[
                    const SizedBox(height: 30),
                    PillButton(
                      label: context.l10n.letterShare,
                      icon: AppIcons.iosShare,
                      glow: false,
                      color: SoftTone.pink.fill(context),
                      foreground: inkOn(context, const Color(0xFFB0124F)),
                      onPressed: () => showLetterShare(context, capsule: c, signature: mine ? myName : name),
                    ),
                  ],
                ],
              ],
            ),
          ),
          if (canRead) const PeekingMascots() else const _NoPeeking(),
        ],
      ),
    );
  }
}

/// "No peeking! 🙈" above one mascot peeking up from the bottom (Figma
/// "letters countdown lock screen").
class _NoPeeking extends StatelessWidget {
  const _NoPeeking();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(context.l10n.letterNoPeek, style: context.tt.bodyMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        SizedBox(
          height: 96,
          child: ClipRect(
            child: OverflowBox(
              alignment: Alignment.topCenter,
              maxHeight: 115,
              child: Image.asset('assets/together/streak_mascot.png', width: 104, height: 115),
            ),
          ),
        ),
      ],
    );
  }
}

/// Deep pink used for the letter's button and heart (Figma "from sam").
const _letterPink = Color(0xFFD6246E);

/// White card with a soft shadow, tilted a touch (Figma letter cards).
class _TiltedCard extends StatelessWidget {
  const _TiltedCard({required this.child, this.angle = -0.03, this.color});

  final Widget child;
  final double angle;

  /// The theme's card when null.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Transform.rotate(
      angle: angle,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color ?? context.cc.card,
          borderRadius: BorderRadius.circular(28),
          boxShadow: dark ? null : softCardShadow,
        ),
        child: child,
      ),
    );
  }
}

/// Outline envelope with a heart on the flap (Figma "from sam").
class _EnvelopeArt extends StatelessWidget {
  const _EnvelopeArt({this.color = const Color(0xFFF06FA0), this.locked = false});

  final Color color;

  /// A lock badge where the flap meets, instead of the heart.
  final bool locked;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 132,
      height: 96,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: CustomPaint(
              // Locked (Figma "letters countdown lock"): soft fill, plain V
              // flap, no bottom folds.
              painter: _EnvelopePainter(color, fill: locked ? const Color(0xFFF6D9F4) : null, folds: !locked),
            ),
          ),
          if (locked)
            // Lock badge centred on the tip of the flap.
            Positioned(
              top: 4 + 88 * 0.6 - 18,
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                child: const AppIcon(AppIcons.lock, size: 19, color: Color(0xFFF6D9F4)),
              ),
            )
          else
            Positioned(top: 20, child: AppIcon(AppIcons.favoriteFilled, size: 38, color: color)),
        ],
      ),
    );
  }
}

class _EnvelopePainter extends CustomPainter {
  const _EnvelopePainter(this.color, {this.fill, this.folds = true});

  final Color color;

  /// Inside colour; null leaves it see-through.
  final Color? fill;

  /// Draw the two bottom fold lines.
  final bool folds;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = folds ? 5.5 : 5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    const inset = 4.0;
    final r = Rect.fromLTWH(inset, inset, size.width - inset * 2, size.height - inset * 2);
    final box = RRect.fromRectAndRadius(r, Radius.circular(folds ? 12 : 8));
    if (fill != null) canvas.drawRRect(box, Paint()..color = fill!);
    final tip = Offset(r.center.dx, r.top + r.height * (folds ? 0.56 : 0.6));
    canvas
      ..drawRRect(box, p)
      // Flap: top corners down to the middle.
      ..drawLine(r.topLeft + const Offset(6, 6), tip, p)
      ..drawLine(r.topRight + const Offset(-6, 6), tip, p);
    if (folds) {
      canvas
        ..drawLine(r.bottomLeft + const Offset(8, -6), Offset(r.left + r.width * 0.36, r.top + r.height * 0.55), p)
        ..drawLine(r.bottomRight + const Offset(-8, -6), Offset(r.right - r.width * 0.36, r.top + r.height * 0.55), p);
    }
  }

  @override
  bool shouldRepaint(_EnvelopePainter old) => old.color != color || old.fill != fill || old.folds != folds;
}

class _Sealed extends StatelessWidget {
  const _Sealed({required this.capsule, required this.now, required this.name});

  final Capsule capsule;
  final DateTime now;
  final String name;

  @override
  Widget build(BuildContext context) {
    final left = capsule.unlockAt.difference(now);
    final parts = [
      if (left.inDays > 0) context.l10n.letterLeftDays(context.l10n.digits(left.inDays)),
      if (left.inDays < 30) context.l10n.letterLeftHours(context.l10n.digits(left.inHours % 24)),
      if (left.inDays == 0) context.l10n.letterLeftMin(context.l10n.digits(left.inMinutes % 60)),
    ];
    final dark = Theme.of(context).brightness == Brightness.dark;
    // Pink card: violet envelope with a lock, title, date, white countdown
    // pill (Figma "letters countdown lock screen").
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: _cardPink,
        borderRadius: BorderRadius.circular(28),
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x40FF6FAE), blurRadius: 26, offset: Offset(0, 14), spreadRadius: -8)],
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            start: -40,
            top: -40,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.22), shape: BoxShape.circle),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(34, 28, 34, 26),
            child: Column(
              children: [
                const _EnvelopeArt(color: Color(0xFF7B3FE4), locked: true)
                    .animate(onPlay: loopUnlessStill(context, reverse: true))
                    .moveY(begin: 0, end: -5, duration: 1600.ms, curve: Curves.easeInOut),
                const SizedBox(height: 18),
                Text(
                  capsule.title.isEmpty ? context.l10n.letterFrom(name) : capsule.title,
                  textDirection: writtenDirection(
                    capsule.title.isEmpty ? context.l10n.letterFrom(name) : capsule.title,
                  ),
                  textAlign: TextAlign.center,
                  style: context.tt.headlineSmall?.copyWith(fontSize: 25, color: Brand.ink, height: 1.15),
                ),
                const SizedBox(height: 6),
                Text(
                  context.l10n.letterSealedUntil(dateAndTime('EEEE d MMMM yyyy', capsule.unlockAt, l10n: context.l10n)),
                  textAlign: TextAlign.center,
                  style: context.tt.bodySmall?.copyWith(color: Brand.ink, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(999)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const AppIcon(AppIcons.lock, size: 15, color: _letterPink),
                      const SizedBox(width: 5),
                      Flexible(
                        child: FitText(
                          context.l10n.letterToGo(parts.join(' ')),
                          style: context.tt.labelLarge?.copyWith(color: _letterPink, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Big pink card with the envelope (heart on the flap), a title, a line of
/// text and an optional violet pill. Same look as the sealed letter card;
/// used for the empty list and a deleted letter.
class _PinkNoticeCard extends StatelessWidget {
  const _PinkNoticeCard({required this.title, required this.body, this.action, this.onAction});

  final String title;
  final String body;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: _cardPink,
        borderRadius: BorderRadius.circular(28),
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x40FF6FAE), blurRadius: 26, offset: Offset(0, 14), spreadRadius: -8)],
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            start: -40,
            top: -40,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.22), shape: BoxShape.circle),
            ),
          ),
          PositionedDirectional(
            end: -30,
            bottom: -50,
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.16), shape: BoxShape.circle),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(26, 30, 26, 26),
            child: Column(
              children: [
                const _EnvelopeArt(color: Color(0xFF7B3FE4))
                    .animate(onPlay: loopUnlessStill(context, reverse: true))
                    .moveY(begin: 0, end: -5, duration: 1600.ms, curve: Curves.easeInOut),
                const SizedBox(height: 18),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: context.tt.headlineSmall?.copyWith(fontSize: 25, color: Brand.ink, height: 1.15),
                ),
                const SizedBox(height: 8),
                Text(
                  body,
                  textAlign: TextAlign.center,
                  style: context.tt.bodyMedium?.copyWith(color: Brand.ink, fontWeight: FontWeight.w600, height: 1.4),
                ),
                if (action != null) ...[
                  const SizedBox(height: 20),
                  SizedBox(
                    width: 180,
                    child: PillButton(label: action!, icon: AppIcons.edit, height: 48, onPressed: onAction),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).scaleXY(begin: 0.96, end: 1, curve: Curves.easeOut);
  }
}

class _Unopened extends StatelessWidget {
  const _Unopened({required this.capsule, required this.name, required this.onOpen});

  final Capsule capsule;
  final String name;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // White tilted card: pink square with the envelope, title, date.
        GestureDetector(
          onTap: onOpen,
          child: _TiltedCard(
            child: Column(
              children: [
                AspectRatio(
                  aspectRatio: 1.35,
                  child: Container(
                    decoration: BoxDecoration(
                      color: SoftTone.pink.fill(context),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    alignment: Alignment.center,
                    child: const _EnvelopeArt()
                        .animate(onPlay: loopUnlessStill(context, reverse: true))
                        .scaleXY(begin: 1, end: 1.06, duration: 900.ms, curve: Curves.easeInOut),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  capsule.title.isEmpty ? context.l10n.letterFrom(name) : capsule.title,
                  textDirection: writtenDirection(
                    capsule.title.isEmpty ? context.l10n.letterFrom(name) : capsule.title,
                  ),
                  textAlign: TextAlign.center,
                  style: context.tt.headlineSmall?.copyWith(fontSize: 22),
                ),
                const SizedBox(height: 4),
                Text(
                  context.l10n.letterWritten(context.l10n.date('d MMMM yyyy').format(capsule.createdAt)),
                  style: context.tt.bodyMedium?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
        const SizedBox(height: 26),
        PillButton(label: context.l10n.letterOpen, icon: AppIcons.mail, color: _letterPink, onPressed: onOpen),
      ],
    );
  }
}

/// The opened letter: pink sheet inside a tilted white card, a heart badge
/// on the corner and the signature at the bottom (Figma "open letter").
class LetterPaper extends StatelessWidget {
  const LetterPaper({required this.capsule, required this.signature, super.key, this.animate = false, this.edge});

  final Capsule capsule;

  /// Who wrote it, under the letter.
  final String signature;
  final bool animate;

  /// The card around the sheet; the theme's when null.
  final Color? edge;

  @override
  Widget build(BuildContext context) {
    Widget paper = Stack(
      clipBehavior: Clip.none,
      children: [
        _TiltedCard(
          angle: -0.025,
          color: edge,
          child: Container(
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
            decoration: BoxDecoration(color: const Color(0xFFFFF0F4), borderRadius: BorderRadius.circular(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (capsule.title.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 24),
                    child: Text(
                      capsule.title,
                      textDirection: writtenDirection(capsule.title),
                      style: TextStyle(
                        fontFamily: AppTheme.displayFamily,
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: Brand.ink,
                        height: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                CapsuleBody(
                  capsule: capsule,
                  textStyle: const TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    height: 1.55,
                    color: Brand.ink,
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(
                    '— $signature, ${context.l10n.date('d MMMM yyyy').format(capsule.createdAt)}',
                    style: const TextStyle(
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: Color(0xFF5B5675),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        PositionedDirectional(
          end: -6,
          top: -14,
          child: Container(
            width: 46,
            height: 46,
            decoration: const BoxDecoration(
              color: Color(0xFFFF5C9E),
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Color(0x55FF5C9E), blurRadius: 14, offset: Offset(0, 6))],
            ),
            child: const AppIcon(AppIcons.favoriteFilled, color: Colors.white, size: 24),
          ),
        ),
      ],
    );
    if (animate) {
      paper = paper
          .animate()
          .fadeIn(duration: 500.ms)
          .moveY(begin: 60, end: 0, duration: 700.ms, curve: Curves.easeOutCubic)
          .custom(
            duration: 700.ms,
            builder: (_, v, child) => Transform(
              alignment: Alignment.topCenter,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateX((1 - v) * math.pi / 3),
              child: child,
            ),
          );
    }
    return Padding(padding: const EdgeInsets.only(top: 10), child: paper);
  }
}
