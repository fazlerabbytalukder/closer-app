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
import 'package:closer_app/features/love/love_widgets.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

typedef _TypeInfo = ({SurpriseType type, String emoji, IconData icon, SoftTone tone, String title, String subtitle});

const _types = <_TypeInfo>[
  (
    type: SurpriseType.note,
    emoji: '🤫',
    icon: AppIcons.stickyNote2,
    tone: SoftTone.pink,
    title: 'Secret note',
    subtitle: 'A few words, wrapped up',
  ),
  (
    type: SurpriseType.photo,
    emoji: '📸',
    icon: AppIcons.photoCamera,
    tone: SoftTone.violet,
    title: 'Surprise photo',
    subtitle: 'A picture they’ll unwrap',
  ),
  (
    type: SurpriseType.compliment,
    emoji: '🌟',
    icon: AppIcons.star,
    tone: SoftTone.yellow,
    title: 'Compliment',
    subtitle: 'Make their day',
  ),
  (
    type: SurpriseType.gift,
    emoji: '🎁',
    icon: AppIcons.cardGiftcard,
    tone: SoftTone.mint,
    title: 'Virtual gift',
    subtitle: 'Flowers, cake, a teddy…',
  ),
];

/// Pink of the "sent you a surprise" card and its gift icon.
const _cardPink = Color(0xFFFF9CCB);
const _giftPink = Color(0xFFD6246E);

_TypeInfo _info(SurpriseType? t) => _types.firstWhere((i) => i.type == t, orElse: () => _types.first);

/// "Surprise me": send unexpected notes, photos, compliments and gifts;
/// unwrap the ones you get.
class SurprisesScreen extends ConsumerWidget {
  const SurprisesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(capsulesProvider).hasValue) {
      return Scaffold(
        body: Column(
          children: [
            PlainPageHeader(title: context.l10n.surTitle, titleSize: 24),
            const Expanded(child: SkeletonList()),
          ],
        ),
      );
    }
    final me = ref.watch(authUidProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final now = ref.watch(clockProvider).value ?? DateTime.now();
    final all = (ref.watch(capsulesProvider).value ?? const <Capsule>[])
        .where((c) => c.kind == CapsuleKind.surprise)
        .toList();
    final forMe = all.where((c) => c.forUid == me).toList();
    final toUnwrap = forMe.where((c) => c.isUnlocked(now) && c.openedAt == null).toList();
    final opened = forMe.where((c) => c.openedAt != null).toList();
    final sent = all.where((c) => c.authorId == me).toList();

    return Scaffold(
      body: Column(
        children: [
          PlainPageHeader(title: context.l10n.surTitle, titleSize: 24),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
              children: [
                PageSectionTitle(context.l10n.surFor(name), top: 10),
                GridView.builder(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _types.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    // Figma: 168 × 150 tiles; taller when the text is scaled up.
                    mainAxisExtent: 150 * MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.4),
                  ),
                  itemBuilder: (context, i) => _TypeTile(
                    info: _types[i],
                    onTap: () => context.push('/surprises/new?type=${_types[i].type.name}'),
                  ),
                ),
                // Ones still on their way aren't shown: it's a surprise.
                if (toUnwrap.isNotEmpty) PageSectionTitle(context.l10n.surForYou, top: 22),
                for (final c in toUnwrap)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _SurpriseForYouCard(name: name, onTap: () => unwrapSurprise(context, ref, c)),
                  ),
                if (opened.isNotEmpty) PageSectionTitle(context.l10n.surUnwrapped, top: 22),
                for (final c in opened) _OpenedTile(capsule: c, label: context.l10n.whenFrom(name)),
                if (sent.isNotEmpty) PageSectionTitle(context.l10n.surSent, top: 22),
                for (final c in sent)
                  _OpenedTile(
                    capsule: c,
                    label: c.openedAt != null
                        ? context.l10n.surTheyUnwrapped(name, ref.watch(pairModeProvider).warm)
                        : c.isUnlocked(now)
                        ? context.l10n.surDelivered(dateAndTime('d MMM', c.unlockAt, l10n: context.l10n))
                        : context.l10n.surArrives(opensWhen(c.unlockAt, now, context.l10n) ?? ''),
                    onCancel: c.isUnlocked(now) ? null : () => _callOff(context, ref, c),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A scheduled surprise that hasn't arrived: take it back.
Future<void> _callOff(BuildContext context, WidgetRef ref, Capsule c) async {
  final yes = await confirm(
    context,
    title: context.l10n.surCallOffTitle,
    body: context.l10n.surCallOffBody(context.l10n.partnerName(ref.read(partnerNameProvider))),
    ok: context.l10n.surCallOff,
    destructive: true,
  );
  if (!yes || !context.mounted) return;
  final ok = await runAction(context, () => ref.read(backendProvider).deleteCapsule(c.id));
  if (ok && context.mounted) showToast(context, context.l10n.surCalledOff);
}

/// Pastel tile for one kind of surprise (Figma "surprise-1-color-tiles"):
/// white icon square on top, bold title and a muted line at the bottom.
class _TypeTile extends StatelessWidget {
  const _TypeTile({required this.info, required this.onTap});

  final _TypeInfo info;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(24);
    return Semantics(
      button: true,
      label: '${context.l10n.content(info.title)}. ${context.l10n.content(info.subtitle)}',
      excludeSemantics: true,
      child: Material(
        color: info.tone.fill(context),
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 14, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(color: context.cc.card, borderRadius: BorderRadius.circular(12)),
                  child: AppIcon(info.icon, size: 21, color: info.tone.ink(context)),
                ),
                const Spacer(),
                FitText(
                  context.l10n.content(info.title),
                  style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700, fontSize: 15),
                ),
                const SizedBox(height: 2),
                Text(
                  context.l10n.content(info.subtitle),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.tt.bodySmall?.copyWith(color: context.cc.muted, fontSize: 12.5, height: 1.3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Pink "Sam sent you a surprise!" card with a white gift square and the
/// mascot sitting in the corner.
class _SurpriseForYouCard extends StatelessWidget {
  const _SurpriseForYouCard({required this.name, required this.onTap});

  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final radius = BorderRadius.circular(26);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x55FF5C9E), blurRadius: 26, offset: Offset(0, 14), spreadRadius: -12)],
      ),
      child: Material(
        color: _cardPink,
        borderRadius: radius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 112),
            child: Stack(
              children: [
                PositionedDirectional(
                  end: 4,
                  bottom: -10,
                  child: Image.asset('assets/together/streak_mascot.png', width: 82, height: 91)
                      .animate(onPlay: loopUnlessStill(context, reverse: true))
                      .moveY(begin: 0, end: -4, duration: 1600.ms, curve: Curves.easeInOut),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 18, 96, 18),
                  child: LayoutBuilder(
                    builder: (context, box) {
                      final gift = Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17)),
                        child: const AppIcon(AppIcons.cardGiftcard, size: 28, color: _giftPink),
                      );
                      final words = Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            context.l10n.surSentYou(name),
                            style: context.tt.titleLarge?.copyWith(color: Brand.ink, fontSize: 18.5, height: 1.2),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            context.l10n.surTap,
                            style: context.tt.labelLarge?.copyWith(color: Brand.ink, fontWeight: FontWeight.w700),
                          ),
                        ],
                      );
                      // Too narrow beside the gift (a small phone, big text):
                      // the words go below it.
                      return box.maxWidth - 70 < 125 * context.textGrowth
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [gift, const SizedBox(height: 12), words],
                            )
                          : Row(
                              children: [
                                gift,
                                const SizedBox(width: 14),
                                Expanded(child: words),
                              ],
                            );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn(duration: 350.ms).scaleXY(begin: 0.97, end: 1, curve: Curves.easeOut);
  }
}

/// White rounded row with an icon square in front.
class _SoftRow extends StatelessWidget {
  const _SoftRow({required this.icon, required this.tone, required this.child, this.trailing});

  final IconData icon;
  final SoftTone tone;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 16, 14),
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(24),
        boxShadow: dark ? null : softCardShadow,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTile(icon: icon, tone: tone, size: 42, filled: true),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(padding: const EdgeInsets.only(top: 2), child: child),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class _OpenedTile extends StatelessWidget {
  const _OpenedTile({required this.capsule, required this.label, this.onCancel});

  final Capsule capsule;
  final String label;

  /// Yours and still on its way: call it off.
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final t = _info(capsule.surpriseType);
    return _SoftRow(
      icon: t.icon,
      tone: t.tone,
      trailing: onCancel == null
          ? null
          : IconButton(tooltip: context.l10n.surCallOff, icon: const AppIcon(AppIcons.close), onPressed: onCancel),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: context.tt.labelMedium?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          CapsuleBody(
            capsule: capsule,
            textStyle: context.tt.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

/// Full-screen unwrap: the box shakes, bursts open with confetti, and the
/// surprise appears.
Future<void> unwrapSurprise(BuildContext context, WidgetRef ref, Capsule c) async {
  await Navigator.of(context).push(
    PageRouteBuilder<void>(
      opaque: false,
      barrierColor: Colors.black54,
      pageBuilder: (_, _, _) => _UnwrapView(capsule: c),
      transitionsBuilder: (_, a, _, child) => FadeTransition(opacity: a, child: child),
    ),
  );
}

class _UnwrapView extends ConsumerStatefulWidget {
  const _UnwrapView({required this.capsule});

  final Capsule capsule;

  @override
  ConsumerState<_UnwrapView> createState() => _UnwrapViewState();
}

class _UnwrapViewState extends ConsumerState<_UnwrapView> {
  final _confetti = ConfettiController(duration: const Duration(seconds: 2));
  bool _open = false;

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  Future<void> _unwrap() async {
    if (_open) return;
    hapticMedium();
    setState(() => _open = true);
    _confetti.play();
    await ref.read(backendProvider).markCapsuleOpened(widget.capsule.id);
  }

  @override
  Widget build(BuildContext context) {
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(child: GestureDetector(onTap: () => Navigator.pop(context))),
            Padding(
              padding: const EdgeInsets.all(Space.l),
              child: AnimatedSwitcher(
                duration: 450.ms,
                transitionBuilder: (child, a) => ScaleTransition(
                  scale: CurvedAnimation(parent: a, curve: Curves.easeOutBack),
                  child: child,
                ),
                child: _open
                    ? Container(
                        key: const ValueKey('open'),
                        padding: const EdgeInsets.all(Space.l),
                        decoration: BoxDecoration(
                          color: context.cc.card,
                          borderRadius: BorderRadius.circular(Radii.card),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              context.l10n.surFrom(name, ref.watch(pairModeProvider).warm),
                              style: context.tt.titleMedium?.copyWith(color: context.cc.muted),
                            ),
                            const SizedBox(height: Space.m),
                            CapsuleBody(
                              capsule: widget.capsule,
                              center: true,
                              textStyle: context.tt.titleLarge?.copyWith(height: 1.35),
                            ),
                            const SizedBox(height: Space.l),
                            CloserButton(
                              label: context.l10n.surHeartBack,
                              icon: AppIcons.favoriteFilled,
                              kind: CloserButtonKind.accent,
                              onPressed: () async {
                                final ok = await runAction(
                                  context,
                                  () => ref.read(backendProvider).sendTap(kind: 'love'),
                                );
                                if (ok && context.mounted) Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                      )
                    : GestureDetector(
                        key: const ValueKey('box'),
                        onTap: _unwrap,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const GiftBox(size: 140),
                            const SizedBox(height: Space.m),
                            Text(context.l10n.surTap, style: context.tt.titleLarge?.copyWith(color: Colors.white)),
                          ],
                        ),
                      ),
              ),
            ),
            Align(
              child: ConfettiWidget(
                confettiController: _confetti,
                blastDirectionality: BlastDirectionality.explosive,
                numberOfParticles: 30,
                colors: const [Brand.pink, Brand.purple, Brand.amber, Colors.white],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Create a surprise of one type, now or at a random moment later.
class NewSurpriseScreen extends ConsumerStatefulWidget {
  const NewSurpriseScreen({required this.type, super.key});

  final SurpriseType type;

  @override
  ConsumerState<NewSurpriseScreen> createState() => _NewSurpriseScreenState();
}

class _NewSurpriseScreenState extends ConsumerState<NewSurpriseScreen> {
  final _text = TextEditingController();
  String? _photo;
  String? _gift;
  bool _later = false;
  bool _busy = false;
  bool get _dirty => !_busy && (_text.text.trim().isNotEmpty || _photo != null || _gift != null);

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    setState(() => _busy = true);
    final now = DateTime.now();
    // "Surprise them": a random moment in the next 24 h, never in the middle
    // of the night (09:00–22:00 on their clock: they may live elsewhere).
    var at = now;
    if (_later) {
      final r = math.Random();
      final zone = ref.read(partnerProvider).value?.timezone;
      final known = zone != null && zone.isNotEmpty && zone != 'UTC';
      for (var i = 0; i < 20; i++) {
        final t = now.add(Duration(minutes: 30 + r.nextInt(24 * 60 - 30)));
        final theirs = known ? wallClockIn(zone, t) : t;
        if (theirs.hour >= 9 && theirs.hour < 22) {
          at = t;
          break;
        }
      }
      if (at == now) at = now.add(const Duration(hours: 3));
    } else {
      // "Now" a little in the past: a phone clock running fast would
      // otherwise seal it for minutes, with no push until it opened.
      at = now.subtract(const Duration(minutes: 5));
    }
    final backend = ref.read(backendProvider);
    final ok = await runAction(context, () async {
      final envelope = Capsule(
        id: '',
        kind: CapsuleKind.surprise,
        authorId: '',
        forUid: '',
        surpriseType: widget.type,
        createdAt: now,
        unlockAt: at,
      );
      // Before the upload: nothing is put in storage for one that's refused.
      checkCapsule(
        envelope,
        CapsuleContent(text: _text.text.trim(), photoPath: _photo, giftId: _gift),
        reasonsWritten: 0,
      );
      final photo = _photo == null ? null : await backend.uploadPhoto(_photo!);
      await backend.sendCapsule(envelope, CapsuleContent(text: _text.text.trim(), photoPath: photo, giftId: _gift));
    });
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      hapticMedium();
      showToast(context, _later ? context.l10n.surScheduled : context.l10n.surSentToast);
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final t = _info(widget.type);
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    return DiscardGuard(
      isDirty: () => _dirty,
      what: DiscardWhat.surprise,
      child: Scaffold(
        body: Stack(
          children: [
            // Figma: the mascot sits in the bottom-right corner of the page.
            if (!keyboardOpen)
              PositionedDirectional(
                end: 22,
                bottom: 0,
                child: IgnorePointer(
                  child: Image.asset('assets/together/streak_mascot.png', width: 96, height: 106)
                      .animate(onPlay: loopUnlessStill(context, reverse: true))
                      .moveY(begin: 0, end: -5, duration: 1800.ms, curve: Curves.easeInOut),
                ),
              ),
            Column(
              children: [
                PlainPageHeader(
                  title: context.l10n.content(t.title),
                  titleSize: 24,
                  titleIcon: IconTile(icon: t.icon, tone: t.tone, size: 36, filled: true),
                ),
                Expanded(child: _form(context, name)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Two rows that slide sideways: one under the other, the ideas pushed
  /// everything else off the screen.
  Widget _complimentIdeas() {
    Widget row(int first) => Row(
      children: [
        for (var i = first; i < compliments.length; i += 2)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: ChoiceChip(
              label: Text(context.l10n.content(compliments[i])),
              selected: _text.text == context.l10n.content(compliments[i]),
              onSelected: (_) => setState(() => _text.text = context.l10n.content(compliments[i])),
            ),
          ),
      ],
    );
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      // Up to the screen's edges, past the page's own margin.
      clipBehavior: Clip.none,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [row(0), row(1)]),
    );
  }

  Widget _form(BuildContext context, String name) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 140),
      children: [
        ...switch (widget.type) {
          SurpriseType.note => [_NoteCard(controller: _text, hint: context.l10n.surNoteFor(name))],
          SurpriseType.photo => [
            PhotoField(path: _photo, onChanged: (p) => setState(() => _photo = p), label: context.l10n.surPickPhoto),
            const SizedBox(height: Space.s),
            TextField(
              controller: _text,
              maxLength: 200,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(hintText: context.l10n.surMessage),
            ),
          ],
          SurpriseType.compliment => [
            TextField(
              controller: _text,
              maxLength: 300,
              maxLines: 3,
              minLines: 1,
              onChanged: (_) => setState(() {}),
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(hintText: context.l10n.surCompliment),
            ),
            const SizedBox(height: Space.s),
            Text(context.l10n.surOrPick, style: context.tt.titleSmall),
            const SizedBox(height: Space.xs),
            _complimentIdeas(),
          ],
          SurpriseType.gift => [
            GridView.count(
              crossAxisCount: 4,
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children: [
                for (final g in VirtualGift.all)
                  Semantics(
                    button: true,
                    selected: _gift == g.id,
                    label: context.l10n.content(g.name),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(Radii.small + 4),
                      onTap: () => setState(() => _gift = g.id),
                      child: AnimatedContainer(
                        duration: 200.ms,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: _gift == g.id ? context.cc.accentTint : context.cc.card,
                          borderRadius: BorderRadius.circular(Radii.small + 4),
                          border: Border.all(color: _gift == g.id ? context.cc.accent : Colors.transparent, width: 2),
                        ),
                        child: AnimatedScale(
                          scale: _gift == g.id ? 1.2 : 1,
                          duration: 200.ms,
                          child: Text(g.emoji, style: const TextStyle(fontSize: 34)),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            if (VirtualGift.byId(_gift) case final g?) ...[
              const SizedBox(height: Space.s),
              Text(context.l10n.content(g.name), textAlign: TextAlign.center, style: context.tt.titleMedium),
            ],
            const SizedBox(height: Space.s),
            TextField(
              controller: _text,
              maxLength: 200,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(hintText: context.l10n.surMessage),
            ),
          ],
        },
        PageSectionTitle(context.l10n.commonWhen, top: 22),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _WhenOption(
                  icon: AppIcons.boltFilled,
                  tone: SoftTone.violet,
                  label: context.l10n.surNow,
                  selected: !_later,
                  onTap: () => setState(() => _later = false),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _WhenOption(
                  icon: AppIcons.casino,
                  tone: SoftTone.yellow,
                  label: context.l10n.surThem,
                  selected: _later,
                  onTap: () => setState(() => _later = true),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            _later ? context.l10n.surRandom(name) : context.l10n.surStraight(name),
            style: context.tt.bodySmall?.copyWith(color: context.cc.muted, fontSize: 12.5),
          ),
        ),
        const SizedBox(height: 22),
        PillButton(
          label: _later ? context.l10n.surSchedule : context.l10n.surSend,
          icon: AppIcons.cardGiftcard,
          color: _giftPink,
          height: 54,
          loading: _busy,
          onPressed: _send,
        ),
      ],
    );
  }
}

/// Figma "secret note screen": a white card tilted a touch, holding a cream
/// writing area, with the count under it on the right.
class _NoteCard extends StatefulWidget {
  const _NoteCard({required this.controller, required this.hint});

  final TextEditingController controller;
  final String hint;

  @override
  State<_NoteCard> createState() => _NoteCardState();
}

class _NoteCardState extends State<_NoteCard> {
  static const _max = 500;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final paper = dark ? SoftTone.yellow.fill(context) : const Color(0xFFFFF6E2);
    final ink = dark ? Colors.white : const Color(0xFF4A3B22);
    return Transform.rotate(
      angle: -1.6 * math.pi / 180,
      child: Container(
        padding: const EdgeInsets.fromLTRB(9, 9, 9, 8),
        decoration: BoxDecoration(
          color: context.cc.card,
          borderRadius: BorderRadius.circular(24),
          boxShadow: dark ? null : softCardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(color: paper, borderRadius: BorderRadius.circular(18)),
              child: TextField(
                controller: widget.controller,
                minLines: 5,
                maxLines: 10,
                maxLength: _max,
                autofocus: true,
                onChanged: (_) => setState(() {}),
                textCapitalization: TextCapitalization.sentences,
                style: context.tt.bodyLarge?.copyWith(color: ink, fontWeight: FontWeight.w600, height: 1.4),
                cursorColor: context.cs.primary,
                decoration: InputDecoration(
                  hintText: widget.hint,
                  hintStyle: context.tt.bodyLarge?.copyWith(
                    color: ink.withValues(alpha: 0.75),
                    fontWeight: FontWeight.w600,
                  ),
                  filled: false,
                  counterText: '',
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  contentPadding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 6),
              child: Text(
                '${context.l10n.digits(widget.controller.text.characters.length)}/${context.l10n.digits(_max)}',
                style: context.tt.labelSmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "When?" choice card: icon square on top, bold label under it; the
/// selected one is lavender with a violet ring and a check.
class _WhenOption extends StatelessWidget {
  const _WhenOption({
    required this.icon,
    required this.tone,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final SoftTone tone;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final radius = BorderRadius.circular(22);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        constraints: const BoxConstraints(minHeight: 100),
        decoration: BoxDecoration(
          color: selected ? SoftTone.violet.fill(context) : context.cc.card,
          borderRadius: radius,
          border: Border.all(color: selected ? context.cs.primary : Colors.transparent, width: 1.8),
          boxShadow: dark || selected ? null : softCardShadow,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: radius,
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 12, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: selected ? context.cc.card : tone.fill(context),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: AppIcon(
                      selected ? AppIcons.check : icon,
                      size: 20,
                      color: selected ? context.cs.primary : tone.ink(context),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(label, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700, fontSize: 14.5)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
