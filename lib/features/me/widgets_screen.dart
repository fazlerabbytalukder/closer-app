import 'dart:math' as math;

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/ads.dart';
import 'package:closer_app/core/services/widget_bridge.dart';
import 'package:closer_app/core/services/widget_contract.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/me/always_with_me_screen.dart';
import 'package:closer_app/features/me/widget_previews.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final _canPinProvider = FutureProvider.autoDispose<bool>((ref) => WidgetBridge.canPin());

/// "My widgets": a gallery of the live widgets to add, and the theme picker
/// (F2, F11).
class WidgetsScreen extends ConsumerStatefulWidget {
  const WidgetsScreen({super.key});

  @override
  ConsumerState<WidgetsScreen> createState() => _WidgetsScreenState();
}

class _WidgetsScreenState extends ConsumerState<WidgetsScreen> {
  String? _preview;

  @override
  Widget build(BuildContext context) {
    final plus = ref.watch(isPlusProvider);
    final canPin = ref.watch(_canPinProvider).value ?? false;
    final name = ref.watch(partnerNameProvider);
    final friends = ref.watch(pairModeProvider) == PairMode.friends;
    final current = ref.watch(myWidgetThemeProvider);
    final shown = _preview ?? current;

    Future<void> pin(String receiver) async {
      HapticFeedback.selectionClick().ignore();
      if (canPin) {
        await WidgetBridge.requestPin(receiver);
      } else {
        showToast(context, 'Long-press your home screen → Widgets → Duosy');
      }
    }

    final tiles = {
      WidgetTile.photo: _GalleryTile(
        title: friends ? 'Latest photo' : 'Love photo',
        about: '$name’s latest photo, note or doodle',
        sizes: 'S · M · L',
        onAdd: () => pin(WidgetReceivers.partnerPhoto),
        preview: (size) => PhotoWidgetPreview(themeId: shown, size: size),
      ),
      WidgetTile.countdown: _GalleryTile(
        title: 'Countdown',
        about: 'Days until you’re together',
        sizes: 'S · M',
        onAdd: () => pin(WidgetReceivers.countdown),
        preview: (size) => CountdownWidgetPreview(themeId: shown, size: size),
      ),
      WidgetTile.plant: _GalleryTile(
        title: friends ? 'Streak plant' : 'Love plant',
        about: 'Your shared plant and streak',
        sizes: 'S · M',
        onAdd: () => pin(WidgetReceivers.plant),
        preview: (size) => PlantWidgetPreview(themeId: shown, size: size),
      ),
      WidgetTile.always: _GalleryTile(
        title: 'Always with me',
        about: 'A memory, a sweet line, time apart',
        sizes: 'S · M · L',
        onAdd: () => context.push('/always'),
        preview: (_) => AlwaysWidgetPreview(themeId: shown),
      ),
    };

    return Scaffold(
      extendBody: true,
      bottomNavigationBar: _themeBar(current: current, shown: shown, plus: plus),
      body: ClockFade(
        // The list ends above the theme bar that floats over it.
        child: Builder(
          builder: (context) => ListView(
            padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom + Space.s),
            children: [
              _Header(name: name),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _Gallery(tiles: tiles, themeId: shown),
                    const SizedBox(height: Space.s),
                    const AdBanner(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The theme picker, floating over the page. Trying a theme on shows it in
  /// the gallery and adds the button to use it.
  Widget _themeBar({required String current, required String shown, required bool plus}) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final page = Theme.of(context).scaffoldBackgroundColor;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [page.withValues(alpha: 0), page],
          stops: const [0, 0.6],
        ),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 12),
        child: Container(
          margin: const EdgeInsets.fromLTRB(14, 12, 14, 0),
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
          decoration: BoxDecoration(
            color: context.cc.card,
            borderRadius: BorderRadius.circular(30),
            border: dark ? Border.all(color: context.cs.outlineVariant) : null,
            boxShadow: dark
                ? null
                : const [BoxShadow(color: Color(0x406A3DF0), blurRadius: 32, offset: Offset(0, 10), spreadRadius: -6)],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text('Theme', style: context.tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
                    ),
                    Text(
                      themeColorsFor(shown).name,
                      style: context.tt.labelLarge?.copyWith(color: context.cs.primary, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  for (final id in WidgetThemes.all)
                    Expanded(
                      child: _ThemeSwatch(
                        colors: themeColorsFor(id),
                        shown: shown == id,
                        inUse: current == id,
                        locked: WidgetThemes.plus.contains(id) && !plus && current != id,
                        onTap: () {
                          HapticFeedback.selectionClick().ignore();
                          setState(() => _preview = id == current ? null : id);
                        },
                      ),
                    ),
                ],
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                child: shown != current
                    ? Padding(padding: const EdgeInsets.only(top: 12), child: _applyButton(shown, plus))
                    : const SizedBox(width: double.infinity),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _applyButton(String id, bool plus) {
    final locked = WidgetThemes.plus.contains(id) && !plus;
    if (locked) {
      return Column(
        children: [
          CloserButton(
            label: 'Unlock ${themeColorsFor(id).name} with Plus',
            kind: CloserButtonKind.accent,
            onPressed: () => context.push('/paywall?from=themes'),
          ),
          if (AppConfig.adsEnabled) ...[
            const SizedBox(height: Space.s),
            CloserButton(
              label: 'Watch an ad to try it for 24 h',
              kind: CloserButtonKind.secondary,
              onPressed: () async {
                final ok = await Ads.showRewarded(context);
                if (!ok || !mounted) return;
                await ref.read(widgetThemeTrialProvider.notifier).start(id);
                if (!mounted) return;
                HapticFeedback.mediumImpact().ignore();
                setState(() => _preview = null);
                showToast(
                  context,
                  'Trying ${themeColorsFor(id).name} for 24 hours ${ref.read(pairModeProvider).emoji}',
                );
              },
            ),
          ],
        ],
      );
    }
    return CloserButton(
      label: 'Use ${themeColorsFor(id).name} on my widgets',
      icon: AppIcons.check,
      onPressed: () => _apply(id),
    );
  }

  Future<void> _apply(String id) async {
    final ok = await runAction(context, () => ref.read(backendProvider).setWidgetTheme(id));
    if (ok) await ref.read(widgetThemeTrialProvider.notifier).clear();
    if (ok && mounted) {
      HapticFeedback.mediumImpact().ignore();
      setState(() => _preview = null);
      showToast(context, 'Your widgets are ${themeColorsFor(id).name} now ${ref.read(pairModeProvider).emoji}');
    }
  }
}

/// Back and help, then who will be on the home screen, with the mascots
/// peeking in from the side.
class _Header extends StatelessWidget {
  const _Header({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    // Big text or a small phone needs the whole width for the words.
    final mascots = context.textGrowth <= 1.15 && MediaQuery.sizeOf(context).width >= 350;
    return Stack(
      children: [
        if (mascots)
          Positioned(
            right: -3,
            top: MediaQuery.paddingOf(context).top + 60,
            child: ExcludeSemantics(
              child: Image.asset('assets/together/header_mascots.png', width: 90, height: 100)
                  .animate(onPlay: loopUnlessStill(context, reverse: true))
                  .moveY(begin: 0, end: -4, duration: 1800.ms, curve: Curves.easeInOut),
            ),
          ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PlainPageHeader(
              title: '',
              actions: [
                CircleIconButton(
                  icon: AppIcons.help,
                  tooltip: 'Widget help',
                  onTap: () => context.push('/widget-help'),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(20, 2, mascots ? 100 : 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      '$name, on your home\u00A0screen',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.2),
                      style: context.tt.headlineLarge?.copyWith(fontSize: 31, height: 1.1),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text('Tap + to add a widget', style: context.tt.bodyMedium?.copyWith(color: context.cc.muted)),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// The widgets as they look on a home screen: the photo tall, the countdown
/// and the plant beside it, "Always with me" across. Below each other when the
/// text is too big for that.
class _Gallery extends StatelessWidget {
  const _Gallery({required this.tiles, required this.themeId});

  final Map<WidgetTile, _GalleryTile> tiles;
  final String themeId;

  static const _gap = 12.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final width = box.maxWidth;
      // Two lines of words, or the round button.
      final label = math.max(40, 38 * context.textGrowth).toDouble();
      Widget tile(WidgetTile t, Size size, {bool beside = false}) =>
          _TileView(tile: tiles[t]!, size: size, label: label, themeId: themeId, beside: beside);

      final wide = tile(WidgetTile.always, Size(width, width / WidgetPreviewBox.medium.aspectRatio));
      if (width / context.textGrowth < 240) {
        const small = Size.square(124);
        return Column(
          children: [
            for (final t in [WidgetTile.photo, WidgetTile.countdown, WidgetTile.plant]) ...[
              tile(t, small, beside: true),
              const SizedBox(height: _gap),
            ],
            wide,
          ],
        );
      }
      final side = math.max(128, (width - _gap) * 0.4).toDouble();
      final small = Size(side, side * 0.8);
      return Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Ends level with the plant.
              tile(WidgetTile.photo, Size(width - _gap - side, small.height * 2 + label + _gap)),
              const SizedBox(width: _gap),
              Column(
                children: [
                  tile(WidgetTile.countdown, small),
                  const SizedBox(height: _gap),
                  tile(WidgetTile.plant, small),
                ],
              ),
            ],
          ),
          const SizedBox(height: _gap),
          wide,
        ],
      );
    },
  );
}

class _GalleryTile {
  const _GalleryTile({
    required this.title,
    required this.about,
    required this.sizes,
    required this.preview,
    required this.onAdd,
  });

  final String title;

  /// What it shows, for screen readers (sighted people see it).
  final String about;
  final String sizes;

  /// The live widget, laid out for a box of this size.
  final Widget Function(Size size) preview;
  final VoidCallback onAdd;
}

/// A widget in the gallery: the live preview with its name, sizes and a round
/// add button under it, or [beside] it. All of it adds the widget.
class _TileView extends StatelessWidget {
  const _TileView({
    required this.tile,
    required this.size,
    required this.label,
    required this.themeId,
    required this.beside,
  });

  final _GalleryTile tile;
  final Size size;
  final double label;
  final String themeId;
  final bool beside;

  @override
  Widget build(BuildContext context) {
    final preview = SizedBox.fromSize(
      size: size,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: KeyedSubtree(key: ValueKey(themeId), child: tile.preview(size)),
      ),
    );
    final words = SizedBox(
      height: label,
      child: Row(
        children: [
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FitText(tile.title, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700, height: 1.2)),
                FitText(tile.sizes, style: context.tt.labelSmall?.copyWith(color: context.cc.muted, height: 1.2)),
              ],
            ),
          ),
          const SizedBox(width: 4),
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(color: Brand.royal, shape: BoxShape.circle),
            child: const AppIcon(AppIcons.add, size: 18, color: Colors.white),
          ),
        ],
      ),
    );
    return Semantics(
      container: true,
      button: true,
      excludeSemantics: true,
      label: 'Add ${tile.title}: ${tile.about}',
      onTap: tile.onAdd,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(26),
          onTap: tile.onAdd,
          child: beside
              ? Row(
                  children: [
                    preview,
                    const SizedBox(width: 6),
                    Expanded(child: words),
                  ],
                )
              : SizedBox(
                  width: size.width,
                  child: Column(children: [preview, words]),
                ),
        ),
      ),
    );
  }
}

/// A theme: its four widget colours, ringed while the gallery shows it. A lock
/// for Plus, a check on the one in use while another is tried on.
class _ThemeSwatch extends StatelessWidget {
  const _ThemeSwatch({
    required this.colors,
    required this.shown,
    required this.inUse,
    required this.locked,
    required this.onTap,
  });

  final WidgetThemeColors colors;
  final bool shown;
  final bool inUse;
  final bool locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final checked = inUse && !shown;
    return Semantics(
      button: true,
      selected: inUse,
      label: '${colors.name} theme${locked ? ', Plus' : ''}',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 54),
            child: AspectRatio(
              aspectRatio: 1,
              child: Stack(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(2.5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: shown ? context.cs.primary : Colors.transparent, width: 2.5),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(13),
                      child: Column(
                        children: [
                          for (final row in [
                            [WidgetTile.photo, WidgetTile.countdown],
                            [WidgetTile.always, WidgetTile.plant],
                          ])
                            Expanded(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [for (final t in row) Expanded(child: ColoredBox(color: colors[t].bg))],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  if (checked || locked)
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: checked ? Brand.royal : Brand.amber,
                          shape: BoxShape.circle,
                          border: Border.all(color: context.cc.card, width: 2),
                        ),
                        child: checked
                            ? const AppIcon(AppIcons.check, color: Colors.white, size: 11)
                            : const AppIcon(AppIcons.lockFilled, color: Color(0xFF1E1B3A), size: 10),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
