import 'dart:async';
import 'dart:math' as math;

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/l10n/l10n.dart';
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
import 'package:closer_app/features/me/widget_size_previews.dart';
import 'package:closer_app/features/me/widget_sizes_sheet.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Whether the launcher can add a widget by itself. Swapped in tests.
@visibleForTesting
final canPinProvider = FutureProvider.autoDispose<bool>((ref) => WidgetBridge.canPin());

/// The widgets on the home screen, by receiver. Swapped in tests.
@visibleForTesting
final installedReceiversProvider = FutureProvider.autoDispose<Set<String>>((ref) => WidgetBridge.installedReceivers());

/// "My widgets": a gallery of the live widgets to add, and the theme picker
/// (F2, F11).
class WidgetsScreen extends ConsumerStatefulWidget {
  const WidgetsScreen({super.key});

  @override
  ConsumerState<WidgetsScreen> createState() => _WidgetsScreenState();
}

class _WidgetsScreenState extends ConsumerState<WidgetsScreen> {
  String? _preview;

  /// What was on the home screen when last asked; null before the first answer.
  Set<String>? _known;
  late final AppLifecycleListener _lifecycle;
  final _rechecks = <Timer>[];

  @override
  void initState() {
    super.initState();
    // Back from the launcher: a widget may have been added, or removed.
    _lifecycle = AppLifecycleListener(onResume: _recheck);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _stopRechecks();
    super.dispose();
  }

  void _stopRechecks() {
    for (final t in _rechecks) {
      t.cancel();
    }
    _rechecks.clear();
  }

  /// Now, and twice more: a launcher keeps a removed widget for some seconds
  /// while it offers to undo that.
  void _recheck() {
    _stopRechecks();
    ref.invalidate(installedReceiversProvider);
    for (final s in const [4, 12]) {
      _rechecks.add(Timer(Duration(seconds: s), () => ref.invalidate(installedReceiversProvider)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final plus = ref.watch(isPlusProvider);
    final canPin = ref.watch(canPinProvider).value ?? false;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final friends = ref.watch(pairModeProvider) == PairMode.friends;
    final current = ref.watch(myWidgetThemeProvider);
    final shown = _preview ?? current;

    final installed = ref.watch(installedReceiversProvider).value ?? const {};
    ref.listen(installedReceiversProvider, (_, next) {
      if (next.isLoading || next.value == null) return;
      final before = _known;
      _known = next.value;
      final added = before == null ? const <String>{} : next.value!.difference(before);
      if (added.isEmpty) return;
      HapticFeedback.mediumImpact().ignore();
      final title = _tiles(context, name, friends: friends).firstWhere((t) => t.receiver == added.first).title;
      showToast(context, context.l10n.wdOnHome(title, ref.read(pairModeProvider).emoji));
    });

    Future<void> open(_GalleryTile t) async {
      HapticFeedback.selectionClick().ignore();
      final there = await ref.refresh(installedReceiversProvider.future);
      if (!context.mounted) return;
      final choice = await showWidgetSizes(
        context,
        tile: t.tile,
        title: t.title,
        about: t.about,
        sizes: t.sizes,
        themeId: shown,
        canPin: canPin,
        added: there.contains(t.receiver),
      );
      if (choice == WidgetSheetChoice.add) await WidgetBridge.requestPin(t.receiver);
      if (choice == WidgetSheetChoice.setLastMet && context.mounted) await context.push('/always');
    }

    Future<void> add(_GalleryTile t) async {
      // There already, or only by hand: the sheet says so.
      final there = await ref.refresh(installedReceiversProvider.future);
      if (!canPin || there.contains(t.receiver)) return await open(t);
      HapticFeedback.selectionClick().ignore();
      await WidgetBridge.requestPin(t.receiver);
    }

    Widget view(WidgetTile tile, Size size, double label, {bool beside = false}) {
      final t = _tiles(context, name, friends: friends).firstWhere((t) => t.tile == tile);
      return _TileView(
        tile: t,
        preview: switch (tile) {
          WidgetTile.photo => PhotoWidgetPreview(themeId: shown, size: size),
          WidgetTile.countdown => CountdownWidgetPreview(themeId: shown, size: size),
          WidgetTile.plant => PlantWidgetPreview(themeId: shown, size: size),
          WidgetTile.always => AlwaysWidgetPreview(themeId: shown),
        },
        size: size,
        label: label,
        themeId: shown,
        beside: beside,
        added: installed.contains(t.receiver),
        onOpen: () => open(t),
        onAdd: () => add(t),
      );
    }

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
                    _Gallery(view: view),
                    const SizedBox(height: Space.s),
                    PillButton(
                      label: context.l10n.diagTitle,
                      icon: AppIcons.info,
                      onPressed: () => context.push('/widget-status'),
                    ),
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
                      child: Text(
                        context.l10n.wdTheme,
                        style: context.tt.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                      ),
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
            label: context.l10n.wdUnlock(context.l10n.content(themeColorsFor(id).name)),
            kind: CloserButtonKind.accent,
            onPressed: () => context.push('/paywall?from=themes'),
          ),
          if (AppConfig.adsEnabled) ...[
            const SizedBox(height: Space.s),
            CloserButton(
              label: context.l10n.wdAd,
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
                  context.l10n.wdTrying(
                    context.l10n.content(themeColorsFor(id).name),
                    ref.read(pairModeProvider).emoji,
                  ),
                );
              },
            ),
          ],
        ],
      );
    }
    return CloserButton(
      label: context.l10n.wdUse(context.l10n.content(themeColorsFor(id).name)),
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
      showToast(
        context,
        context.l10n.wdNow(context.l10n.content(themeColorsFor(id).name), ref.read(pairModeProvider).emoji),
      );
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
          PositionedDirectional(
            end: -3,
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
                  tooltip: context.l10n.wdHelp,
                  onTap: () => context.push('/widget-help'),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20, 2, mascots ? 100 : 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      context.l10n.wdOnYour(name),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      textScaler: MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.2),
                      style: context.tt.headlineLarge?.copyWith(fontSize: 31, height: 1.1),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(context.l10n.wdTapSizes, style: context.tt.bodyMedium?.copyWith(color: context.cc.muted)),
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
  const _Gallery({required this.view});

  /// A widget at a size, with room for its name under it, or beside it.
  final Widget Function(WidgetTile tile, Size size, double label, {bool beside}) view;

  static const _gap = 12.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final width = box.maxWidth;
      // Two lines of words, or the round button and room to hit it.
      final label = math.max(44, 38 * context.textGrowth).toDouble();
      Widget tile(WidgetTile t, Size size, {bool beside = false}) => view(t, size, label, beside: beside);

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
      final small = Size(side, side * 0.77);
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
  const _GalleryTile(this.tile, this.receiver, {required this.title, required this.about, required this.sizes});

  final WidgetTile tile;
  final String receiver;
  final String title;
  final String about;
  final List<WidgetSize> sizes;
}

List<_GalleryTile> _tiles(BuildContext context, String name, {required bool friends}) => [
  _GalleryTile(
    WidgetTile.photo,
    WidgetReceivers.partnerPhoto,
    title: friends ? context.l10n.wdLatest : context.l10n.wdLove,
    about: context.l10n.wdLatestBody(name),
    sizes: WidgetSize.values,
  ),
  _GalleryTile(
    WidgetTile.countdown,
    WidgetReceivers.countdown,
    title: context.l10n.wdCountdown,
    about: context.l10n.wdCountBody,
    sizes: [WidgetSize.small, WidgetSize.medium],
  ),
  _GalleryTile(
    WidgetTile.plant,
    WidgetReceivers.plant,
    title: friends ? context.l10n.wdStreakPlant : context.l10n.wdLovePlant,
    about: context.l10n.wdPlantBody,
    sizes: const [WidgetSize.small, WidgetSize.medium],
  ),
  _GalleryTile(
    WidgetTile.always,
    WidgetReceivers.alwaysWithMe,
    title: context.l10n.alwaysTitle,
    about: context.l10n.wdAlwaysBody,
    sizes: WidgetSize.values,
  ),
];

/// A widget in the gallery: the live preview with its name and a round button
/// under it, or [beside] it. The button adds it; the rest opens its sizes.
class _TileView extends StatelessWidget {
  const _TileView({
    required this.tile,
    required this.preview,
    required this.size,
    required this.label,
    required this.themeId,
    required this.beside,
    required this.added,
    required this.onOpen,
    required this.onAdd,
  });

  final _GalleryTile tile;
  final Widget preview;
  final Size size;
  final double label;
  final String themeId;
  final bool beside;

  /// On the home screen already.
  final bool added;
  final VoidCallback onOpen;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final green = SoftTone.mint.ink(context);
    final picture = SizedBox.fromSize(
      size: size,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: KeyedSubtree(key: ValueKey(themeId), child: preview),
      ),
    );
    final words = SizedBox(
      height: label,
      child: Padding(
        // The button is drawn over the end.
        padding: const EdgeInsetsDirectional.only(start: 6, end: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FitText(tile.title, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700, height: 1.2)),
            FitText(
              added ? context.l10n.wdAdded : context.l10n.wdSizes(context.l10n.digits(tile.sizes.length)),
              style: context.tt.labelSmall?.copyWith(
                color: added ? green : context.cc.muted,
                fontWeight: added ? FontWeight.w700 : null,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
    final body = Semantics(
      container: true,
      button: true,
      excludeSemantics: true,
      label: '${tile.title}: ${tile.about}${added ? '. ${context.l10n.wdOnHomeShort}' : ''}',
      onTap: onOpen,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(26),
          onTap: onOpen,
          child: beside
              ? Row(
                  children: [
                    picture,
                    const SizedBox(width: 6),
                    Expanded(child: words),
                  ],
                )
              : Column(children: [picture, words]),
        ),
      ),
    );
    final button = Semantics(
      container: true,
      button: true,
      excludeSemantics: true,
      label: added ? context.l10n.wdIsAdded(tile.title) : context.l10n.wdAddNamed(tile.title),
      onTap: onAdd,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onAdd,
        child: SizedBox(
          width: 44,
          height: beside ? 44 : label,
          child: Align(
            alignment: AlignmentDirectional.centerEnd,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: added ? SoftTone.mint.fill(context) : Brand.royal,
                shape: BoxShape.circle,
              ),
              child: AppIcon(added ? AppIcons.check : AppIcons.add, size: 18, color: added ? green : Colors.white),
            ),
          ),
        ),
      ),
    );
    return SizedBox(
      width: beside ? null : size.width,
      child: Stack(
        alignment: beside ? AlignmentDirectional.centerEnd : AlignmentDirectional.bottomEnd,
        children: [body, button],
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
      label: '${context.l10n.shTheme(context.l10n.content(colors.name))}${locked ? ', Plus' : ''}',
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
                    PositionedDirectional(
                      end: 0,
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
