import 'dart:async';
import 'dart:math' as math;

import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Soft gradient backdrop + a floating dock, with the raised Send button in
/// the centre (plan 9.3).
class AppShell extends StatelessWidget {
  const AppShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    void go(int branch) {
      unawaited(HapticFeedback.selectionClick());
      shell.goBranch(branch, initialLocation: branch == shell.currentIndex);
    }

    // Branch indices: 0 home, 1 together, 2 memories, 3 me. Dock slots skip
    // the Send button in slot 2.
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,
      body: SoftBackground(child: shell),
      bottomNavigationBar: _Dock(
        selectedSlot: const [0, 1, 3, 4][shell.currentIndex],
        children: [
          _NavItem(
            icon: AppIcons.home,
            selectedIcon: AppIcons.homeFilled,
            label: 'Home',
            selected: shell.currentIndex == 0,
            onTap: () => go(0),
          ),
          _NavItem(
            icon: AppIcons.favorite,
            selectedIcon: AppIcons.favoriteFilled,
            label: 'Together',
            selected: shell.currentIndex == 1,
            onTap: () => go(1),
          ),
          const _SendButton(),
          _NavItem(
            icon: AppIcons.image,
            selectedIcon: AppIcons.imageFilled,
            label: 'Memories',
            selected: shell.currentIndex == 2,
            onTap: () => go(2),
          ),
          _NavItem(
            icon: AppIcons.person,
            selectedIcon: AppIcons.personFilled,
            label: 'Me',
            selected: shell.currentIndex == 3,
            onTap: () => go(3),
          ),
        ],
      ),
    );
  }
}

/// Floating white dock (Figma: 358 × 68 pill with a violet glow); the Send
/// button rises above it. A soft pill slides to the selected tab.
class _Dock extends StatelessWidget {
  const _Dock({required this.selectedSlot, required this.children});

  /// Slot of the selected tab (the Send button is the middle slot).
  final int selectedSlot;
  final List<Widget> children;

  static const _height = 80.0;
  static const _dockHeight = 68.0;
  static const _pillTop = 9.0;
  static const _pillSize = Size(56, 32);

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final slots = children.length;
    return Padding(
      padding: EdgeInsets.fromLTRB(Space.m, 0, Space.m, math.max(bottomInset, Space.m)),
      child: SizedBox(
        height: _height,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              top: _height - _dockHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: dark ? Brand.darkSurface : Colors.white,
                  borderRadius: BorderRadius.circular(_dockHeight / 2),
                  border: Border.all(
                    color: dark ? Colors.white.withValues(alpha: 0.08) : Brand.grey200.withValues(alpha: 0.7),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: dark ? Colors.black.withValues(alpha: 0.45) : const Color(0x406A3DF0),
                      blurRadius: 34,
                      offset: const Offset(0, 18),
                      spreadRadius: -12,
                    ),
                    if (!dark) const BoxShadow(color: Color(0x0F1E1B3A), blurRadius: 6, offset: Offset(0, 2)),
                  ],
                ),
              ),
            ),
            // The sliding pill behind the selected tab's icon.
            Positioned(
              left: 0,
              right: 0,
              top: _height - _dockHeight + _pillTop,
              height: _pillSize.height,
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 380),
                curve: Curves.easeOutBack,
                alignment: Alignment(-1 + 2 * selectedSlot / (slots - 1), 0),
                child: FractionallySizedBox(
                  widthFactor: 1 / slots,
                  child: Center(
                    child: Container(
                      width: _pillSize.width,
                      height: _pillSize.height,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(_pillSize.height / 2),
                        gradient: LinearGradient(
                          colors: dark
                              ? [Brand.blue300.withValues(alpha: 0.30), Brand.blue300.withValues(alpha: 0.16)]
                              : const [Color(0xFFF3EEFF), Color(0xFFE4D9FF)],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [for (final c in children) Expanded(child: c)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A tab: filled icon in the primary colour over the sliding pill when
/// selected, a quiet line icon otherwise.
class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? context.cs.primary : Brand.grey500;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ExcludeSemantics(
          child: SizedBox(
            height: _Dock._dockHeight,
            child: Column(
              children: [
                const SizedBox(height: _Dock._pillTop),
                SizedBox.fromSize(
                  size: _Dock._pillSize,
                  child: Center(
                    child: AnimatedScale(
                      scale: selected ? 1.08 : 1,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOutBack,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        transitionBuilder: (child, a) => ScaleTransition(scale: a, child: child),
                        child: AppIcon(selected ? selectedIcon : icon, key: ValueKey(selected), color: fg, size: 22),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 200),
                    style: (context.tt.labelSmall ?? const TextStyle()).copyWith(
                      color: fg,
                      fontSize: 11.5,
                      fontWeight: selected ? FontWeight.w800 : FontWeight.w700,
                    ),
                    child: Text(label),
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

/// Raised round gradient button in the middle of the dock, ringed in the
/// dock's colour so it looks set into it.
class _SendButton extends StatefulWidget {
  const _SendButton();

  @override
  State<_SendButton> createState() => _SendButtonState();
}

class _SendButtonState extends State<_SendButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Semantics(
      button: true,
      label: 'Send to their widget',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _down = true),
        onTapCancel: () => setState(() => _down = false),
        onTapUp: (_) => setState(() => _down = false),
        onTap: () {
          unawaited(HapticFeedback.mediumImpact());
          unawaited(context.push('/send'));
        },
        child: ExcludeSemantics(
          child: Align(
            alignment: Alignment.topCenter,
            child: AnimatedScale(
              scale: _down ? 0.9 : 1,
              duration: const Duration(milliseconds: 120),
              child: Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Brand.royalLight, Brand.royal, Brand.blue700],
                  ),
                  border: Border.all(color: dark ? Brand.darkSurface : Colors.white, width: 4),
                  boxShadow: [
                    BoxShadow(color: Brand.royal.withValues(alpha: 0.45), blurRadius: 18, offset: const Offset(0, 8)),
                  ],
                ),
                child: const AppIcon(AppIcons.add, color: Colors.white, size: 28),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
