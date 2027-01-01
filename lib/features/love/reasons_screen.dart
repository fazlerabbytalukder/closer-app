import 'dart:async';
import 'dart:convert';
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
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pink used by the cards on these screens (Figma "100 reasons screen").
const _pinkGradient = LinearGradient(colors: [Color(0xFFFF8CC6), Color(0xFFFFA9D3)]);
const _pinkShadow = [BoxShadow(color: Color(0x66FF5C9E), blurRadius: 30, offset: Offset(0, 18), spreadRadius: -12)];

/// Deep pink of the newest reason's number badge.
const _deepPink = Color(0xFFD81B60);

/// "100 reasons I love you": both write reasons for each other; one of
/// your person's reasons opens for you every day.
class ReasonsScreen extends ConsumerWidget {
  const ReasonsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(capsulesProvider).hasValue) {
      return Scaffold(
        body: Column(
          children: [
            PlainPageHeader(
              title: ref.watch(pairModeProvider) == PairMode.couple
                  ? context.l10n.reasonsLove
                  : context.l10n.reasonsSpecial,
              titleSize: 22,
            ),
            const Expanded(child: SkeletonList()),
          ],
        ),
      );
    }
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final mode = ref.watch(pairModeProvider);
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Column(
          children: [
            PlainPageHeader(
              title: mode == PairMode.couple ? context.l10n.reasonsLove : context.l10n.reasonsSpecial,
              titleSize: 22,
            ),
            _SoftTabs(labels: [context.l10n.commonFrom(name), context.l10n.rsByYou]),
            const Expanded(child: TabBarView(children: [_ForMe(), _ByMe()])),
          ],
        ),
      ),
    );
  }
}

/// Two text tabs with a short rounded violet bar under the selected one.
class _SoftTabs extends StatelessWidget {
  const _SoftTabs({required this.labels});

  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(fontFamily: AppTheme.fontFamily, fontSize: 15, fontWeight: FontWeight.w700);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TabBar(
        tabs: [for (final l in labels) Tab(height: 44, child: FitText(l, alignment: Alignment.center))],
        dividerColor: Colors.transparent,
        labelPadding: const EdgeInsets.symmetric(horizontal: 8),
        labelColor: context.cs.primary,
        unselectedLabelColor: context.cs.onSurface.withValues(alpha: 0.8),
        labelStyle: style,
        unselectedLabelStyle: style.copyWith(fontWeight: FontWeight.w700),
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        indicator: _ShortBarIndicator(color: context.cs.primary),
        indicatorSize: TabBarIndicatorSize.tab,
      ),
    );
  }
}

class _ShortBarIndicator extends Decoration {
  const _ShortBarIndicator({required this.color});

  final Color color;

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) => _ShortBarPainter(color);
}

class _ShortBarPainter extends BoxPainter {
  _ShortBarPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final size = configuration.size!;
    const w = 30.0;
    const h = 4.0;
    final rect = Rect.fromLTWH(offset.dx + (size.width - w) / 2, offset.dy + size.height - h - 2, w, h);
    canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(h)), Paint()..color = color);
  }
}

// ---------------------------------------------------------------------------
// From your person
// ---------------------------------------------------------------------------

class _ForMe extends ConsumerWidget {
  const _ForMe();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(authUidProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final now = ref.watch(clockProvider).value ?? DateTime.now();
    final all =
        (ref.watch(capsulesProvider).value ?? const <Capsule>[])
            .where((c) => c.kind == CapsuleKind.reason && c.forUid == me)
            .toList()
          ..sort((a, b) => a.unlockAt.compareTo(b.unlockAt));
    final unlocked = all.where((c) => c.isUnlocked(now)).toList();
    final waiting = all.where((c) => !c.isUnlocked(now)).toList();
    final fresh = unlocked.where((c) => c.openedAt == null).toList();

    if (all.isEmpty) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          _PinkEmptyCard(
            badge: AppIcons.favoriteFilled,
            title: context.l10n.rsNone,
            body: context.l10n.rsNoneBody(name),
          ),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        _ProgressHeader(
          revealed: unlocked.length,
          total: all.length,
          next: waiting.isEmpty ? null : waiting.first.unlockAt,
          now: now,
          name: name,
        ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.06, end: 0),
        const SizedBox(height: 12),
        for (final c in fresh) ...[
          _SealedReason(capsule: c, number: unlocked.indexOf(c) + 1),
          const SizedBox(height: 12),
        ],
        if (unlocked.length > fresh.length) PageSectionTitle(context.l10n.rsSoFar, top: 8),
        for (final c in unlocked.reversed.where((c) => c.openedAt != null))
          _ReasonCard(capsule: c, number: unlocked.indexOf(c) + 1),
      ],
    );
  }
}

/// Pink progress card: ring with the count, "N of 100 reasons", and the
/// white mascot peeking in on the right.
class _ProgressHeader extends StatelessWidget {
  const _ProgressHeader({
    required this.revealed,
    required this.total,
    required this.next,
    required this.now,
    required this.name,
  });

  final int revealed;
  final int total;
  final DateTime? next;
  final DateTime now;
  final String name;

  @override
  Widget build(BuildContext context) {
    final n = next;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: _pinkGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: _pinkShadow,
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            end: -6,
            bottom: -26,
            child: Image.asset('assets/home/progress_mascot.png', width: 96, height: 88, matchTextDirection: true),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 20, 96, 20),
            child: Row(
              children: [
                SizedBox(
                  width: 62,
                  height: 62,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: revealed / Capsule.maxReasons),
                    duration: 900.ms,
                    curve: Curves.easeOutCubic,
                    builder: (_, v, child) => CustomPaint(painter: _RingPainter(v), child: child),
                    child: Center(
                      child: Text(
                        context.l10n.digits(revealed),
                        style: TextStyle(
                          fontFamily: AppTheme.displayFamily,
                          fontVariations: AppTheme.displayVariations,
                          fontWeight: FontWeight.w600,
                          fontSize: 22,
                          color: Brand.ink,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.l10n.rsOf(context.l10n.digits(revealed), context.l10n.digits(Capsule.maxReasons)),
                        style: TextStyle(
                          fontFamily: AppTheme.displayFamily,
                          fontVariations: AppTheme.displayVariations,
                          fontWeight: FontWeight.w600,
                          fontSize: 19,
                          height: 1.2,
                          color: Brand.ink,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        n == null
                            ? context.l10n.rsMore(name)
                            : context.l10n.rsWaiting(
                                context.l10n.digits(total - revealed),
                                opensWhen(n, now, context.l10n) ?? '',
                              ),
                        style: TextStyle(
                          fontFamily: AppTheme.fontFamily,
                          fontWeight: FontWeight.w700,
                          fontSize: 13.5,
                          height: 1.35,
                          color: Brand.ink.withValues(alpha: 0.82),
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

/// Pale ring with an ink progress arc and four ink dots, as on the Figma
/// progress card.
class _RingPainter extends CustomPainter {
  const _RingPainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 7.0;
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 - stroke / 2 - 1;
    canvas
      ..drawCircle(c, r + stroke / 2, Paint()..color = const Color(0x33FFFFFF))
      ..drawCircle(
        c,
        r,
        Paint()
          ..color = const Color(0xFFFFD3E8)
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke,
      );
    if (progress > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: c, radius: r),
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        Paint()
          ..color = Brand.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..strokeCap = StrokeCap.round,
      );
    }
    final dot = Paint()..color = Brand.ink;
    for (var i = 0; i < 4; i++) {
      final a = -math.pi / 2 + i * math.pi / 2;
      canvas.drawCircle(c + Offset(math.cos(a), math.sin(a)) * r, 4, dot);
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.progress != progress;
}

/// Today's unopened reason: tap to flip it open.
class _SealedReason extends ConsumerStatefulWidget {
  const _SealedReason({required this.capsule, required this.number});

  final Capsule capsule;
  final int number;

  @override
  ConsumerState<_SealedReason> createState() => _SealedReasonState();
}

class _SealedReasonState extends ConsumerState<_SealedReason> {
  bool _open = false;

  Future<void> _reveal() async {
    hapticMedium();
    setState(() => _open = true);
    await ref.read(backendProvider).markCapsuleOpened(widget.capsule.id);
  }

  @override
  Widget build(BuildContext context) {
    final fg = context.cs.onSurface;
    return AnimatedSwitcher(
      duration: 500.ms,
      transitionBuilder: (child, a) => ScaleTransition(
        scale: CurvedAnimation(parent: a, curve: Curves.easeOutBack),
        child: child,
      ),
      child: _open
          ? _ReasonCard(
              key: const ValueKey('open'),
              capsule: widget.capsule,
              number: widget.number,
              highlight: true,
              bottomGap: false,
            )
          : Material(
              key: const ValueKey('sealed'),
              color: SoftTone.pink.fill(context),
              borderRadius: BorderRadius.circular(24),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: _reveal,
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 12, 14),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(color: context.cc.card, borderRadius: BorderRadius.circular(15)),
                        child: AppIcon(AppIcons.mail, size: 24, color: SoftTone.pink.ink(context))
                            .animate(onPlay: loopUnlessStill(context, reverse: true))
                            .scaleXY(begin: 1, end: 1.1, duration: 800.ms, curve: Curves.easeInOut),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.l10n.rsHere(context.l10n.digits(widget.number)),
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                color: fg,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              context.l10n.rsTap,
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontWeight: FontWeight.w600,
                                fontSize: 13.5,
                                color: fg.withValues(alpha: 0.85),
                              ),
                            ),
                          ],
                        ),
                      ),
                      AppIcon(AppIcons.chevronRight, color: fg, size: 26),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}

/// White reason card: round number badge, the reason in bold and its date.
class _ReasonCard extends StatelessWidget {
  const _ReasonCard({
    required this.capsule,
    required this.number,
    super.key,
    this.highlight = false,
    this.bottomGap = true,
  });

  final Capsule capsule;
  final int number;

  /// Just opened: deep pink badge instead of violet.
  final bool highlight;
  final bool bottomGap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: bottomGap ? 12 : 0),
      child: _WhiteCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _NumberBadge(number: number, color: highlight ? _deepPink : Brand.royal),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CapsuleBody(
                    capsule: capsule,
                    textStyle: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      height: 1.35,
                      color: context.cs.onSurface,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    context.l10n.date('d MMMM yyyy').format(capsule.unlockAt),
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: context.cc.muted,
                    ),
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

class _WhiteCard extends StatelessWidget {
  const _WhiteCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 16, 16, 16),
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(24),
        boxShadow: dark ? null : softCardShadow,
      ),
      child: child,
    );
  }
}

class _NumberBadge extends StatelessWidget {
  const _NumberBadge({required this.number, required this.color});

  final int number;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            '#${context.l10n.digits(number)}',
            style: const TextStyle(
              fontFamily: AppTheme.fontFamily,
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}

/// Big pink card with the whole white mascot and a round white badge on it
/// (Figma "written by you screen" empty state).
class _PinkEmptyCard extends StatelessWidget {
  const _PinkEmptyCard({required this.badge, required this.title, required this.body, this.action, this.onAction});

  final IconData badge;
  final String title;
  final String body;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 28),
      decoration: BoxDecoration(
        gradient: _pinkGradient,
        borderRadius: BorderRadius.circular(32),
        boxShadow: _pinkShadow,
      ),
      child: Column(
        children: [
          SizedBox(
            width: 128,
            height: 128,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset('assets/together/streak_mascot.png', width: 116, height: 128)
                    .animate(onPlay: loopUnlessStill(context, reverse: true))
                    .moveY(begin: 0, end: -5, duration: 1600.ms, curve: Curves.easeInOut),
                PositionedDirectional(
                  end: -6,
                  bottom: 6,
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [BoxShadow(color: Color(0x33C2185B), blurRadius: 12, offset: Offset(0, 4))],
                    ),
                    child: AppIcon(badge, size: 21, color: _deepPink),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTheme.displayFamily,
              fontVariations: AppTheme.displayVariations,
              fontWeight: FontWeight.w600,
              fontSize: 23,
              height: 1.2,
              color: Brand.ink,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            body,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontWeight: FontWeight.w600,
              fontSize: 14.5,
              height: 1.4,
              color: Brand.ink.withValues(alpha: 0.85),
            ),
          ),
          if (action != null) ...[
            const SizedBox(height: 20),
            SizedBox(
              width: 156,
              child: PillButton(label: action!, height: 48, onPressed: onAction),
            ),
          ],
        ],
      ),
    ).animate().fadeIn(duration: 400.ms).scaleXY(begin: 0.96, end: 1, curve: Curves.easeOut);
  }
}

// ---------------------------------------------------------------------------
// Written by you
// ---------------------------------------------------------------------------

class _ByMe extends ConsumerWidget {
  const _ByMe();

  /// Idea chips and their Figma tints.
  static List<(String, SoftTone)> _ideas(BuildContext context) => [
    (context.l10n.rsI1, SoftTone.pink),
    (context.l10n.rsI2, SoftTone.violet),
    (context.l10n.rsI3, SoftTone.mint),
    (context.l10n.rsI4, SoftTone.yellow),
    (context.l10n.rsI5, SoftTone.blue),
  ];

  /// A reason that was written but not sent (sheet swiped away, or sending
  /// failed) is kept on the phone, per account: the next sheet opens with it,
  /// even after the app was closed. It keeps the id the reason is sent
  /// under, so one that went out just as the app was closed (Firestore keeps
  /// the write and sends it later) is recognised and not offered again.
  /// `tried` is the text last sent under that id: a draft changed after it
  /// goes out under a new id, so the change isn't lost if the first one did
  /// arrive.
  static String _draftKey(String? uid) => 'reason_draft_v2_${uid ?? ''}';

  static Future<({String id, String text, String? tried})?> _loadDraft(String? uid) async {
    try {
      final raw = (await SharedPreferences.getInstance()).getString(_draftKey(uid));
      if (raw == null) return null;
      final m = jsonDecode(raw);
      if (m is Map && m['id'] is String && m['text'] is String) {
        return (
          id: m['id'] as String,
          text: m['text'] as String,
          tried: m['tried'] is String ? m['tried'] as String : null,
        );
      }
    } on Object catch (e) {
      debugPrint('reason draft: $e');
    }
    return null;
  }

  static Future<void> _saveDraft(String? uid, String id, String text, {String? tried}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      text.trim().isEmpty
          ? await prefs.remove(_draftKey(uid))
          : await prefs.setString(_draftKey(uid), jsonEncode({'id': id, 'text': text, 'tried': ?tried}));
    } on Object catch (e) {
      debugPrint('reason draft: $e');
    }
  }

  static String _newId() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    final r = math.Random.secure();
    return String.fromCharCodes(List.generate(20, (_) => chars.codeUnitAt(r.nextInt(chars.length))));
  }

  Future<void> _add(BuildContext context, WidgetRef ref, List<Capsule> mine) async {
    final uid = ref.read(authUidProvider).value;
    var draft = await _loadDraft(uid);
    final sent = ref.read(capsulesProvider).value ?? const <Capsule>[];
    if (draft != null && sent.any((c) => c.id == draft!.id)) {
      // It went out after all.
      await _saveDraft(uid, draft.id, '');
      draft = null;
    }
    if (!context.mounted) return;
    var id = draft?.id ?? _newId();
    final ctrl = TextEditingController(text: draft?.text ?? '');
    final text = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      // The pink strip draws its own handle and starts at the rounded top.
      showDragHandle: false,
      backgroundColor: context.cc.card,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
      builder: (ctx) => _AddReasonSheet(number: mine.length + 1, controller: ctrl, ideas: _ideas(ctx)),
    );
    disposeAfterRoute(ctrl);
    final tried = draft?.tried;
    if (text == null || text.isEmpty) {
      await _saveDraft(uid, id, ctrl.text, tried: tried);
      return;
    }
    if (tried != null && tried != text) id = _newId();
    await _saveDraft(uid, id, text, tried: text);
    if (!context.mounted) return;
    final now = DateTime.now();
    final unlockAt = Capsule.nextReasonUnlock(mine, now, timezone: ref.read(partnerProvider).value?.timezone);
    final ok = await runAction(
      context,
      () => ref
          .read(backendProvider)
          .sendCapsule(
            Capsule(id: id, kind: CapsuleKind.reason, authorId: '', forUid: '', createdAt: now, unlockAt: unlockAt),
            CapsuleContent(text: text),
          ),
    );
    if (ok) unawaited(_saveDraft(uid, id, ''));
    if (ok && context.mounted) {
      hapticMedium();
      showToast(
        context,
        context.l10n.rsToast(
          opensIn(unlockAt, now, l10n: context.l10n),
          context.l10n.partnerName(ref.read(partnerNameProvider)),
          ref.read(pairModeProvider).warm,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(authUidProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final now = ref.watch(clockProvider).value ?? DateTime.now();
    final mine =
        (ref.watch(capsulesProvider).value ?? const <Capsule>[])
            .where((c) => c.kind == CapsuleKind.reason && c.authorId == me)
            .toList()
          ..sort((a, b) => a.unlockAt.compareTo(b.unlockAt));
    final full = mine.length >= Capsule.maxReasons;
    final read = mine.where((c) => c.openedAt != null).length;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: full ? null : _AddButton(onTap: () => _add(context, ref, mine)),
      body: mine.isEmpty
          ? ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
              children: [
                _PinkEmptyCard(
                  badge: AppIcons.edit,
                  title: context.l10n.rsFirst,
                  body: context.l10n.rsFirstBody(name),
                  action: context.l10n.rsAdd,
                  onAction: () => _add(context, ref, mine),
                ),
              ],
            )
          : ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
              children: [
                _WrittenSummary(written: mine.length, read: read, name: name),
                const SizedBox(height: 12),
                for (final (i, c) in mine.indexed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _WrittenCard(
                      capsule: c,
                      number: i + 1,
                      now: now,
                      name: name,
                      onDelete: c.isUnlocked(now)
                          ? null
                          : () async {
                              final ok = await confirm(
                                context,
                                title: context.l10n.rsDelete,
                                body: context.l10n.rsDeleteBody(name),
                                ok: context.l10n.chatDelete,
                                destructive: true,
                              );
                              if (ok && context.mounted) {
                                await runAction(context, () => ref.read(backendProvider).deleteCapsule(c.id));
                              }
                            },
                    ),
                  ),
              ],
            ),
    );
  }
}

/// Pink summary strip: progress bar of reasons written, and how many your
/// person has read.
class _WrittenSummary extends StatelessWidget {
  const _WrittenSummary({required this.written, required this.read, required this.name});

  final int written;
  final int read;
  final String name;

  @override
  Widget build(BuildContext context) {
    final fg = context.cs.onSurface;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(color: SoftTone.pink.fill(context), borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.rsWritten(
              context.l10n.digits(written),
              context.l10n.digits(Capsule.maxReasons),
              context.l10n.digits(read),
              name,
            ),
            style: TextStyle(fontFamily: AppTheme.fontFamily, fontWeight: FontWeight.w700, fontSize: 14.5, color: fg),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: written / Capsule.maxReasons),
              duration: 800.ms,
              curve: Curves.easeOutCubic,
              builder: (_, v, _) =>
                  LinearProgressIndicator(value: v, minHeight: 8, backgroundColor: context.cc.card, color: _deepPink),
            ),
          ),
        ],
      ),
    );
  }
}

/// One of your reasons: violet number badge, the text, its delivery status
/// and a delete button while it is still waiting.
class _WrittenCard extends StatelessWidget {
  const _WrittenCard({
    required this.capsule,
    required this.number,
    required this.now,
    required this.name,
    required this.onDelete,
  });

  final Capsule capsule;
  final int number;
  final DateTime now;
  final String name;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final read = capsule.openedAt != null;
    final delivered = capsule.isUnlocked(now);
    final (icon, tone, status) = read
        ? (AppIcons.doneAll, SoftTone.mint, context.l10n.rsRead(name))
        : delivered
        ? (AppIcons.markEmailUnread, SoftTone.pink, context.l10n.rsDelivered)
        : (AppIcons.schedule, SoftTone.violet, opensIn(capsule.unlockAt, now, l10n: context.l10n));
    return _WhiteCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _NumberBadge(number: number, color: Brand.royal),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CapsuleBody(
                  capsule: capsule,
                  textStyle: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    height: 1.35,
                    color: context.cs.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 10, 4),
                  decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(999)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppIcon(icon, size: 14, color: tone.ink(context), twoTone: true),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          status,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                            color: tone.ink(context),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (onDelete != null)
            IconButton(
              tooltip: context.l10n.chatDelete,
              visualDensity: VisualDensity.compact,
              icon: AppIcon(AppIcons.delete, color: context.cc.muted, size: 21),
              onPressed: onDelete,
            ),
        ],
      ),
    );
  }
}

/// White floating pill "+ Add a reason" with a soft violet glow.
class _AddButton extends StatelessWidget {
  const _AddButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final fg = context.cs.primary;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        boxShadow: dark
            ? null
            : [
                BoxShadow(
                  color: Brand.royal.withValues(alpha: 0.28),
                  blurRadius: 24,
                  offset: const Offset(0, 10),
                  spreadRadius: -6,
                ),
              ],
      ),
      child: Material(
        color: context.cc.card,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppIcon(AppIcons.add, size: 22, color: fg),
                const SizedBox(width: 8),
                Text(
                  context.l10n.rsAdd,
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: fg,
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

/// Figma "written by you add screen": pink header strip with "Reason #N"
/// and the mascot, a violet-outlined field, pastel idea chips and a violet
/// "Add reason" pill.
class _AddReasonSheet extends StatelessWidget {
  const _AddReasonSheet({required this.number, required this.controller, required this.ideas});

  final int number;
  final TextEditingController controller;
  final List<(String, SoftTone)> ideas;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: context.cs.primary, width: 1.6),
    );
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Pink header strip.
            Container(
              height: 78,
              decoration: const BoxDecoration(gradient: _pinkGradient),
              child: Stack(
                children: [
                  PositionedDirectional(
                    end: 4,
                    bottom: -28,
                    child: Image.asset(
                      'assets/home/progress_mascot.png',
                      width: 88,
                      height: 80,
                      matchTextDirection: true,
                    ),
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: Container(
                      margin: const EdgeInsets.only(top: 10),
                      width: 40,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    start: 20,
                    bottom: 16,
                    child: Text(
                      context.l10n.rsNumber(context.l10n.digits(number)),
                      style: TextStyle(
                        fontFamily: AppTheme.displayFamily,
                        fontVariations: AppTheme.displayVariations,
                        fontWeight: FontWeight.w600,
                        fontSize: 24,
                        color: Brand.ink,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: controller,
                    autofocus: true,
                    maxLength: CapsuleContent.maxReason,
                    maxLines: 4,
                    minLines: 2,
                    textCapitalization: TextCapitalization.sentences,
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontWeight: FontWeight.w700,
                      fontSize: 15.5,
                      color: context.cs.onSurface,
                    ),
                    decoration: InputDecoration(
                      hintText: context.l10n.rsWhy,
                      hintStyle: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontWeight: FontWeight.w700,
                        fontSize: 15.5,
                        color: context.cc.muted,
                      ),
                      filled: true,
                      fillColor: context.cc.card,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      border: border,
                      enabledBorder: border,
                      focusedBorder: border.copyWith(borderSide: BorderSide(color: context.cs.primary, width: 2)),
                      counterStyle: TextStyle(
                        fontFamily: AppTheme.fontFamily,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                        color: context.cc.muted,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 10,
                    children: [
                      for (final (label, tone) in ideas)
                        Material(
                          color: tone.fill(context),
                          shape: const StadiumBorder(),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () {
                              controller
                                ..text = label.replaceAll('…', ' ')
                                ..selection = TextSelection.collapsed(offset: controller.text.length);
                            },
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              child: Text(
                                label,
                                style: TextStyle(
                                  fontFamily: AppTheme.fontFamily,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13,
                                  color: dark ? Colors.white : Brand.ink,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  PillButton(
                    label: context.l10n.rsAddBtn,
                    onPressed: () => Navigator.pop(context, controller.text.trim()),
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
