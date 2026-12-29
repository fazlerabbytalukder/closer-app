import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Asks where the new game's questions come from, then starts it and opens
/// it. "My questions" and "Mix" need at least one question of your own.
Future<void> startGameFlow(BuildContext context, WidgetRef ref, {bool replace = false}) async {
  final mine = ref.read(myQuestionsProvider).value ?? const <MyQuestion>[];
  final source = await showSoftSheet<GameSource>(
    context,
    header: const SoftSheetHeader(
      icon: AppIcon(AppIcons.trackChanges),
      title: 'Which questions?',
      subtitle: 'Your partner guesses your answers.',
      tone: SoftTone.pink,
    ),
    children: [
      SoftOptionTile(
        icon: AppIcons.autoAwesomeFilled,
        title: GameSource.duosy.label,
        subtitle: '5 of our 100 questions, new ones each time',
        onTap: () => Navigator.pop(context, GameSource.duosy),
      ),
      SoftOptionTile(
        icon: AppIcons.editNote,
        title: GameSource.mine.label,
        subtitle: mine.isEmpty ? 'Write your own questions first' : 'Pick up to 5 of yours. Ours fill the rest',
        tone: SoftTone.pink,
        onTap: () => Navigator.pop(context, GameSource.mine),
      ),
      SoftOptionTile(
        icon: AppIcons.shuffle,
        title: GameSource.mix.label,
        subtitle: mine.isEmpty ? 'Write your own questions first' : '2 of yours + 3 of ours',
        tone: SoftTone.mint,
        onTap: () => Navigator.pop(context, GameSource.mix),
      ),
    ],
  );
  if (source == null || !context.mounted) return;
  if (source != GameSource.duosy && mine.isEmpty) {
    showToast(context, 'Write a question of your own first', icon: AppIcons.editNote, tone: SoftTone.pink);
    await context.push('/games/questions');
    return;
  }
  var picked = const <String>[];
  if (source == GameSource.mine) {
    final ids = await _pickQuestions(context, mine);
    if (ids == null || !context.mounted) return;
    picked = ids;
  }
  Game? game;
  final ok = await runAction(
    context,
    () async => game = await ref.read(backendProvider).startGame(source: source, questionIds: picked),
  );
  if (!ok || game == null || !context.mounted) return;
  if (replace) {
    context.pushReplacement('/games/${game!.id}');
  } else {
    await context.push('/games/${game!.id}');
  }
}

/// Lets you tick which of your questions go in this game (up to 5).
/// Null when closed.
Future<List<String>?> _pickQuestions(BuildContext context, List<MyQuestion> mine) {
  const max = 5;
  // Ready to go: the newest ones are ticked.
  final chosen = <String>{for (final q in mine.take(max)) q.id};
  return showAppSheet<List<String>>(
    context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setSheet) {
        final fill = max - chosen.length;
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(ctx).height * 0.8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
                  child: Text(
                    'Pick up to $max',
                    style: ctx.tt.titleLarge?.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                  child: Text(
                    fill > 0 ? '${chosen.length} picked · $fill of ours make it 5' : '5 picked · all yours',
                    style: ctx.tt.bodySmall?.copyWith(color: ctx.cc.muted, fontWeight: FontWeight.w600),
                  ),
                ),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      for (final q in mine)
                        CheckboxListTile(
                          visualDensity: VisualDensity.compact,
                          value: chosen.contains(q.id),
                          title: Text(q.text, style: ctx.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                          subtitle: Text(q.options.join(' · '), maxLines: 1, overflow: TextOverflow.ellipsis),
                          // Full: only unticking is possible.
                          onChanged: !chosen.contains(q.id) && chosen.length >= max
                              ? null
                              : (on) => setSheet(() => on == true ? chosen.add(q.id) : chosen.remove(q.id)),
                        ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                  child: PillButton(
                    label: chosen.isEmpty ? 'Pick at least one' : 'Start game',
                    height: 50,
                    onPressed: chosen.isEmpty ? null : () => Navigator.pop(ctx, chosen.toList()),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}

// ------------------------------------------------------------ my questions

/// The questions you wrote about yourself, with your answer to each.
class MyQuestionsScreen extends ConsumerWidget {
  const MyQuestionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(myQuestionsProvider);
    final name = ref.watch(partnerNameProvider);
    final list = async.value ?? const <MyQuestion>[];
    return Scaffold(
      floatingActionButton: SoftFab(
        onTap: () => context.push('/games/questions/new'),
        icon: AppIcons.add,
        label: 'New question',
      ),
      body: Column(
        children: [
          const PlainPageHeader(title: 'My questions', boxed: true),
          Expanded(
            child: !async.hasValue
                ? const SkeletonList()
                : list.isEmpty
                ? EmptyState(
                    emoji: '✍️',
                    title: 'Ask about yourself',
                    body: 'Write questions only you know the answer to. $name guesses them in a game.',
                  )
                : ListView(
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 100),
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 2, bottom: 12),
                        child: Text(
                          'Only you can see these. $name meets them in a game.',
                          style: context.tt.bodySmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w600),
                        ),
                      ),
                      for (final q in list)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: CloserCard(
                            onTap: () => context.push('/games/questions/${q.id}'),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(q.text, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 6,
                                  children: [
                                    for (var i = 0; i < q.options.length; i++)
                                      _OptionChip(text: q.options[i], correct: i == q.answer),
                                  ],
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

class _OptionChip extends StatelessWidget {
  const _OptionChip({required this.text, required this.correct});

  final String text;
  final bool correct;

  @override
  Widget build(BuildContext context) {
    final tone = correct ? SoftTone.mint : SoftTone.violet;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(15)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (correct) ...[
            AppIcon(AppIcons.check, size: 14, color: tone.ink(context), twoTone: true),
            const SizedBox(width: 4),
          ],
          // A long answer goes on to the next line.
          Flexible(
            child: Text(
              text,
              style: context.tt.labelMedium?.copyWith(
                color: correct ? tone.ink(context) : null,
                fontWeight: correct ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Writes or edits one of your questions: the question, 2 to 4 options and
/// which one is true for you.
class MyQuestionEditor extends ConsumerStatefulWidget {
  const MyQuestionEditor({super.key, this.questionId});

  /// Null for a new question.
  final String? questionId;

  @override
  ConsumerState<MyQuestionEditor> createState() => _MyQuestionEditorState();
}

/// Ideas for a first question: tapping one fills in the question and its
/// options; you still mark your own answer.
const _examples = <(String, List<String>)>[
  ('My favourite street food is…', ['Fuchka', 'Chotpoti', 'Jhalmuri', 'Kebab']),
  ('My dream car is…', ['Something fast', 'Something classic', 'Electric', 'I’d rather not drive']),
  ('The song stuck in my head lately is…', ['A love song', 'An old classic', 'Something new', 'A movie song']),
  ('When I can’t sleep I…', ['Scroll my phone', 'Listen to music', 'Overthink', 'Get a snack']),
  ('My biggest pet peeve is…', ['Loud chewing', 'Being late', 'Slow replies', 'Messy rooms']),
  ('The first thing I do after waking up is…', ['Check my phone', 'Drink water', 'Snooze', 'Pray or stretch']),
  ('My favourite childhood memory is about…', ['A holiday', 'School friends', 'Family time', 'A pet']),
  ('If I could only eat one dish forever…', ['Biryani', 'Pizza', 'Rice and curry', 'Noodles']),
];

class _MyQuestionEditorState extends ConsumerState<MyQuestionEditor> {
  final _text = TextEditingController();
  final _options = [TextEditingController(), TextEditingController()];
  int? _answer;
  bool _loaded = false;
  bool _saving = false;

  MyQuestion? get _existing => widget.questionId == null
      ? null
      : (ref.read(myQuestionsProvider).value ?? const <MyQuestion>[])
            .where((q) => q.id == widget.questionId)
            .firstOrNull;

  @override
  void dispose() {
    _text.dispose();
    for (final c in _options) {
      c.dispose();
    }
    super.dispose();
  }

  void _load() {
    if (_loaded) return;
    final q = _existing;
    if (widget.questionId != null && q == null) return; // still loading
    _loaded = true;
    if (q == null) return;
    _text.text = q.text;
    for (final c in _options) {
      c.dispose();
    }
    _options
      ..clear()
      ..addAll(q.options.map((o) => TextEditingController(text: o)));
    _answer = q.answer;
  }

  void _useExample(String text, List<String> options) {
    hapticSoft();
    setState(() {
      _text.text = text;
      for (final c in _options) {
        c.dispose();
      }
      _options
        ..clear()
        ..addAll(options.map((o) => TextEditingController(text: o)));
      _answer = null;
    });
    showToast(context, 'Now tap the answer that’s true for you', icon: AppIcons.touchAppFilled, tone: SoftTone.mint);
  }

  /// Whether leaving now would lose something.
  bool get _dirty {
    final q = _existing;
    if (q == null) return [_text, ..._options].any((c) => c.text.trim().isNotEmpty);
    return _loaded &&
        (_text.text != q.text || _answer != q.answer || !listEquals([for (final c in _options) c.text], q.options));
  }

  bool get _valid =>
      _text.text.trim().isNotEmpty &&
      _options.every((c) => c.text.trim().isNotEmpty) &&
      _answer != null &&
      _answer! < _options.length;

  String? get _problem {
    if (_text.text.trim().isEmpty) return 'Write the question';
    if (_options.any((c) => c.text.trim().isEmpty)) return 'Fill in every option';
    if (_answer == null) return 'Tap the answer that’s true for you';
    return null;
  }

  Future<void> _save() async {
    final problem = _problem;
    if (problem != null) {
      showToast(context, problem, icon: AppIcons.info, tone: SoftTone.yellow);
      return;
    }
    setState(() => _saving = true);
    final ok = await runAction(
      context,
      () => ref
          .read(backendProvider)
          .saveMyQuestion(
            MyQuestion(
              id: widget.questionId ?? '',
              authorUid: '',
              text: _text.text,
              options: [for (final c in _options) c.text],
              answer: _answer!,
            ),
          ),
    );
    if (!mounted) return;
    setState(() => _saving = false);
    if (ok) context.pop();
  }

  Future<void> _delete() async {
    final yes = await showSoftDialog(
      context,
      icon: const AppIcon(AppIcons.delete),
      title: 'Delete this question?',
      body: 'It won’t come up in games any more.',
      ok: 'Delete',
      tone: SoftTone.red,
    );
    if (yes != true || !mounted) return;
    final ok = await runAction(context, () => ref.read(backendProvider).deleteMyQuestion(widget.questionId!));
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(myQuestionsProvider);
    _load();
    final name = ref.watch(partnerNameProvider);
    final editing = widget.questionId != null;
    return DiscardGuard(
      isDirty: () => _dirty,
      what: 'this question',
      child: Scaffold(
        body: Column(
          children: [
            PlainPageHeader(
              title: editing ? 'Edit question' : 'New question',
              boxed: true,
              actions: [if (editing) CircleIconButton(icon: AppIcons.delete, tooltip: 'Delete', onTap: _delete)],
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 28),
                children: [
                  // One child whether shown or not: a list knows its children by
                  // place, so the field below moving up closed the keyboard at
                  // the first letter.
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!editing && _text.text.trim().isEmpty) ...[
                        Text(
                          'Need an idea? Tap one',
                          style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 10),
                        IdeaRow(
                          children: [
                            for (final (text, options) in _examples)
                              ActionChip(label: FitText(text), onPressed: () => _useExample(text, options)),
                          ],
                        ),
                        const SizedBox(height: Space.m),
                      ],
                    ],
                  ),
                  Text('Question', style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _text,
                    maxLength: MyQuestion.maxText,
                    minLines: 1,
                    maxLines: 3,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: softFieldDecoration(
                      context,
                      hint: 'My favourite street food is…',
                      max: MyQuestion.maxText,
                      length: _text.text.length,
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Options · tap the one that’s true for you',
                    style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$name has to guess it.',
                    style: context.tt.bodySmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: Space.s),
                  for (var i = 0; i < _options.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _OptionField(
                        controller: _options[i],
                        index: i,
                        chosen: _answer == i,
                        onChoose: () => setState(() => _answer = i),
                        onChanged: () => setState(() {}),
                        onRemove: _options.length > MyQuestion.minOptions
                            ? () => setState(() {
                                _options.removeAt(i).dispose();
                                if (_answer == i) {
                                  _answer = null;
                                } else if (_answer != null && _answer! > i) {
                                  _answer = _answer! - 1;
                                }
                              })
                            : null,
                      ),
                    ),
                  if (_options.length < MyQuestion.maxOptions)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton.icon(
                        style: TextButton.styleFrom(backgroundColor: SoftTone.violet.fill(context)),
                        onPressed: () => setState(() => _options.add(TextEditingController())),
                        icon: const AppIcon(AppIcons.add, size: 18),
                        label: const Text('Add option'),
                      ),
                    ),
                  const SizedBox(height: 22),
                  PillButton(
                    label: editing ? 'Save' : 'Add question',
                    loading: _saving,
                    onPressed: _saving ? null : _save,
                    color: _valid ? Brand.royal : Brand.royal.withValues(alpha: 0.55),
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

// ---------------------------------------------------------------- schedule

/// Pick days and a time; a game arrives on its own then, taking turns on
/// who it's about.
class GameScheduleScreen extends ConsumerStatefulWidget {
  const GameScheduleScreen({super.key});

  @override
  ConsumerState<GameScheduleScreen> createState() => _GameScheduleScreenState();
}

class _GameScheduleScreenState extends ConsumerState<GameScheduleScreen> {
  GameSchedule? _draft;
  bool _saving = false;

  Future<void> _save(GameSchedule s) async {
    if (s.enabled && s.days.isEmpty) {
      showToast(context, 'Pick at least one day', icon: AppIcons.calendarTodayFilled, tone: SoftTone.yellow);
      return;
    }
    setState(() => _saving = true);
    final ok = await runAction(context, () => ref.read(backendProvider).setGameSchedule(s));
    if (!mounted) return;
    setState(() => _saving = false);
    if (ok) {
      showToast(
        context,
        s.enabled ? 'Games will arrive ${s.daysLabel.toLowerCase()} at ${_time(context, s)}' : 'Schedule turned off',
        icon: AppIcons.eventAvailable,
        tone: SoftTone.mint,
      );
      context.pop();
    }
  }

  static String _time(BuildContext context, GameSchedule s) =>
      MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay(hour: s.hour, minute: s.minute));

  @override
  Widget build(BuildContext context) {
    final pair = ref.watch(pairProvider).value;
    final name = ref.watch(partnerNameProvider);
    // Shown and edited in this phone's time; saving stores it in this
    // phone's timezone (the server records the saver's).
    final s = _draft ?? pair?.gameSchedule.inDeviceTime(DateTime.now()) ?? const GameSchedule();
    void set(GameSchedule v) => setState(() => _draft = v);
    return Scaffold(
      body: Column(
        children: [
          const PlainPageHeader(title: 'Game schedule', boxed: true),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 28),
              children: [
                CloserCard(
                  onTap: () => set(s.copyWith(enabled: !s.enabled)),
                  child: Row(
                    children: [
                      const IconTile(icon: AppIcons.eventRepeat, tone: SoftTone.pink, size: 44, filled: true),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Send games automatically',
                              style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              'Taking turns: about you, then about $name.',
                              style: context.tt.bodySmall?.copyWith(
                                color: context.cc.muted,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SoftSwitch(
                        value: s.enabled,
                        onChanged: (v) => set(s.copyWith(enabled: v)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: Space.m),
                Opacity(
                  opacity: s.enabled ? 1 : 0.45,
                  child: IgnorePointer(
                    ignoring: !s.enabled,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Days', style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            for (var d = 0; d < 7; d++)
                              FilterChip(
                                label: Text(GameSchedule.dayNames[d]),
                                selected: s.days.contains(d),
                                onSelected: (on) =>
                                    set(s.copyWith(days: on ? {...s.days, d} : ({...s.days}..remove(d)))),
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ActionChip(
                          label: const Text('Every day'),
                          onPressed: () => set(s.copyWith(days: {0, 1, 2, 3, 4, 5, 6})),
                        ),
                        const SizedBox(height: Space.m),
                        Text('Time', style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 8),
                        CloserCard(
                          onTap: () async {
                            final t = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay(hour: s.hour, minute: s.minute),
                            );
                            if (t != null) set(s.copyWith(hour: t.hour, minute: t.minute));
                          },
                          child: Row(
                            children: [
                              const IconTile(icon: AppIcons.schedule, tone: SoftTone.violet, size: 42, filled: true),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  _time(context, s),
                                  style: context.tt.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                                ),
                              ),
                              Text(
                                'Change',
                                style: context.tt.labelLarge?.copyWith(
                                  color: context.cs.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: Space.m),
                        Text('Questions', style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 8),
                        for (final src in GameSource.values)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: SoftOptionTile(
                              icon: switch (src) {
                                GameSource.duosy => AppIcons.autoAwesomeFilled,
                                GameSource.mine => AppIcons.editNote,
                                GameSource.mix => AppIcons.shuffle,
                              },
                              title: src.label,
                              subtitle: switch (src) {
                                GameSource.duosy => '5 of our 100 questions',
                                GameSource.mine => 'Each person’s own questions (ours if they have none)',
                                GameSource.mix => '2 of their own + 3 of ours',
                              },
                              selected: s.source == src,
                              onTap: () => set(s.copyWith(source: src)),
                            ),
                          ),
                        const SizedBox(height: 4),
                        Text(
                          'A new game waits until the last one is finished.',
                          style: context.tt.bodySmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: Space.l),
                PillButton(label: 'Save', loading: _saving, onPressed: _saving ? null : () => _save(s)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// One option: a white field with a round "this is my answer" check on the
/// left (mint when chosen) and a remove button.
class _OptionField extends StatelessWidget {
  const _OptionField({
    required this.controller,
    required this.index,
    required this.chosen,
    required this.onChoose,
    required this.onChanged,
    required this.onRemove,
  });

  final TextEditingController controller;
  final int index;
  final bool chosen;
  final VoidCallback onChoose;
  final VoidCallback onChanged;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.fromLTRB(6, 4, 4, 4),
      decoration: BoxDecoration(
        color: chosen ? SoftTone.mint.fill(context) : context.cc.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: chosen ? SoftTone.mint.icon.withValues(alpha: 0.5) : context.cs.outlineVariant.withValues(alpha: 0.6),
          width: chosen ? 1.6 : 1,
        ),
      ),
      child: Row(
        children: [
          Semantics(
            button: true,
            selected: chosen,
            label: 'This is my answer',
            child: GestureDetector(
              onTap: onChoose,
              child: Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: chosen ? SoftTone.mint.icon : Colors.transparent,
                    border: chosen
                        ? null
                        : Border.all(color: dark ? Colors.white38 : const Color(0xFFC6B6FF), width: 1.6),
                  ),
                  child: chosen ? const AppIcon(AppIcons.check, size: 13, color: Colors.white) : null,
                ),
              ),
            ),
          ),
          Expanded(
            child: TextField(
              controller: controller,
              maxLength: MyQuestion.maxOption,
              textCapitalization: TextCapitalization.sentences,
              style: context.tt.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
              decoration: InputDecoration(
                hintText: 'Option ${index + 1}',
                filled: false,
                isDense: true,
                counterText: '',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
              ),
              onChanged: (_) => onChanged(),
            ),
          ),
          if (onRemove != null)
            IconButton(
              tooltip: 'Remove option',
              onPressed: onRemove,
              icon: AppIcon(AppIcons.close, size: 20, color: context.cc.muted),
            ),
        ],
      ),
    );
  }
}
