import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Shared to-do lists (F13): tasks for you, for them or for both, with
/// due dates; tick them off together.
class TodoScreen extends ConsumerStatefulWidget {
  const TodoScreen({super.key});

  @override
  ConsumerState<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends ConsumerState<TodoScreen> {
  /// Selected list id; null = all lists.
  String? _list;
  bool _mineOnly = false;
  bool _showDone = false;

  static const _listEmojis = ['📝', '🏠', '🛒', '🧺', '✈️', '🎁', '💼', '🎉', '🐶', '💪'];

  Future<void> _editList([TodoList? existing]) async {
    final ctrl = TextEditingController(text: existing?.title ?? '');
    var emoji = existing?.emoji ?? _listEmojis.first;
    final result = await showSoftSheet<(String, String)?>(
      context,
      header: SoftSheetHeader(
        icon: const AppIcon(AppIcons.checklist),
        title: existing == null ? context.l10n.todoNewList : context.l10n.todoEditList,
        subtitle: existing == null ? context.l10n.todoNewListHint : context.l10n.todoEditListHint,
      ),
      children: [
        StatefulBuilder(
          builder: (ctx, setD) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: ctrl,
                autofocus: true,
                maxLength: TodoList.maxTitle,
                textCapitalization: TextCapitalization.sentences,
                onChanged: (_) => setD(() {}),
                decoration: softFieldDecoration(
                  ctx,
                  hint: context.l10n.todoListExample,
                  max: TodoList.maxTitle,
                  length: ctrl.text.characters.length,
                ),
              ),
              const SizedBox(height: 10),
              _Label(context.l10n.commonEmoji),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final e in _listEmojis)
                    _EmojiChoice(emoji: e, selected: emoji == e, onTap: () => setD(() => emoji = e)),
                ],
              ),
              const SizedBox(height: 14),
              PillButton(
                label: context.l10n.todoSaveList,
                height: 50,
                onPressed: () => Navigator.pop(ctx, (ctrl.text.trim(), emoji)),
              ),
              if (existing != null) ...[
                const SizedBox(height: 4),
                TextButton(
                  onPressed: () => Navigator.pop(ctx, ('', 'delete')),
                  style: TextButton.styleFrom(foregroundColor: SoftTone.red.icon),
                  child: Text(context.l10n.todoDeleteList),
                ),
              ],
            ],
          ),
        ),
      ],
    );
    disposeAfterRoute(ctrl);
    if (result == null || !mounted) return;
    final backend = ref.read(backendProvider);
    if (result.$2 == 'delete' && existing != null) {
      final yes = await confirm(
        context,
        title: context.l10n.commonDeleteNamed(existing.title),
        body: context.l10n.todoDeleteListBody,
        ok: context.l10n.chatDelete,
        destructive: true,
      );
      if (yes && mounted) {
        final ok = await runAction(context, () => backend.deleteTodoList(existing.id));
        if (ok) setState(() => _list = null);
      }
      return;
    }
    String? id;
    final ok = await runAction(
      context,
      () async => id = await backend.saveTodoList(
        TodoList(id: existing?.id ?? '', title: result.$1, emoji: result.$2, createdBy: existing?.createdBy ?? ''),
      ),
    );
    if (ok && mounted) setState(() => _list = id);
  }

  Future<void> _editTodo(List<TodoList> lists, [Todo? existing]) async {
    var listId = existing?.listId ?? _list;
    if (lists.isEmpty) {
      String? created;
      final ok = await runAction(
        context,
        () async => created = await ref
            .read(backendProvider)
            .saveTodoList(TodoList(id: '', title: context.l10n.todoTitle, createdBy: '')),
      );
      if (!ok || !mounted) return;
      listId = created;
    }
    listId ??= lists.first.id;
    if (!mounted) return;
    final saved = await showSoftSheet<bool>(
      context,
      header: SoftSheetHeader(
        icon: AppIcon(existing == null ? AppIcons.addTask : AppIcons.editNote),
        title: existing == null ? context.l10n.todoNewTask : context.l10n.todoEditTask,
        subtitle: existing == null ? context.l10n.todoForWho : null,
      ),
      children: [_TodoForm(existing: existing, listId: listId, lists: lists)],
    );
    if (saved == true && mounted) hapticSoft();
  }

  @override
  Widget build(BuildContext context) {
    if (!ref.watch(todoListsProvider).hasValue || !ref.watch(todosProvider).hasValue) {
      return SkeletonScaffold(title: context.l10n.todoTitle);
    }
    final me = ref.watch(authUidProvider).value;
    final lists = ref.watch(todoListsProvider).value ?? const <TodoList>[];
    final all = ref.watch(todosProvider).value ?? const <Todo>[];
    final now = DateTime.now();
    if (_list != null && !lists.any((l) => l.id == _list)) _list = null;
    final inScope = all.where((t) => (_list == null || t.listId == _list) && (!_mineOnly || t.isFor(me))).toList();
    final open = inScope.where((t) => !t.isDone).toList()
      ..sort((a, b) {
        final ad = a.due;
        final bd = b.due;
        if (ad == null && bd == null) return 0;
        if (ad == null) return 1;
        if (bd == null) return -1;
        return ad.compareTo(bd);
      });
    final done = inScope.where((t) => t.isDone).toList()..sort((a, b) => b.doneAt!.compareTo(a.doneAt!));
    final forMe = all.where((t) => !t.isDone && t.assignee == me).length;
    final overdue = open.where((t) => t.isOverdue(now)).length;
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    // Our own design in the app's Figma style (no frame for this screen):
    // light header, list pills, a violet progress card, white task cards
    // with round checks and who-chips, and a violet "Add a task" pill.
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              PlainPageHeader(
                title: context.l10n.todoTitle,
                titleSize: 22,
                actions: [
                  CircleIconButton(
                    icon: _mineOnly ? AppIcons.personFilled : AppIcons.peopleAlt,
                    tooltip: _mineOnly ? context.l10n.todoShowAll : context.l10n.todoShowMine,
                    onTap: () => setState(() => _mineOnly = !_mineOnly),
                  ),
                ],
              ),
              SizedBox(
                height: 58,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  padding: const EdgeInsets.fromLTRB(20, 6, 20, 10),
                  children: [
                    _ListPill(
                      label: context.l10n.commonAll,
                      selected: _list == null,
                      onTap: () => setState(() => _list = null),
                    ),
                    for (final l in lists)
                      _ListPill(
                        emoji: l.emoji,
                        label: l.title,
                        selected: _list == l.id,
                        onTap: () => setState(() => _list = l.id),
                        onLongPress: () => _editList(l),
                      ),
                    _NewListPill(onTap: _editList),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(20, 8, 20, bottomInset + 100),
                  children: [
                    if (inScope.isNotEmpty)
                      _ProgressCard(
                        open: open.length,
                        done: done.length,
                        forMe: _mineOnly ? 0 : forMe,
                        overdue: overdue,
                        mineOnly: _mineOnly,
                      ),
                    if (open.isEmpty && done.isEmpty)
                      _EmptyCard(mineOnly: _mineOnly, onAdd: () => _editTodo(lists))
                    else ...[
                      _SectionTitle(context.l10n.todoToDo, count: open.length),
                      if (open.isEmpty) const _AllDone(),
                      for (final t in open)
                        _TodoRow(
                          key: ValueKey(t.id),
                          todo: t,
                          lists: lists,
                          showList: _list == null,
                          now: now,
                          onEdit: () => _editTodo(lists, t),
                        ),
                    ],
                    if (done.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      _DoneToggle(
                        count: done.length,
                        open: _showDone,
                        onTap: () => setState(() => _showDone = !_showDone),
                      ),
                      const SizedBox(height: 10),
                      if (_showDone)
                        for (final t in done.take(50))
                          _TodoRow(
                            key: ValueKey(t.id),
                            todo: t,
                            lists: lists,
                            showList: _list == null,
                            now: now,
                            onEdit: () => _editTodo(lists, t),
                          ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          if (open.isNotEmpty || done.isNotEmpty)
            PositionedDirectional(
              end: 20,
              bottom: (bottomInset > 20 ? bottomInset : 20) + 4,
              child: _AddTaskButton(onTap: () => _editTodo(lists)),
            ),
        ],
      ),
    );
  }
}

bool _dark(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

/// List filter pill: solid violet when chosen, white with a soft lift
/// otherwise. Long-press a list to edit it.
class _ListPill extends StatelessWidget {
  const _ListPill({required this.label, required this.selected, required this.onTap, this.emoji, this.onLongPress});

  final String label;
  final String? emoji;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? Colors.white : context.cs.onSurface;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: Semantics(
        button: true,
        selected: selected,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            boxShadow: _dark(context) || selected
                ? null
                : const [BoxShadow(color: Color(0x1F6A3DF0), blurRadius: 16, offset: Offset(0, 6), spreadRadius: -6)],
          ),
          child: Material(
            color: selected ? Brand.royal : context.cc.card,
            shape: const StadiumBorder(),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              onLongPress: onLongPress,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(emoji == null ? 18 : 12, 0, 16, 0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (emoji != null) ...[
                      Text(emoji!, style: const TextStyle(fontSize: 16)),
                      const SizedBox(width: 6),
                    ],
                    Text(
                      label,
                      style: context.tt.labelLarge?.copyWith(color: fg, fontWeight: FontWeight.w700),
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

/// Lavender "+ New list" pill at the end of the list row.
class _NewListPill extends StatelessWidget {
  const _NewListPill({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = _dark(context) ? Colors.white : Brand.royal;
    return Material(
      color: SoftTone.violet.fill(context),
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 16, 0),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(AppIcons.add, size: 18, color: fg),
              const SizedBox(width: 4),
              Text(
                context.l10n.todoNewList,
                style: context.tt.labelLarge?.copyWith(color: fg, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Violet card: how many are left, what's yours or late, and a ring of
/// how much is done.
class _ProgressCard extends StatelessWidget {
  const _ProgressCard({
    required this.open,
    required this.done,
    required this.forMe,
    required this.overdue,
    required this.mineOnly,
  });

  final int open;
  final int done;
  final int forMe;
  final int overdue;
  final bool mineOnly;

  @override
  Widget build(BuildContext context) {
    final total = open + done;
    final white = Colors.white.withValues(alpha: 0.82);
    final notes = [
      if (forMe > 0) context.l10n.todoForYou(context.l10n.digits(forMe)),
      if (overdue > 0) context.l10n.todoOverdueCount(context.l10n.digits(overdue)),
    ];
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: _dark(context)
            ? null
            : const [BoxShadow(color: Color(0x596A3DF0), blurRadius: 30, offset: Offset(0, 16), spreadRadius: -12)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Brand.heroStart, Color(0xFFA77BFF)],
            ),
          ),
          child: Stack(
            children: [
              const PositionedDirectional(end: -34, top: -46, child: _Bubble(size: 140)),
              const PositionedDirectional(start: 120, bottom: -60, child: _Bubble(size: 100)),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 18, 18, 18),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            open == 0 ? context.l10n.todoAllDone : context.l10n.todoLeft(context.l10n.digits(open)),
                            style: context.tt.headlineSmall?.copyWith(fontSize: 26, color: Colors.white, height: 1.1),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            open == 0
                                ? context.l10n.todoTeamwork
                                : notes.isEmpty
                                ? (mineOnly ? context.l10n.todoJustYours : context.l10n.todoTogether)
                                : notes.join(' · '),
                            style: context.tt.bodySmall?.copyWith(fontSize: 13, color: white, height: 1.35),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 70,
                      height: 70,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0, end: total == 0 ? 0 : done / total),
                            duration: 900.ms,
                            curve: Curves.easeOutCubic,
                            builder: (_, v, _) => CircularProgressIndicator(
                              value: v,
                              strokeWidth: 8,
                              backgroundColor: Colors.white.withValues(alpha: 0.25),
                              color: Colors.white,
                              strokeCap: StrokeCap.round,
                            ),
                          ),
                          Center(
                            child: Text(
                              '${context.l10n.digits(done)}/${context.l10n.digits(total)}',
                              style: context.tt.titleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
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

/// "To do" with a small count pill.
class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {required this.count});

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 22, bottom: 12),
      child: Row(
        children: [
          Text(title, style: context.tt.titleMedium?.copyWith(fontSize: 18)),
          const SizedBox(width: 8),
          if (count > 0)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
              decoration: ShapeDecoration(color: SoftTone.violet.fill(context), shape: const StadiumBorder()),
              child: Text(
                context.l10n.digits(count),
                style: context.tt.labelMedium?.copyWith(
                  color: _dark(context) ? Colors.white : Brand.royal,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// White card with radius 22 and the soft violet lift.
class _WhiteCard extends StatelessWidget {
  const _WhiteCard({required this.child, this.padding = const EdgeInsets.all(14), this.onTap, this.radius = 22});

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: _dark(context) ? null : softCardShadow,
      ),
      child: Material(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(radius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// Nothing at all yet: a big white card with a ✅ in a lavender circle.
class _EmptyCard extends ConsumerWidget {
  const _EmptyCard({required this.mineOnly, required this.onAdd});

  final bool mineOnly;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: _WhiteCard(
        radius: 28,
        padding: const EdgeInsets.fromLTRB(24, 30, 24, 24),
        child: Column(
          children: [
            Container(
              width: 92,
              height: 92,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: SoftTone.violet.fill(context), shape: BoxShape.circle),
              child: const Text('✅', style: TextStyle(fontSize: 42)),
            ).animate().scale(begin: const Offset(0.8, 0.8), duration: 400.ms, curve: Curves.easeOutBack),
            const SizedBox(height: 18),
            Text(
              mineOnly ? context.l10n.todoNoneYou : context.l10n.todoNone,
              style: context.tt.headlineSmall?.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 6),
            Text(
              context.l10n.todoNoneBody,
              textAlign: TextAlign.center,
              style: context.tt.bodyMedium?.copyWith(color: context.cc.muted, height: 1.4),
            ),
            const SizedBox(height: 20),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                _WhoChip(label: context.l10n.chatYou, tone: SoftTone.violet, icon: AppIcons.personFilled),
                _WhoChip(
                  label: context.l10n.partnerName(ref.watch(partnerNameProvider)),
                  tone: SoftTone.pink,
                  icon: AppIcons.favoriteFilled,
                ),
                _WhoChip(label: context.l10n.todoBoth, tone: SoftTone.mint, icon: AppIcons.peopleAlt),
              ],
            ),
            const SizedBox(height: 22),
            PillButton(label: context.l10n.todoFirst, icon: AppIcons.addTask, height: 52, onPressed: onAdd),
          ],
        ),
      ),
    );
  }
}

/// Open list is empty but some are done.
class _AllDone extends StatelessWidget {
  const _AllDone();

  @override
  Widget build(BuildContext context) {
    return _WhiteCard(
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: SoftTone.mint.fill(context), borderRadius: BorderRadius.circular(15)),
            child: const Text('🎉', style: TextStyle(fontSize: 22)),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.commonAllDoneHere, style: context.tt.titleSmall),
                const SizedBox(height: 2),
                Text(context.l10n.todoTicked, style: context.tt.bodySmall?.copyWith(color: context.cc.muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "Done (n)" white pill that shows or hides the finished tasks.
class _DoneToggle extends StatelessWidget {
  const _DoneToggle({required this.count, required this.open, required this.onTap});

  final int count;
  final bool open;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Material(
        color: SoftTone.mint.fill(context),
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 10, 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppIcon(AppIcons.checkCircleFilled, size: 18, color: SoftTone.mint.ink(context)),
                const SizedBox(width: 6),
                Text(
                  context.l10n.todoDoneCount(context.l10n.digits(count)),
                  style: context.tt.labelLarge?.copyWith(
                    color: _dark(context) ? Colors.white : SoftTone.mint.icon,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(width: 2),
                AnimatedRotation(
                  turns: open ? 0.5 : 0,
                  duration: 200.ms,
                  child: AppIcon(AppIcons.expandMore, size: 20, color: SoftTone.mint.ink(context)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A task: round check, text, list / due chips and who it's for.
class _TodoRow extends ConsumerWidget {
  const _TodoRow({
    required this.todo,
    required this.lists,
    required this.showList,
    required this.now,
    required this.onEdit,
    super.key,
  });

  final Todo todo;
  final List<TodoList> lists;
  final bool showList;
  final DateTime now;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(authUidProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final t = todo;
    final list = lists.where((l) => l.id == t.listId).firstOrNull;
    final overdue = t.isOverdue(now);
    final doneByOther = t.isDone && t.doneBy != null && t.doneBy != me;
    final due = t.due;
    final dueToday = due != null && due.year == now.year && due.month == now.month && due.day == now.day;
    final chips = [
      if (showList && list != null) _MetaChip(label: '${list.emoji} ${list.title}', tone: SoftTone.violet),
      if (due != null && !t.isDone)
        _MetaChip(
          icon: overdue ? AppIcons.error : AppIcons.eventFilled,
          label: overdue
              ? context.l10n.todoOverdue(context.l10n.date('d MMM').format(due))
              : dueToday
              ? context.l10n.homeToday
              : context.l10n.date('EEE d MMM').format(due),
          tone: overdue ? SoftTone.red : (dueToday ? SoftTone.yellow : SoftTone.blue),
        ),
      if (doneByOther) _MetaChip(icon: AppIcons.check, label: context.l10n.todoDoneBy(name), tone: SoftTone.mint),
    ];
    final (whoLabel, whoTone, whoIcon) = t.assignee == null
        ? (context.l10n.todoBoth, SoftTone.mint, AppIcons.peopleAlt)
        : t.assignee == me
        ? (context.l10n.chatYou, SoftTone.violet, AppIcons.personFilled)
        : (name, SoftTone.pink, AppIcons.favoriteFilled);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AnimatedOpacity(
        duration: 250.ms,
        opacity: t.isDone ? 0.7 : 1,
        child: _WhiteCard(
          onTap: onEdit,
          padding: const EdgeInsetsDirectional.fromSTEB(8, 10, 12, 10),
          child: Row(
            children: [
              _CheckCircle(
                done: t.isDone,
                onTap: () {
                  hapticSoft();
                  runAction(context, () => ref.read(backendProvider).setTodoDone(t.id, done: !t.isDone)).ignore();
                },
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedDefaultTextStyle(
                      duration: 250.ms,
                      style: (context.tt.titleSmall ?? const TextStyle()).copyWith(
                        fontSize: 15,
                        height: 1.3,
                        decoration: t.isDone ? TextDecoration.lineThrough : null,
                        decorationColor: context.cc.muted,
                        color: t.isDone ? context.cc.muted : context.cs.onSurface,
                      ),
                      child: Text(t.text, textDirection: writtenDirection(t.text)),
                    ),
                    if (chips.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Wrap(spacing: 6, runSpacing: 6, children: chips),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _WhoChip(label: whoLabel, tone: whoTone, icon: whoIcon),
            ],
          ),
        ),
      ),
    );
  }
}

/// 44px tap area with a 26px round check: lavender ring, or solid violet
/// with a white tick when done.
class _CheckCircle extends StatelessWidget {
  const _CheckCircle({required this.done, required this.onTap});

  final bool done;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: done,
      button: true,
      label: done ? context.l10n.todoMarkUndone : context.l10n.todoMarkDone,
      child: InkResponse(
        onTap: onTap,
        radius: 24,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Center(
            child: AnimatedContainer(
              duration: 200.ms,
              curve: Curves.easeOut,
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: done ? Brand.royal : Colors.transparent,
                border: done
                    ? null
                    : Border.all(color: _dark(context) ? Colors.white38 : const Color(0xFFC9BCFA), width: 1.6),
              ),
              child: done ? const AppIcon(AppIcons.check, size: 13, color: Colors.white) : null,
            ),
          ),
        ),
      ),
    );
  }
}

/// Small tinted chip under a task (list, due date, done by).
class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.label, required this.tone, this.icon});

  final String label;
  final SoftTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final fg = _dark(context) ? Colors.white : tone.icon;
    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(icon == null ? 8 : 6, 3, 8, 3),
      decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[AppIcon(icon, size: 13, color: fg, twoTone: true), const SizedBox(width: 3)],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.tt.labelSmall?.copyWith(color: fg, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

/// Who a task is for: "You", their name or "Both" in a tinted pill.
class _WhoChip extends StatelessWidget {
  const _WhoChip({required this.label, required this.tone, required this.icon});

  final String label;
  final SoftTone tone;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final fg = _dark(context) ? Colors.white : tone.icon;
    return Container(
      constraints: BoxConstraints(maxWidth: 96 * context.textGrowth),
      padding: const EdgeInsetsDirectional.fromSTEB(8, 5, 10, 5),
      decoration: ShapeDecoration(color: tone.fill(context), shape: const StadiumBorder()),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(icon, size: 14, color: fg),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.tt.labelMedium?.copyWith(color: fg, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

/// Violet "Add a task" pill with a soft glow (bottom-right corner).
class _AddTaskButton extends StatelessWidget {
  const _AddTaskButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        boxShadow: _dark(context)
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
                  const AppIcon(AppIcons.addTask, size: 20, color: Colors.white),
                  const SizedBox(width: 8),
                  Text(context.l10n.todoAdd, style: context.tt.labelLarge?.copyWith(fontSize: 15, color: Colors.white)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small bold label above a group in a sheet.
class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(text, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
    );
  }
}

/// 46px emoji circle; violet ring and lavender fill when chosen.
class _EmojiChoice extends StatelessWidget {
  const _EmojiChoice({required this.emoji, required this.selected, required this.onTap});

  final String emoji;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: emoji,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: 150.ms,
          width: 46,
          height: 46,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: selected ? SoftTone.violet.fill(context) : context.cc.card,
            border: Border.all(color: selected ? Brand.royal : Colors.transparent, width: 2.2),
            boxShadow: _dark(context) || selected ? null : softCardShadow,
          ),
          child: Text(emoji, style: const TextStyle(fontSize: 21)),
        ),
      ),
    );
  }
}

/// White pill choice with an optional leading widget; solid violet when
/// chosen.
class _Choice extends StatelessWidget {
  const _Choice({required this.label, required this.selected, required this.onTap, this.leading, this.expand = false});

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget? leading;
  final bool expand;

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
              mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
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

/// The add / edit task form inside the soft sheet. Pops true when saved
/// or deleted.
class _TodoForm extends ConsumerStatefulWidget {
  const _TodoForm({required this.listId, required this.lists, this.existing});

  final Todo? existing;
  final String listId;
  final List<TodoList> lists;

  @override
  ConsumerState<_TodoForm> createState() => _TodoFormState();
}

enum _Who { me, partner, both }

class _TodoFormState extends ConsumerState<_TodoForm> {
  late final _text = TextEditingController(text: widget.existing?.text ?? '');
  late String _listId = widget.listId;
  late DateTime? _due = widget.existing?.due;
  late _Who _who;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    final me = ref.read(authUidProvider).value;
    final a = widget.existing?.assignee;
    _who = a == null ? _Who.both : (a == me ? _Who.me : _Who.partner);
    if (widget.existing == null) _who = _Who.me;
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final me = ref.read(authUidProvider).value;
    final partner = ref.read(partnerUidProvider);
    setState(() => _busy = true);
    final e = widget.existing;
    final ok = await runAction(
      context,
      () => ref
          .read(backendProvider)
          .saveTodo(
            Todo(
              id: e?.id ?? '',
              listId: _listId,
              text: _text.text,
              assignee: switch (_who) {
                _Who.me => me,
                _Who.partner => partner,
                _Who.both => null,
              },
              due: _due,
              createdBy: e?.createdBy ?? '',
            ),
          ),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) Navigator.pop(context, true);
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _due ?? now,
      firstDate: now.subtract(const Duration(days: 365)),
      lastDate: now.add(const Duration(days: 365 * 3)),
    );
    if (d != null) setState(() => _due = d);
  }

  @override
  Widget build(BuildContext context) {
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final e = widget.existing;
    final listId = widget.lists.any((l) => l.id == _listId) ? _listId : widget.lists.firstOrNull?.id;
    final quick = [(context.l10n.homeToday, 0), (context.l10n.letterTomorrow, 1), (context.l10n.todoWeekend, -1)];
    final custom = _due != null && !quick.any((q) => _sameDay(_due!, _dueFor(q.$2)));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _text,
          autofocus: e == null,
          maxLength: Todo.maxText,
          minLines: 1,
          maxLines: 3,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          onChanged: (_) => setState(() {}),
          decoration: softFieldDecoration(
            context,
            hint: context.l10n.todoWhat,
            max: Todo.maxText,
            length: _text.text.characters.length,
          ),
          onSubmitted: (_) => _save(),
        ),
        if (widget.lists.length > 1) ...[
          const SizedBox(height: 12),
          _Label(context.l10n.todoList),
          SizedBox(
            height: 46,
            child: ListView(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              children: [
                for (final l in widget.lists)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: _Choice(
                      leading: Text(l.emoji, style: const TextStyle(fontSize: 15)),
                      label: l.title,
                      selected: listId == l.id,
                      onTap: () => setState(() => _listId = l.id),
                    ),
                  ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 12),
        _Label(context.l10n.todoWho),
        Row(
          children: [
            Expanded(
              flex: 4,
              child: _Choice(
                expand: true,
                leading: const AppIcon(AppIcons.personFilled),
                label: context.l10n.letterMe,
                selected: _who == _Who.me,
                onTap: () => setState(() => _who = _Who.me),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 6,
              child: _Choice(
                expand: true,
                leading: const AppIcon(AppIcons.favoriteFilled),
                label: name,
                selected: _who == _Who.partner,
                onTap: () => setState(() => _who = _Who.partner),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 5,
              child: _Choice(
                expand: true,
                leading: const AppIcon(AppIcons.peopleAlt),
                label: context.l10n.todoBoth,
                selected: _who == _Who.both,
                onTap: () => setState(() => _who = _Who.both),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _Label(context.l10n.commonWhen),
        Wrap(
          spacing: 8,
          runSpacing: 10,
          children: [
            _Choice(label: context.l10n.todoNoDate, selected: _due == null, onTap: () => setState(() => _due = null)),
            for (final (label, days) in quick)
              _Choice(
                label: label,
                selected: _due != null && _sameDay(_due!, _dueFor(days)),
                onTap: () => setState(() => _due = _dueFor(days)),
              ),
            _Choice(
              leading: const AppIcon(AppIcons.eventFilled),
              label: custom ? context.l10n.date('EEE d MMM').format(_due!) : context.l10n.letterPickDate,
              selected: custom,
              onTap: _pickDate,
            ),
          ],
        ),
        const SizedBox(height: 14),
        PillButton(
          label: e == null ? context.l10n.todoAddTask : context.l10n.chatSave,
          height: 50,
          loading: _busy,
          onPressed: _save,
        ),
        if (e != null) ...[
          const SizedBox(height: 4),
          TextButton.icon(
            onPressed: _busy
                ? null
                : () async {
                    final ok = await runAction(context, () => ref.read(backendProvider).deleteTodo(e.id));
                    if (ok && context.mounted) Navigator.pop(context, true);
                  },
            style: TextButton.styleFrom(foregroundColor: SoftTone.red.icon),
            icon: const AppIcon(AppIcons.delete, size: 20),
            label: Text(context.l10n.todoDeleteTask),
          ),
        ],
      ],
    );
  }

  static bool _sameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

  /// 0 = today, 1 = tomorrow, -1 = the coming Saturday.
  static DateTime _dueFor(int days) {
    final now = DateTime.now();
    // Calendar days (a fixed 24 h lands on the wrong day across a clock change).
    if (days >= 0) return DateTime(now.year, now.month, now.day + days);
    final toSat = (DateTime.saturday - now.weekday) % 7;
    return DateTime(now.year, now.month, now.day + toSat);
  }
}
