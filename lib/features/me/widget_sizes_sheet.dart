import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/me/add_widget_steps.dart';
import 'package:closer_app/features/me/widget_previews.dart';
import 'package:closer_app/features/me/widget_size_previews.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// What was chosen in [showWidgetSizes].
enum WidgetSheetChoice { add, setLastMet }

/// A widget at each of its sizes, and how to get it on the home screen: a
/// button where the launcher can add it, the steps where it can't.
Future<WidgetSheetChoice?> showWidgetSizes(
  BuildContext context, {
  required WidgetTile tile,
  required String title,
  required String about,
  required List<WidgetSize> sizes,
  required String themeId,
  required bool canPin,
  required bool added,
}) => showAppSheet<WidgetSheetChoice>(
  context,
  builder: (_) => _WidgetSizes(
    tile: tile,
    title: title,
    about: about,
    sizes: sizes,
    themeId: themeId,
    canPin: canPin,
    added: added,
  ),
);

class _WidgetSizes extends StatefulWidget {
  const _WidgetSizes({
    required this.tile,
    required this.title,
    required this.about,
    required this.sizes,
    required this.themeId,
    required this.canPin,
    required this.added,
  });

  final WidgetTile tile;
  final String title;
  final String about;
  final List<WidgetSize> sizes;
  final String themeId;
  final bool canPin;
  final bool added;

  @override
  State<_WidgetSizes> createState() => _WidgetSizesState();
}

class _WidgetSizesState extends State<_WidgetSizes> {
  /// The size the launcher adds it at (targetCell* in widget_info_*.xml).
  late final WidgetSize _first = widget.tile == WidgetTile.always ? WidgetSize.medium : WidgetSize.small;
  late WidgetSize _size = _first;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(widget.title, style: context.tt.titleLarge?.copyWith(fontSize: 22, height: 1.15))),
              if (widget.added) const AddedMark(),
            ],
          ),
          const SizedBox(height: 2),
          Text(widget.about, style: context.tt.bodyMedium?.copyWith(color: context.cc.muted)),
          const SizedBox(height: 14),
          // A piece of home screen, as high for every size so nothing jumps.
          Container(
            height: 252,
            padding: const EdgeInsets.all(14),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: dark
                    ? const [Color(0xFF2A2659), Color(0xFF3A2250)]
                    : const [Color(0xFFE2D6FF), Color(0xFFF6DCF3)],
              ),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: ConstrainedBox(
                key: ValueKey(_size),
                constraints: BoxConstraints(maxWidth: _size == WidgetSize.small ? 158 : 330),
                child: SizedWidgetPreview(tile: widget.tile, size: _size, themeId: widget.themeId),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (final (i, s) in widget.sizes.indexed) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: _SizeChoice(
                    size: s,
                    selected: s == _size,
                    onTap: () {
                      HapticFeedback.selectionClick().ignore();
                      setState(() => _size = s);
                    },
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _size == _first
                ? context.l10n.wdAtSize
                : context.l10n.wdAddedSize(context.l10n.inside(context.l10n.content(_first.label))),
            textAlign: TextAlign.center,
            style: context.tt.bodySmall?.copyWith(color: context.cc.muted, height: 1.35),
          ),
          const SizedBox(height: 14),
          if (widget.canPin)
            PillButton(
              label: widget.added ? context.l10n.wdAnother : context.l10n.wdAdd,
              icon: AppIcons.addToHomeScreen,
              onPressed: () => Navigator.of(context).pop(WidgetSheetChoice.add),
            )
          else
            AddWidgetSteps(title: context.l10n.wdHow, drop: context.l10n.wdDrop(widget.title), flat: true),
          if (widget.tile == WidgetTile.always) ...[
            const SizedBox(height: 8),
            PillButton(
              label: context.l10n.wdSetMet,
              icon: AppIcons.calendarToday,
              height: 50,
              glow: false,
              color: SoftTone.violet.fill(context),
              foreground: dark ? Colors.white : Brand.royal,
              onPressed: () => Navigator.of(context).pop(WidgetSheetChoice.setLastMet),
            ),
          ],
        ],
      ),
    );
  }
}

class _SizeChoice extends StatelessWidget {
  const _SizeChoice({required this.size, required this.selected, required this.onTap});

  final WidgetSize size;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ink = selected ? Colors.white : context.cs.onSurface;
    return ChoiceSurface(
      selected: selected,
      label: '${context.l10n.content(size.label)}, ${context.l10n.inDigits(size.cells)}',
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                context.l10n.content(size.label),
                style: context.tt.labelLarge?.copyWith(color: ink, fontWeight: FontWeight.w700),
              ),
            ),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                context.l10n.inDigits(size.cells),
                style: context.tt.labelSmall?.copyWith(color: ink.withValues(alpha: 0.75)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "✓ Added": the widget is on the home screen.
class AddedMark extends StatelessWidget {
  const AddedMark({super.key});

  @override
  Widget build(BuildContext context) {
    final ink = SoftTone.mint.ink(context);
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 10, 4),
      decoration: BoxDecoration(color: SoftTone.mint.fill(context), borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(AppIcons.check, size: 14, color: ink),
          const SizedBox(width: 4),
          Text(
            context.l10n.wdAdded,
            style: context.tt.labelMedium?.copyWith(color: ink, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
