import 'dart:math' as math;

import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/chat/chat_style.dart';
import 'package:material_ui/material_ui.dart';

/// The reactions offered at once; "+" has more.
const chatReactions = ['❤️', '😂', '😍', '🥺', '😮', '👍'];

const _moreReactions = [
  '😘', '🥰', '😊', '😁', '🤣', '😅', '😉', '😎', //
  '😢', '😭', '😡', '😴', '🤔', '🙄', '😱', '🤯', //
  '🤗', '🤭', '😇', '😜', '👏', '🙏', '👎', '👌', //
  '💪', '🔥', '🎉', '✨', '💯', '💕', '💔', '🌹', //
];

/// One button of the bar under the chat while a message is held.
class ChatMenuAction {
  const ChatMenuAction({required this.id, required this.icon, required this.label, required this.tone});

  final String id;
  final IconData icon;
  final String label;
  final SoftTone tone;
}

/// Long-press on a message, like Messenger: reactions right above it (or as
/// near as they fit) and what can be done with it in a bar at the bottom.
///
/// Returns a [ChatMenuAction.id], `react:<emoji>`, or null.
Future<String?> showChatMessageMenu(
  BuildContext context, {
  required RenderBox message,
  required bool mine,
  required List<ChatMenuAction> actions,
  String? reaction,
  String? note,
}) async {
  final picked = await showGeneralDialog<String>(
    context: context,
    barrierDismissible: true,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: const Color(0x33120B2E),
    transitionDuration: const Duration(milliseconds: 180),
    pageBuilder: (_, _, _) =>
        _MessageMenu(message: message, mine: mine, actions: actions, reaction: reaction, note: note),
    transitionBuilder: (_, animation, _, child) => FadeTransition(opacity: animation, child: child),
  );
  if (picked != 'more' || !context.mounted) return picked;
  final emoji = await showAppSheet<String>(
    context,
    builder: (ctx) => SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
      child: SizedBox(
        width: double.infinity,
        child: Wrap(
          alignment: WrapAlignment.center,
          children: [
            for (final e in _moreReactions)
              SizedBox(
                width: 45,
                child: _ReactionChoice(emoji: e, chosen: e == reaction, onTap: () => Navigator.pop(ctx, e)),
              ),
          ],
        ),
      ),
    ),
  );
  return emoji == null ? null : 'react:$emoji';
}

class _MessageMenu extends StatefulWidget {
  const _MessageMenu({
    required this.message,
    required this.mine,
    required this.actions,
    required this.reaction,
    required this.note,
  });

  final RenderBox message;
  final bool mine;
  final List<ChatMenuAction> actions;
  final String? reaction;
  final String? note;

  @override
  State<_MessageMenu> createState() => _MessageMenuState();
}

class _MessageMenuState extends State<_MessageMenu> {
  static const _barHeight = 56.0;

  late double _top = _messageTop() ?? 0;

  double? _messageTop() =>
      widget.message.attached && widget.message.hasSize ? widget.message.localToGlobal(Offset.zero).dy : null;

  /// The chat moves down while the keyboard closes: go along with it.
  void _follow() {
    if (!mounted) return;
    final top = _messageTop();
    if (top != null && (top - _top).abs() > 0.5) setState(() => _top = top);
  }

  @override
  Widget build(BuildContext context) {
    // Rebuilt for each step of the keyboard.
    final keyboard = MediaQuery.viewInsetsOf(context).bottom;
    WidgetsBinding.instance.addPostFrameCallback((_) => _follow());
    final safe = MediaQuery.paddingOf(context);
    final size = MediaQuery.sizeOf(context);
    // Under the chat's header, over the bar at the bottom.
    final highest = safe.top + 76;
    final lowest = math.max(highest, size.height - math.max(safe.bottom, keyboard) - 140 - _barHeight);
    final top = (_top - _barHeight - 6).clamp(highest, lowest);
    final current = widget.reaction;
    final shown = [
      ...chatReactions.take(5),
      // Theirs from "+" takes the last place, so it can be taken back.
      if (current != null && !chatReactions.contains(current)) current else chatReactions.last,
    ];
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned(
            top: top,
            left: 12,
            right: 12,
            child: Align(
              alignment: widget.mine ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 372),
                child: Container(
                  height: _barHeight,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: _card(context, 999),
                  child: Row(
                    children: [
                      for (final e in shown)
                        Expanded(
                          child: _ReactionChoice(
                            emoji: e,
                            chosen: e == current,
                            onTap: () => Navigator.pop(context, 'react:$e'),
                          ),
                        ),
                      Expanded(
                        child: Tooltip(
                          message: context.l10n.chatMoreReactions,
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () => Navigator.pop(context, 'more'),
                            child: Center(
                              child: CircleAvatar(
                                radius: 18,
                                backgroundColor: SoftTone.violet.fill(context),
                                child: AppIcon(AppIcons.add, size: 20, color: SoftTone.violet.ink(context)),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: math.max(safe.bottom, keyboard) + 10,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: _card(context, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final a in widget.actions)
                        Expanded(
                          child: _ActionButton(action: a, onTap: () => Navigator.pop(context, a.id)),
                        ),
                    ],
                  ),
                  if (widget.note case final note?)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                      child: Text(
                        note,
                        textAlign: TextAlign.center,
                        style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static BoxDecoration _card(BuildContext context, double radius) => BoxDecoration(
    color: ChatColors.raised(context),
    borderRadius: BorderRadius.circular(radius),
    boxShadow: const [BoxShadow(color: Color(0x332A1A66), blurRadius: 24, offset: Offset(0, 8))],
  );
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.action, required this.onTap});

  final ChatMenuAction action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final red = action.tone == SoftTone.red;
    return Semantics(
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 9),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(action.icon, size: 25, color: action.tone.ink(context), twoTone: true),
              const SizedBox(height: 5),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  action.label,
                  maxLines: 1,
                  style: context.tt.labelMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: red ? action.tone.ink(context) : context.cs.onSurface,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReactionChoice extends StatelessWidget {
  const _ReactionChoice({required this.emoji, required this.chosen, required this.onTap});

  final String emoji;
  final bool chosen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: chosen,
      child: Material(
        color: chosen ? SoftTone.violet.fill(context) : Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            height: 48,
            child: Center(
              child: Text(emoji, textScaler: TextScaler.noScaling, style: const TextStyle(fontSize: 28, height: 1.2)),
            ),
          ),
        ),
      ),
    );
  }
}

/// A message while choosing which to delete: a circle to tick beside it, and
/// a tap anywhere on the row ticks it. Nothing in the message itself reacts.
class ChatSelectRow extends StatelessWidget {
  const ChatSelectRow({required this.selected, required this.onTap, required this.child, super.key});

  /// What the circle takes at the side: 24 and its margins.
  static const inset = 36.0;

  final bool selected;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: selected,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onTap: onTap,
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 140),
              width: 24,
              height: 24,
              margin: const EdgeInsetsDirectional.only(start: 2, end: 10),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? Brand.royal : ChatColors.raised(context),
                border: Border.all(color: selected ? Brand.royal : context.cc.muted, width: 2),
              ),
              child: selected ? const AppIcon(AppIcons.check, size: 14, color: Colors.white) : null,
            ),
            Expanded(child: IgnorePointer(child: child)),
          ],
        ),
      ),
    );
  }
}
