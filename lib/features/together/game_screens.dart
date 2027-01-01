import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_credit.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/send/send_screen.dart' show captureToFile;
import 'package:closer_app/features/together/game_setup_screens.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

/// Pink of the game cards (Figma "know me screen").
const _gamePink = Color(0xFFFF9CCB);

/// Deep pink for icons and the "Your turn" text.
const _deepPink = Color(0xFFD6246E);

/// Pink card with rounded corners and a soft pink glow.
class _PinkCard extends StatelessWidget {
  const _PinkCard({required this.child, this.padding = const EdgeInsets.fromLTRB(18, 18, 18, 18)});

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: _gamePink,
        borderRadius: BorderRadius.circular(28),
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x40FF6FAE), blurRadius: 24, offset: Offset(0, 12), spreadRadius: -8)],
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

/// White rounded card with the soft violet shadow.
class _WhiteCard extends StatelessWidget {
  const _WhiteCard({required this.child, this.onTap, this.padding = const EdgeInsets.all(14)});

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), boxShadow: dark ? null : softCardShadow),
      child: Material(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// One result line: mint ✓ / red ✕ circle, the question, then the answer
/// (and the wrong guess, struck through).
class _AnswerRow extends StatelessWidget {
  const _AnswerRow({required this.question, required this.answer, required this.guess});

  final String question;
  final String answer;

  /// The wrong guess, or null when it was right.
  final String? guess;

  @override
  Widget build(BuildContext context) {
    final right = guess == null;
    final tone = right ? SoftTone.mint : SoftTone.red;
    final small = context.tt.bodySmall?.copyWith(fontWeight: FontWeight.w700);
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(color: tone.fill(context), shape: BoxShape.circle),
            child: AppIcon(right ? AppIcons.check : AppIcons.close, size: 18, color: tone.ink(context), twoTone: true),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(question, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700, height: 1.3)),
                const SizedBox(height: 3),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: answer,
                        style: small?.copyWith(color: tone.ink(context)),
                      ),
                      if (!right) ...[
                        TextSpan(
                          text: '  ·  ',
                          style: small?.copyWith(color: context.cc.muted),
                        ),
                        TextSpan(
                          text: context.l10n.gameGuessed(guess!),
                          style: small?.copyWith(color: context.cc.muted, decoration: TextDecoration.lineThrough),
                        ),
                      ],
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

/// Game lobby for "How well do you know me?" (F10).
class GamesScreen extends ConsumerWidget {
  const GamesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final games = ref.watch(gamesProvider).value ?? const <Game>[];
    final me = ref.watch(authUidProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final myQuestions = ref.watch(myQuestionsProvider).value ?? const <MyQuestion>[];
    final schedule = ref.watch(pairProvider).value?.gameSchedule ?? const GameSchedule();
    return Scaffold(
      body: Column(
        children: [
          PlainPageHeader(title: context.l10n.togKnowMe, titleSize: 21),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
              children: [
                // Pink hero: target icon, title, text, violet button, mascot.
                _PinkCard(
                  padding: EdgeInsets.zero,
                  child: Stack(
                    children: [
                      PositionedDirectional(
                        end: -6,
                        bottom: -24,
                        child: Image.asset('assets/together/streak_mascot.png', width: 118, height: 131),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                              child: const AppIcon(AppIcons.trackChanges, color: _deepPink, size: 26),
                            ),
                            const SizedBox(height: 14),
                            Padding(
                              padding: const EdgeInsetsDirectional.only(end: 100),
                              child: Text(
                                context.l10n.gameAnswer5,
                                style: context.tt.headlineSmall?.copyWith(color: Brand.ink, fontSize: 24, height: 1.2),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Padding(
                              padding: const EdgeInsetsDirectional.only(end: 90),
                              child: Text(
                                context.l10n.gameSwap(name),
                                style: context.tt.bodySmall?.copyWith(color: Brand.ink, fontWeight: FontWeight.w600),
                              ),
                            ),
                            const SizedBox(height: 18),
                            Padding(
                              // Clear of the mascot, also on a small phone.
                              padding: const EdgeInsetsDirectional.only(end: 100),
                              child: SizedBox(
                                // Wider with big phone text.
                                width: (180 * context.textGrowth).clamp(180, 220),
                                child: PillButton(
                                  label: context.l10n.gameStart,
                                  height: 50,
                                  onPressed: () => startGameFlow(context, ref),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Same height side by side, whatever the text.
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: _SetupCard(
                          icon: AppIcons.editNote,
                          tone: SoftTone.pink,
                          title: context.l10n.gameMine,
                          subtitle: switch (myQuestions.length) {
                            0 => context.l10n.gameWriteOwn,
                            final n => context.l10n.gameWritten(context.l10n.digits(n)),
                          },
                          onTap: () => context.push('/games/questions'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _SetupCard(
                          icon: AppIcons.eventRepeat,
                          tone: SoftTone.violet,
                          title: context.l10n.gameSchedule,
                          subtitle: _nextGameText(context, schedule, me, name),
                          onTap: () => context.push('/games/schedule'),
                        ),
                      ),
                    ],
                  ),
                ),
                if (games.any((g) => g.status == GameStatus.done)) ...[
                  const SizedBox(height: 12),
                  _StatsCard(games: games, me: me, name: name),
                ],
                const SizedBox(height: 16),
                if (games.isEmpty)
                  Text(
                    context.l10n.gameNone,
                    textAlign: TextAlign.center,
                    style: context.tt.bodyMedium?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w600),
                  )
                else
                  for (final g in games)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _WhiteCard(
                        onTap: () => context.push('/games/${g.id}'),
                        child: Row(
                          children: [
                            IconTile(
                              icon: switch (g.status) {
                                GameStatus.done => AppIcons.emojiEvents,
                                GameStatus.cancelled => AppIcons.block,
                                _ => AppIcons.hourglassEmpty,
                              },
                              tone: switch (g.status) {
                                GameStatus.done => SoftTone.mint,
                                GameStatus.cancelled => SoftTone.red,
                                _ => SoftTone.yellow,
                              },
                              size: 44,
                              filled: true,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    g.subjectUid == me ? context.l10n.gameAboutYou : context.l10n.gameAbout(name),
                                    style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  Text(
                                    _statusText(context, g, me, name),
                                    style: context.tt.bodySmall?.copyWith(
                                      color: context.cc.muted,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (_isMyTurn(g, me))
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: SoftTone.pink.fill(context),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  context.l10n.gameYourTurn,
                                  style: context.tt.labelSmall?.copyWith(color: _deepPink, fontWeight: FontWeight.w700),
                                ),
                              ),
                          ],
                        ),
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

/// How well each of you knows the other, over every finished game.
class _StatsCard extends StatelessWidget {
  const _StatsCard({required this.games, required this.me, required this.name});

  final List<Game> games;
  final String? me;
  final String name;

  /// Share of right guesses (0–100), or null with no games yet.
  static int? _percent(Iterable<Game> gs) {
    var right = 0;
    var total = 0;
    for (final g in gs) {
      right += g.score;
      total += g.questions.length;
    }
    return total == 0 ? null : (right * 100 / total).round();
  }

  @override
  Widget build(BuildContext context) {
    final done = games.where((g) => g.status == GameStatus.done).toList();
    final iKnow = _percent(done.where((g) => g.guesserUid == me));
    final theyKnow = _percent(done.where((g) => g.subjectUid == me));
    final perfect = done.where((g) => g.questions.isNotEmpty && g.score == g.questions.length).length;
    Widget stat(String label, int? value, SoftTone tone) => Expanded(
      child: Column(
        children: [
          Text(
            value == null ? '–' : '${context.l10n.digits(value)}%',
            style: context.tt.headlineSmall?.copyWith(color: tone.ink(context), fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: context.tt.bodySmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
    return _WhiteCard(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
      child: Column(
        children: [
          Row(
            children: [
              const IconTile(icon: AppIcons.insights, tone: SoftTone.mint, size: 36, filled: true),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  context.l10n.gameScores,
                  style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Text(
                [
                  context.l10n.gameCount(done.length),
                  if (perfect > 0) context.l10n.gamePerfect(context.l10n.digits(perfect)),
                ].join(' · '),
                style: context.tt.bodySmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              stat(context.l10n.gameYouKnow(name), iKnow, SoftTone.pink),
              Container(width: 1, height: 40, color: context.cs.outlineVariant.withValues(alpha: 0.5)),
              stat(context.l10n.gameKnowsYou(name), theyKnow, SoftTone.violet),
            ],
          ),
        ],
      ),
    );
  }
}

/// Small white card: "My questions" and "Schedule".
class _SetupCard extends StatelessWidget {
  const _SetupCard({
    required this.icon,
    required this.tone,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final SoftTone tone;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _WhiteCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTile(icon: icon, tone: tone, size: 40, filled: true),
          const SizedBox(height: 10),
          Text(title, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
          Text(
            subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.tt.bodySmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

bool _isMyTurn(Game g, String? me) =>
    (g.status == GameStatus.subjectTurn && g.subjectUid == me) ||
    (g.status == GameStatus.guesserTurn && g.guesserUid == me);

/// A question's text or option: ours in the app's language, their own as
/// they wrote it.
String _questionText(BuildContext context, GameQuestion q, String text) => q.preset ? text : context.l10n.content(text);

String _statusText(BuildContext context, Game g, String? me, String name) => switch (g.status) {
  GameStatus.subjectTurn => g.subjectUid == me ? context.l10n.gameSAnswer : context.l10n.gameSWaitAnswer(name),
  GameStatus.guesserTurn => g.guesserUid == me ? context.l10n.gameSGuess(name) : context.l10n.gameSWaitGuess(name),
  GameStatus.done => context.l10n.gameSScore(context.l10n.digits(g.score), context.l10n.digits(g.questions.length)),
  GameStatus.cancelled when g.expired => context.l10n.gameSExpired,
  GameStatus.cancelled => g.cancelledBy == me ? context.l10n.gameSYou : context.l10n.gameSThey(name),
};

/// "Next: Today 9:30 PM · about you", or "Off".
String _nextGameText(BuildContext context, GameSchedule s, String? me, String name) {
  final now = DateTime.now();
  final next = s.nextRun(now);
  if (next == null) return context.l10n.commonOff;
  final day = daysBetween(now, next);
  final when = !next.isAfter(now)
      ? context.l10n.commonSoon
      : '${switch (day) {
          0 => context.l10n.homeToday,
          1 => context.l10n.commonTomorrow,
          _ => context.l10n.weekday(next.weekday % 7),
        }} ${timeOfDayText(TimeOfDay.fromDateTime(next), context.l10n)}';
  if (s.nextSubjectUid == null) return context.l10n.gameNext(when);
  return s.nextSubjectUid == me ? context.l10n.gameNextAboutYou(when) : context.l10n.gameNextAbout(when, name);
}

class GamePlayScreen extends ConsumerStatefulWidget {
  const GamePlayScreen({required this.gameId, super.key});

  final String gameId;

  @override
  ConsumerState<GamePlayScreen> createState() => _GamePlayScreenState();
}

class _GamePlayScreenState extends ConsumerState<GamePlayScreen> {
  final _answers = <int>[];
  final _confetti = ConfettiController(duration: const Duration(seconds: 2));
  final _shareKey = GlobalKey();
  bool _busy = false;
  bool _celebrated = false;

  /// Answers sent: wait for the partner.
  bool _sent = false;

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  /// The questions this person answers now: the subject skips the ones they
  /// wrote themselves (their answer is already known); the guesser gets all.
  List<int> _toAsk(Game g, String? me) => [
    for (var i = 0; i < g.questions.length; i++)
      if (g.guesserUid == me || !g.questions[i].preset) i,
  ];

  void _choose(int option) {
    hapticSoft();
    setState(() => _answers.add(option));
  }

  /// Back to the previous question (a wrong tap), its answer cleared.
  void _back() {
    if (_answers.isEmpty) return;
    hapticSoft();
    setState(_answers.removeLast);
  }

  /// All answered and checked: sent. Not sent (no connection), they stay
  /// on screen to send again.
  Future<void> _submit(Game g, List<int> toAsk) async {
    if (_busy || _sent) return;
    // Full list in question order; own questions send -1.
    final all = List<int>.filled(g.questions.length, -1);
    for (var k = 0; k < toAsk.length; k++) {
      all[toAsk[k]] = _answers[k];
    }
    setState(() => _busy = true);
    final ok = await runAction(context, () => ref.read(backendProvider).submitGameAnswers(g.id, all));
    if (!mounted) return;
    setState(() {
      _busy = false;
      _sent = _sent || ok;
    });
  }

  /// Posts the score in the chat as a normal message.
  Future<void> _sendToChat(Game g, String verdict, String name) async {
    final me = ref.read(authUidProvider).value;
    final text = g.guesserUid == me
        ? context.l10n.gameChatIScored(
            context.l10n.digits(g.score),
            context.l10n.digits(g.questions.length),
            name,
            verdict,
          )
        : context.l10n.gameChatTheyScored(
            name,
            context.l10n.digits(g.score),
            context.l10n.digits(g.questions.length),
            verdict,
          );
    final ttl = ref.read(pairProvider).value?.chatTtl;
    final ok = await runAction(context, () => ref.read(backendProvider).sendMessage(ChatDraft(text: text, ttl: ttl)));
    if (ok && mounted) showToast(context, context.l10n.gameSent, icon: AppIcons.chatBubbleFilled, tone: SoftTone.pink);
  }

  Future<void> _cancel(Game g) async {
    final yes = await showSoftDialog(
      context,
      icon: const AppIcon(AppIcons.block),
      title: context.l10n.gameCancelTitle,
      body: context.l10n.gameCancelBody,
      ok: context.l10n.gameCancel,
      cancel: context.l10n.gameKeep,
      tone: SoftTone.red,
    );
    if (yes != true || !mounted) return;
    await runAction(context, () => ref.read(backendProvider).cancelGame(g.id));
  }

  @override
  Widget build(BuildContext context) {
    final found = ref.watch(gameByIdProvider(widget.gameId));
    final g = found.value;
    final me = ref.watch(authUidProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    if (g == null) {
      return HeaderPage(
        body: found.isLoading
            ? const SkeletonPage()
            : EmptyState(emoji: '🎲', title: context.l10n.gameNotFound, body: context.l10n.gameNotFoundBody),
      );
    }
    final myTurn = _isMyTurn(g, me);
    final toAsk = _toAsk(g, me);
    final dark = Theme.of(context).brightness == Brightness.dark;
    Widget body;
    if (g.status == GameStatus.cancelled) {
      body = EmptyState(
        emoji: g.expired ? '⌛' : '🚫',
        title: g.expired ? context.l10n.gameExpired : context.l10n.gameCancelled,
        body: _statusText(context, g, me, name),
      );
    } else if (g.status == GameStatus.done) {
      if (!_celebrated && g.questions.isNotEmpty && g.score / g.questions.length >= 0.6) {
        _celebrated = true;
        WidgetsBinding.instance.addPostFrameCallback((_) => _confetti.play());
      }
      body = _results(g, me, name);
    } else if (!myTurn || _busy || _sent) {
      body = _busy
          ? EmptyState(emoji: '⏳', title: context.l10n.commonSending, body: _statusText(context, g, me, name))
          // Guesses in: the game is over, its score is on the way.
          : myTurn && g.guesserUid == me
          ? EmptyState(emoji: '🎯', title: context.l10n.gameGuessesSent, body: context.l10n.gameGetting)
          : _waiting(g, me, name);
    } else if (_answers.length >= toAsk.length) {
      // Last chance to fix a wrong tap before the answers go.
      body = ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
        children: [
          EmptyState(emoji: '✅', title: context.l10n.gameAllAnswered, body: context.l10n.gameSendThem),
          const SizedBox(height: Space.m),
          CloserButton(label: context.l10n.gameSendMine, icon: AppIcons.sendFilled, onPressed: () => _submit(g, toAsk)),
          const SizedBox(height: Space.s),
          CloserButton(
            label: context.l10n.gameChangeLast,
            icon: AppIcons.undo,
            kind: CloserButtonKind.secondary,
            onPressed: _back,
          ),
          _cancelButton(g),
        ],
      );
    } else {
      final step = _answers.length;
      final i = toAsk[step];
      final q = g.questions[i];
      final guessing = g.guesserUid == me;
      body = ListView(
        key: ValueKey(i),
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: [
          // Violet progress bar on lavender (Figma "quiz pink screen").
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              value: (step + 1) / toAsk.length,
              minHeight: 7,
              color: Brand.royal,
              backgroundColor: dark ? Colors.white.withValues(alpha: 0.12) : const Color(0xFFEDE7FF),
            ),
          ),
          const SizedBox(height: 14),
          // Pink question card with a mascot peeking in.
          _PinkCard(
            padding: EdgeInsets.zero,
            child: Stack(
              children: [
                PositionedDirectional(
                  end: 2,
                  bottom: -8,
                  child: Image.asset('assets/together/streak_mascot.png', width: 72, height: 80),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 18, 84, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        guessing
                            ? (q.preset ? context.l10n.gameAsked(name) : context.l10n.gameWhatSay(name))
                            : context.l10n.gameAboutYou,
                        style: context.tt.labelMedium?.copyWith(color: Brand.ink, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        q.preset ? q.text : context.l10n.content(q.text),
                        style: context.tt.headlineSmall?.copyWith(color: Brand.ink, fontSize: 22, height: 1.25),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          for (var o = 0; o < q.options.length; o++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _WhiteCard(
                onTap: () => _choose(o),
                padding: const EdgeInsetsDirectional.fromSTEB(16, 15, 14, 15),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        q.preset ? q.options[o] : context.l10n.content(q.options[o]),
                        style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFFC9BDF5), width: 1.6),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (step > 0)
            Center(
              child: TextButton.icon(
                onPressed: _back,
                icon: const AppIcon(AppIcons.arrowBack, size: 18),
                label: Text(context.l10n.gamePrev),
              ),
            ),
          _cancelButton(g),
        ],
      ).animate().fadeIn(duration: 250.ms).slideX(begin: 0.08);
    }
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              PlainPageHeader(title: g.subjectUid == me ? context.l10n.gameAboutYou : context.l10n.gameAbout(name)),
              Expanded(child: body),
            ],
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(confettiController: _confetti, blastDirectionality: BlastDirectionality.explosive),
          ),
        ],
      ),
    );
  }

  /// Calls the game off for both. In words: a cross in the header looked like
  /// the way out of the page.
  Widget _cancelButton(Game g) => Center(
    child: TextButton(
      style: TextButton.styleFrom(foregroundColor: context.cs.error, backgroundColor: Colors.transparent),
      onPressed: () => _cancel(g),
      child: Text(context.l10n.gameCancel),
    ),
  );

  /// The partner's turn: nothing to do here, so the way out comes first and
  /// says the game goes on.
  Widget _waiting(Game g, String? me, String name) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
      child: Column(
        children: [
          EmptyState(
            emoji: '⏳',
            title: context.l10n.commonWaitingFor(name),
            body: g.subjectUid == me ? context.l10n.gameLeaveGuess(name) : context.l10n.gameLeaveTurn,
          ),
          PillButton(
            label: context.l10n.gameLeave,
            onPressed: () => context.canPop() ? context.pop() : context.go('/home'),
          ),
          const SizedBox(height: Space.s),
          _cancelButton(g),
        ],
      ),
    ),
  );

  Widget _results(Game g, String? me, String name) {
    final share = g.questions.isEmpty ? 0.0 : g.score / g.questions.length;
    final verdict = switch (share) {
      1.0 => context.l10n.gameV1(ref.watch(pairModeProvider).emoji),
      >= 0.8 => context.l10n.gameV2,
      >= 0.6 => context.l10n.gameV3,
      >= 0.4 => context.l10n.gameV4,
      _ => context.l10n.gameV5,
    };
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        // Shared image: pink card, score in deep pink, two soft circles.
        RepaintBoundary(
          key: _shareKey,
          child: _PinkCard(
            padding: EdgeInsets.zero,
            child: Stack(
              children: [
                PositionedDirectional(
                  start: -34,
                  top: -34,
                  child: Container(
                    width: 104,
                    height: 104,
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.22), shape: BoxShape.circle),
                  ),
                ),
                PositionedDirectional(
                  end: -26,
                  bottom: -30,
                  child: Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.18), shape: BoxShape.circle),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 22, 18, 22),
                  child: Center(
                    child: Column(
                      children: [
                        Text(
                          g.guesserUid == me ? context.l10n.gameYouScored : context.l10n.gameTheyScored(name),
                          style: context.tt.titleSmall?.copyWith(color: Brand.ink, fontWeight: FontWeight.w700),
                        ),
                        Text(
                          '${context.l10n.digits(g.score)}/${context.l10n.digits(g.questions.length)}',
                          style: context.tt.displaySmall?.copyWith(
                            color: _deepPink,
                            fontSize: 56,
                            fontWeight: FontWeight.w600,
                          ),
                        ).animate().scale(duration: 600.ms, curve: Curves.elasticOut),
                        Text(verdict, style: context.tt.headlineSmall?.copyWith(color: Brand.ink, fontSize: 22)),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(999)),
                          child: Text(
                            context.l10n.togKnowMe,
                            style: context.tt.labelSmall?.copyWith(color: _deepPink, fontWeight: FontWeight.w700),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const AppCredit(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        Padding(
          padding: const EdgeInsetsDirectional.only(start: 2, bottom: 10),
          child: Text(context.l10n.gameAnswers, style: context.tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
        ),
        // All answers in one white card, split by hairlines.
        _WhiteCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (var i = 0; i < g.questions.length; i++) ...[
                if (i > 0)
                  Divider(
                    height: 1,
                    indent: 16,
                    endIndent: 16,
                    color: context.cs.outlineVariant.withValues(alpha: 0.5),
                  ),
                _AnswerRow(
                  question: _questionText(context, g.questions[i], g.questions[i].text),
                  answer: _questionText(context, g.questions[i], g.questions[i].options[g.subjectAnswers[i]]),
                  guess: g.guesses[i] == g.subjectAnswers[i]
                      ? null
                      : _questionText(context, g.questions[i], g.questions[i].options[g.guesses[i]]),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 22),
        PillButton(
          label: context.l10n.gameShare,
          icon: AppIcons.iosShare,
          glow: false,
          color: SoftTone.violet.fill(context),
          foreground: Theme.of(context).brightness == Brightness.dark ? Colors.white : Brand.royal,
          onPressed: () async {
            final text = context.l10n.gameShareText(AppConfig.siteUrl);
            final path = await captureToFile(_shareKey, pixelRatio: 2.5);
            await SharePlus.instance.share(ShareParams(files: [XFile(path)], text: text));
          },
        ),
        const SizedBox(height: 10),
        PillButton(
          label: context.l10n.gameToChat,
          icon: AppIcons.chatBubble,
          glow: false,
          color: SoftTone.pink.fill(context),
          foreground: _deepPink,
          onPressed: () => _sendToChat(g, verdict, name),
        ),
        const SizedBox(height: 10),
        PillButton(label: context.l10n.gameAgain, onPressed: () => startGameFlow(context, ref, replace: true)),
      ],
    );
  }
}
