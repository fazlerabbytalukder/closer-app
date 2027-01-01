import 'dart:async';
import 'dart:math' as math;

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/data/content.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_credit.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/loader.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/send/send_screen.dart' show captureToFile;
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

/// Daily question: answer privately, partner's answer stays locked until
/// both answered, then a flip reveal (F4).
/// Where a question sits in the pair's year: "Day 72 of 365 · Food & kitchen"
/// (from year 2: "Year 2 · Day 5 of 365 · …"). [short] drops "of 365".
/// Empty for questions written before days and themes existed.
String questionJourney(DailyQuestion q, {bool short = false, AppLocalizations? l10n}) {
  final l = l10n ?? englishL10n;
  final perYear = packById(q.packId).questions.length;
  final plan = q.planDay(perYear: perYear);
  return [
    if (plan != null && plan.year > 1) l.qYear(l.digits(plan.year)),
    if (plan != null)
      if (short) l.qDay(l.digits(plan.day)) else l.qDayOf(l.digits(plan.day), l.digits(perYear)),
    if (questionTheme(q.questionId) case final theme?) l.content(theme),
  ].join(' · ');
}

class QuestionScreen extends ConsumerStatefulWidget {
  const QuestionScreen({super.key, this.choosePack = false});

  /// Opens with the pack picker up (from "your partner wants to try Spicy").
  final bool choosePack;

  @override
  ConsumerState<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends ConsumerState<QuestionScreen> {
  final _ctrl = TextEditingController();
  final _shareKey = GlobalKey();
  bool _busy = false;

  /// Changing a locked-in answer (allowed until the partner answers too).
  bool _editing = false;

  @override
  void initState() {
    super.initState();
    if (!widget.choosePack) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(showQuestionPacks(context));
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_ctrl.text.trim().isEmpty) return;
    final current = ref.read(todayQuestionProvider).value;
    final wasAnswered = current != null && current.myAnswer != null && !current.revealed;
    setState(() => _busy = true);
    final ok = await runAction(context, () => ref.read(backendProvider).submitAnswer(_ctrl.text, question: current));
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      hapticMedium();
      FocusScope.of(context).unfocus();
      // An edit only if an answer was already locked in (a stale flag from a
      // revealed question doesn't count); either way editing is over.
      final wasEditing = _editing && wasAnswered;
      setState(() => _editing = false);
      if (wasEditing) showToast(context, context.l10n.qUpdated);
    }
  }

  Future<void> _share() async {
    final text = context.l10n.qShare(ref.read(pairModeProvider).post, AppConfig.siteUrl);
    final path = await captureToFile(_shareKey, pixelRatio: 2.5);
    await SharePlus.instance.share(ShareParams(files: [XFile(path)], text: text));
  }

  @override
  Widget build(BuildContext context) {
    final q = ref.watch(todayQuestionProvider).value;
    final me = ref.watch(meProvider).value;
    final partner = ref.watch(partnerProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    if (q == null || me == null) {
      return const HeaderPage(body: SkeletonPage());
    }
    final answered = q.myAnswer != null;
    final partnerUid = q.answeredBy.firstWhere((u) => u != me.uid, orElse: () => '');
    final partnerAnswered = partnerUid.isNotEmpty;
    // Editing ends by itself if the partner answers meanwhile (then it's revealed).
    final editing = _editing && answered && !q.revealed;
    final pack = packById(q.packId);
    final journey = questionJourney(q, l10n: context.l10n);

    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: ClockFade(
        child: ListView(
          padding: const EdgeInsets.only(bottom: Space.xl),
          children: [
            VioletPageHeader(
              title: '${pack.emoji} ${context.l10n.content(pack.title)}',
              actions: [
                HeaderIconButton(
                  icon: AppIcons.tune,
                  tooltip: context.l10n.qChangePack,
                  onTap: () => showQuestionPacks(context),
                ),
                HeaderIconButton(
                  icon: AppIcons.history,
                  tooltip: context.l10n.togPast,
                  onTap: () => context.push('/question/history'),
                ),
              ],
              // Pink question card on the header edge (Figma "everyday
              // question"). It is also the card that gets shared.
              child: RepaintBoundary(
                key: _shareKey,
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF9CCB),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: const [
                      BoxShadow(color: Color(0x40FF5C9E), blurRadius: 30, offset: Offset(0, 16), spreadRadius: -12),
                    ],
                  ),
                  child: Stack(
                    children: [
                      PositionedDirectional(
                        end: 6,
                        top: q.revealed ? 8 : null,
                        bottom: q.revealed ? null : 6,
                        child: Image.asset('assets/together/streak_mascot.png', width: 76, height: 84),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(999)),
                              child: Text(
                                // Nobody (or only one of them) answered it yesterday,
                                // so it came back: say so, or it looks like a repeat.
                                q.carried ? context.l10n.qStillOpen : context.l10n.qOfDay,
                                style: context.tt.labelSmall?.copyWith(
                                  color: const Color(0xFFC2185B),
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.6,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsetsDirectional.only(end: 80),
                              child: Text(
                                context.l10n.content(q.text),
                                style: context.tt.headlineSmall?.copyWith(color: Brand.ink, fontSize: 22, height: 1.25),
                              ),
                            ),
                            if (journey.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Padding(
                                padding: const EdgeInsetsDirectional.only(end: 80),
                                child: Text(
                                  journey,
                                  style: context.tt.labelMedium?.copyWith(
                                    color: const Color(0xFF7A1640),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                            if (q.revealed) ...[
                              const SizedBox(height: 14),
                              _AnswerBubble(
                                name: me.displayName,
                                photo: me.photoUrl,
                                text: q.answers[me.uid] ?? q.myAnswer ?? '',
                                mine: true,
                              ),
                              const SizedBox(height: 10),
                              _AnswerBubble(
                                name: name,
                                photo: partner?.photoUrl,
                                text: q.answers[partnerUid] ?? '',
                              ).animate().flipV(begin: -0.5, duration: 600.ms, curve: Curves.easeOutBack),
                              const SizedBox(height: 14),
                              const AppCredit(),
                            ] else
                              const SizedBox(height: 8),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (!answered || editing) ...[
                    if (partnerAnswered && !editing) ...[
                      _LockedAnswer(
                        label: q.answeredEarlier.contains(partnerUid)
                            ? context.l10n.qEarlier(name)
                            : context.l10n.qAnswered(name),
                      ),
                      const SizedBox(height: 12),
                    ],
                    Container(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                      decoration: BoxDecoration(
                        color: context.cc.card,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: dark ? null : softCardShadow,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          TextField(
                            controller: _ctrl,
                            maxLines: 4,
                            minLines: 2,
                            maxLength: 280,
                            textCapitalization: TextCapitalization.sentences,
                            style: context.tt.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                            decoration: InputDecoration(
                              hintText: context.l10n.qHint,
                              hintStyle: context.tt.bodyLarge?.copyWith(
                                color: context.cc.muted,
                                fontWeight: FontWeight.w600,
                              ),
                              counterText: '',
                              filled: false,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            onChanged: (_) => setState(() {}),
                          ),
                          Text(
                            '${context.l10n.digits(_ctrl.text.length)}/${context.l10n.digits(280)}',
                            style: context.tt.labelSmall?.copyWith(
                              color: context.cc.muted,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    PillButton(
                      label: editing ? context.l10n.qUpdate : context.l10n.missLock,
                      icon: editing ? AppIcons.check : AppIcons.lock,
                      loading: _busy,
                      onPressed: _ctrl.text.trim().isEmpty ? null : _submit,
                    ),
                    if (editing)
                      TextButton(
                        onPressed: () => setState(() => _editing = false),
                        child: Text(context.l10n.commonCancel),
                      ),
                  ] else if (!q.revealed) ...[
                    _AnswerBubble(
                      name: me.displayName,
                      label: context.l10n.chatYou,
                      photo: me.photoUrl,
                      text: q.myAnswer!,
                      mine: true,
                      onPage: true,
                    ),
                    // Changeable until $name answers; then both are revealed as they are.
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton.icon(
                        onPressed: () => setState(() {
                          _editing = true;
                          _ctrl
                            ..text = q.myAnswer!
                            ..selection = TextSelection.collapsed(offset: q.myAnswer!.length);
                        }),
                        icon: const AppIcon(AppIcons.edit, size: 18),
                        label: Text(context.l10n.qEditMine),
                      ),
                    ),
                    const SizedBox(height: 4),
                    _LockedAnswer(label: context.l10n.commonWaitingFor(name), icon: AppIcons.hourglassTop),
                    const SizedBox(height: 14),
                    PillButton(
                      label: context.l10n.qNudge(name),
                      icon: AppIcons.notificationsActive,
                      onPressed: () async {
                        final ok = await runAction(context, () => ref.read(backendProvider).sendTap());
                        if (ok && context.mounted) {
                          showToast(context, context.l10n.qNudged(name, ref.read(pairModeProvider).warm));
                        }
                      },
                    ),
                  ] else ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        for (final (i, e) in ['😍', '😂', '🥺', '🔥', '🤯'].indexed) ...[
                          if (i > 0) const SizedBox(width: 10),
                          _ReactionTile(
                            emoji: e,
                            onTap: () async {
                              hapticSoft();
                              final ok = await runAction(context, () => ref.read(backendProvider).sendTap(kind: e));
                              if (ok && context.mounted) showToast(context, context.l10n.qReacted(e));
                            },
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 16),
                    PillButton(label: context.l10n.qShareCard, icon: AppIcons.iosShare, onPressed: _share),
                  ],
                  const SizedBox(height: 16),
                  Text(
                    partner == null
                        ? ''
                        : q.carried && !q.revealed
                        ? context.l10n.qStayOpen
                        : context.l10n.qArrives,
                    textAlign: TextAlign.center,
                    style: context.tt.bodySmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w700),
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

/// An answer: white card with their photo (or initial: on pink for you, on
/// violet for your partner), the name in small muted text and the answer in
/// bold.
class _AnswerBubble extends StatelessWidget {
  const _AnswerBubble({
    required this.name,
    required this.text,
    this.label,
    this.photo,
    this.mine = false,
    this.onPage = false,
  });

  final String name;

  /// Shown in place of [name] ("You"); the initial is still [name]'s.
  final String? label;
  final String? photo;
  final String text;
  final bool mine;

  /// On the page background (white with a soft shadow) rather than on the
  /// pink card.
  final bool onPage;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    // On the pink card the colours stay light in dark mode too (it is shared
    // as an image).
    final bg = onPage ? context.cc.card : Colors.white;
    final ink = onPage ? context.cs.onSurface : Brand.ink;
    final initial = name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();
    return Container(
      width: double.infinity,
      padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 14, 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
        boxShadow: onPage && !dark ? softCardShadow : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(shape: BoxShape.circle, color: mine ? const Color(0xFFFF8CC6) : Brand.royal),
            child: photo != null && photo!.isNotEmpty
                ? SizedBox.expand(child: AppImage(photo))
                : Text(
                    initial,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14),
                  ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label ?? name,
                  style: context.tt.labelSmall?.copyWith(
                    color: onPage ? context.cc.muted : const Color(0xFF5B5675),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  text,
                  textDirection: writtenDirection(text),
                  style: context.tt.bodyLarge?.copyWith(color: ink, fontWeight: FontWeight.w700, height: 1.35),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Mint card standing in for the partner's hidden answer: faint text bars
/// and a white pill with a lock (Figma "Sam answered — answer to unlock").
class _LockedAnswer extends StatelessWidget {
  const _LockedAnswer({required this.label, this.icon = AppIcons.lock});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final bar = SoftTone.mint.icon.withValues(alpha: 0.18);
    Widget line(double widthFactor) => FractionallySizedBox(
      alignment: AlignmentDirectional.centerStart,
      widthFactor: widthFactor,
      child: Container(
        height: 10,
        decoration: BoxDecoration(color: bar, borderRadius: BorderRadius.circular(999)),
      ),
    );
    return Semantics(
      label: label,
      child: Container(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        decoration: BoxDecoration(color: SoftTone.mint.fill(context), borderRadius: BorderRadius.circular(22)),
        child: Stack(
          alignment: Alignment.center,
          children: [
            ExcludeSemantics(
              child: Column(
                children: [line(0.55), const SizedBox(height: 14), line(0.85), const SizedBox(height: 14), line(0.65)],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: context.cc.card,
                borderRadius: BorderRadius.circular(999),
                boxShadow: const [BoxShadow(color: Color(0x1A0F8F80), blurRadius: 10, offset: Offset(0, 4))],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppIcon(icon, size: 16, color: context.cs.onSurface),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.tt.labelMedium?.copyWith(fontWeight: FontWeight.w700),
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

/// White rounded-square reaction button with a big emoji.
class _ReactionTile extends StatelessWidget {
  const _ReactionTile({required this.emoji, required this.onTap});

  final String emoji;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Semantics(
      button: true,
      label: context.l10n.qReact(emoji),
      child: DecoratedBox(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), boxShadow: dark ? null : softCardShadow),
        child: Material(
          color: context.cc.card,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: SizedBox(
              width: 52,
              height: 48,
              child: Center(child: Text(emoji, style: const TextStyle(fontSize: 24))),
            ),
          ),
        ),
      ),
    );
  }
}

/// "2026-12-03" → "3 Dec 2026" (left as is if it isn't a date key).
String _historyDate(BuildContext context, String key) {
  final d = DateTime.tryParse(key);
  return d == null ? key : context.l10n.date('d MMM yyyy').format(d);
}

class QuestionHistoryScreen extends ConsumerWidget {
  const QuestionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final past = ref.watch(pastQuestionsProvider).value ?? const <DailyQuestion>[];
    final me = ref.watch(meProvider).value;
    final partner = ref.watch(partnerProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final dark = Theme.of(context).brightness == Brightness.dark;
    // A full page: older ones may remain (loaded at the end of the list).
    final window = ref.watch(pastQuestionsWindowProvider);
    final more = past.length >= window;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PlainPageHeader(title: context.l10n.togPast, boxed: true),
          Expanded(
            child: past.isEmpty
                ? EmptyState(emoji: '🗂️', title: context.l10n.qNoPast, body: context.l10n.qNoPastBody)
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                    itemCount: past.length + (more ? 1 : 0),
                    separatorBuilder: (_, _) => const SizedBox(height: Space.m),
                    itemBuilder: (context, i) {
                      if (i == past.length) return _LoadOlderQuestions(key: ValueKey(window));
                      final q = past[i];
                      final partnerUid = q.answers.keys.firstWhere((k) => k != me?.uid, orElse: () => '');
                      return CloserCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              // "3 Dec 2026 · Day 72 · Food & kitchen"
                              [
                                _historyDate(context, q.date),
                                questionJourney(q, short: true, l10n: context.l10n),
                              ].where((s) => s.isNotEmpty).join(' · '),
                              style: context.tt.labelSmall?.copyWith(
                                color: context.cc.muted,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(context.l10n.content(q.text), style: context.tt.titleMedium),
                            const SizedBox(height: Space.s),
                            _AnswerBubble(
                              name: me?.displayName ?? '',
                              label: context.l10n.chatYou,
                              photo: me?.photoUrl,
                              text: q.answers[me?.uid] ?? '—',
                              mine: true,
                              onPage: dark,
                            ),
                            const SizedBox(height: Space.s),
                            _AnswerBubble(
                              name: name,
                              photo: partner?.photoUrl,
                              text: q.answers[partnerUid] ?? '—',
                              onPage: dark,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

/// End of the history while older questions may remain: asks for the next
/// page once built.
class _LoadOlderQuestions extends ConsumerStatefulWidget {
  const _LoadOlderQuestions({super.key});

  @override
  ConsumerState<_LoadOlderQuestions> createState() => _LoadOlderQuestionsState();
}

class _LoadOlderQuestionsState extends ConsumerState<_LoadOlderQuestions> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final loaded = ref.read(pastQuestionsProvider).value?.length ?? 0;
      if (loaded >= ref.read(pastQuestionsWindowProvider)) ref.read(pastQuestionsWindowProvider.notifier).grow();
    });
  }

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(vertical: 16),
    child: Center(child: AppLoader()),
  );
}

/// Picks what kind of questions the pair gets, over the page it's opened from.
Future<void> showQuestionPacks(BuildContext context) =>
    showAppSheet<void>(context, builder: (_) => const _QuestionPacksSheet());

/// Pack picker (Plus). Spicy requires the 18+ confirmation.
class _QuestionPacksSheet extends ConsumerWidget {
  const _QuestionPacksSheet();

  /// Outline icon and colour per pack (Figma "question packs screen").
  static (IconData, SoftTone) _look(String id) => switch (id) {
    'everyday' => (AppIcons.wbSunny, SoftTone.yellow),
    'deep' => (AppIcons.darkMode, SoftTone.blue),
    'longDistance' => (AppIcons.flight, SoftTone.mint),
    'bestFriends' => (AppIcons.people, SoftTone.violet),
    'spicy' => (AppIcons.localFireDepartment, SoftTone.pink),
    _ => (AppIcons.style, SoftTone.violet),
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plus = ref.watch(isPlusProvider);
    final mode = ref.watch(pairModeProvider);
    // The pack the pair picked (next question comes from it), not the pack of
    // today's question, which was set before any switch today.
    final pair = ref.watch(pairProvider).value;
    final picked = pair?.questionPack;
    final me = ref.watch(meProvider).value;
    final partner = ref.watch(partnerProvider).value;
    final partnerName = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final packs = questionPacks.where((p) => p.modes.contains(mode)).toList();
    final current = packs.any((p) => p.id == picked) ? picked : ref.watch(todayQuestionProvider).value?.packId;

    Future<void> choose(QuestionPack p, {required bool locked}) async {
      if (locked) {
        await context.push('/paywall?from=packs');
        return;
      }
      if (p.adultsOnly && !(me?.ageConfirmed18 ?? false)) {
        final ok = await confirm(context, title: context.l10n.q18, body: context.l10n.q18Body, ok: context.l10n.q18Ok);
        if (!ok || !context.mounted) return;
        await ref.read(backendProvider).setAgeConfirmed(confirmed: true);
      }
      if (!context.mounted) return;
      // Both have to be 18+: if the partner hasn't confirmed, offer to ask them
      // (a push that opens this screen for them) instead of failing.
      if (p.adultsOnly && partner != null && !partner.ageConfirmed18) {
        final ask = await confirm(
          context,
          title: context.l10n.qConfirmToo(partnerName),
          body: context.l10n.qConfirmBody(context.l10n.content(p.title), partnerName),
          ok: context.l10n.qAsk(partnerName),
        );
        if (!ask || !context.mounted) return;
        String? reason;
        final sent = await runAction(context, () async => reason = await ref.read(backendProvider).askAdultConfirm());
        if (!sent || !context.mounted) return;
        showToast(context, switch (reason) {
          'sent' => context.l10n.qAskedNow(partnerName),
          'already' => context.l10n.qConfirmed(partnerName, context.l10n.content(p.title)),
          'night' => context.l10n.qNight(partnerName),
          _ => context.l10n.qAlreadyAsked(partnerName),
        }, icon: reason == 'sent' ? null : AppIcons.info);
        return;
      }
      final today = ref.read(todayQuestionProvider).value;
      final done = await runAction(context, () => ref.read(backendProvider).setQuestionPack(p.id));
      if (done && context.mounted) {
        // Today's question switches too if neither of them has answered it yet.
        final later = today != null && today.answeredBy.isNotEmpty && today.packId != p.id;
        showToast(
          context,
          later
              ? context.l10n.qPackNext(context.l10n.content(p.title))
              : context.l10n.qPackOn(context.l10n.content(p.title)),
        );
        Navigator.pop(context);
      }
    }

    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
            child: SoftSheetHeader(
              icon: const AppIcon(AppIcons.tune),
              title: context.l10n.qPacks,
              subtitle: context.l10n.qPacksBody,
            ),
          ),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 14),
              child: Column(
                children: [
                  for (final (i, p) in packs.indexed) ...[
                    if (i > 0) const SizedBox(height: 4),
                    _PackRow(
                      pack: p,
                      look: _look(p.id),
                      selected: current == p.id,
                      progress: pair?.packProgress(p.id, perYear: p.questions.length),
                      locked: p.plus && !plus,
                      onTap: () => choose(p, locked: p.plus && !plus),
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

/// One pack: tinted icon tile, bold title (+ 18+ tag), description, a
/// lavender "N questions" pill, and a violet check / empty ring / Plus badge.
class _PackRow extends StatelessWidget {
  const _PackRow({
    required this.pack,
    required this.look,
    required this.selected,
    required this.locked,
    required this.onTap,
    this.progress,
  });

  final QuestionPack pack;
  final (IconData, SoftTone) look;
  final bool selected;

  /// Where the pair is in this pack's year; null = not started.
  final ({int day, int year})? progress;
  final bool locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (icon, tone) = look;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? SoftTone.violet.fill(context) : Colors.transparent,
        borderRadius: BorderRadius.circular(22),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 14, 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconTile(icon: icon, tone: tone, size: 48, filled: true),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              context.l10n.content(pack.title),
                              style: context.tt.titleMedium?.copyWith(fontSize: 18),
                            ),
                          ),
                          if (pack.adultsOnly) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                              decoration: BoxDecoration(
                                color: SoftTone.pink.fill(context),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                '18+',
                                style: context.tt.labelSmall?.copyWith(
                                  color: SoftTone.pink.ink(context),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        context.l10n.content(pack.description),
                        style: context.tt.bodyMedium?.copyWith(color: context.cc.muted, height: 1.35),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                        decoration: BoxDecoration(
                          color: selected ? context.cc.card : SoftTone.violet.fill(context),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(switch (progress) {
                          null => context.l10n.qCount(context.l10n.digits(pack.questions.length)),
                          (day: final d, year: 1) => context.l10n.qDayOf(
                            context.l10n.digits(d),
                            context.l10n.digits(pack.questions.length),
                          ),
                          (day: final d, year: final y) => context.l10n.qYearDay(
                            context.l10n.digits(y),
                            context.l10n.digits(d),
                            context.l10n.digits(pack.questions.length),
                          ),
                        }, style: context.tt.labelSmall?.copyWith(fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: selected
                      ? Container(
                          width: 20,
                          height: 20,
                          decoration: const BoxDecoration(color: Brand.royal, shape: BoxShape.circle),
                          child: const AppIcon(AppIcons.check, size: 13, color: Colors.white),
                        )
                      : locked
                      ? Transform.rotate(
                          angle: math.pi / 12,
                          child: const AppIcon(AppIcons.workspacePremiumFilled, color: Brand.amber),
                        )
                      : Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: const Color(0xFFC9BDF5), width: 1.6),
                          ),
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
