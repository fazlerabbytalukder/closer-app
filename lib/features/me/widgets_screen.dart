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
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/me/widget_previews.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final _canPinProvider = FutureProvider.autoDispose<bool>((ref) => WidgetBridge.canPin());

/// "My widgets": a home-screen mock-up, the widgets to add and the theme
/// picker (F2, F11).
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

    final widgets = [
      _WidgetInfo(
        title: friends ? 'Latest photo' : 'Love photo',
        subtitle: '$name’s latest photo, note or doodle',
        sizes: 'S · M · L',
        preview: PhotoWidgetPreview(themeId: shown),
        onAdd: () => pin(WidgetReceivers.partnerPhoto),
      ),
      _WidgetInfo(
        title: 'Countdown',
        subtitle: 'Days until you’re together',
        sizes: 'S · M',
        preview: CountdownWidgetPreview(themeId: shown),
        onAdd: () => pin(WidgetReceivers.countdown),
      ),
      _WidgetInfo(
        title: friends ? 'Streak plant' : 'Love plant',
        subtitle: 'Your shared plant and streak',
        sizes: 'S · M',
        preview: PlantWidgetPreview(themeId: shown),
        onAdd: () => pin(WidgetReceivers.plant),
      ),
      _WidgetInfo(
        title: 'Always with me',
        subtitle: 'A memory, a sweet line, time apart',
        sizes: 'S · M · L',
        preview: _AlwaysMini(themeId: shown),
        onAdd: () => context.push('/always'),
      ),
    ];

    final dark = Theme.of(context).brightness == Brightness.dark;
    final perRow = (MediaQuery.sizeOf(context).width - 40) / context.textGrowth < 240 ? 1 : 2;

    return Scaffold(
      body: ClockFade(
        child: ListView(
          padding: const EdgeInsets.only(bottom: Space.xl),
          children: [
            const VioletPageHeader(title: 'My widgets', backdropHeight: 76),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Keep $name on your home screen ${ref.watch(pairModeProvider).emoji}',
                    style: context.tt.headlineSmall?.copyWith(fontSize: 24),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Everything you two send shows up here instantly, no app to open.',
                    style: context.tt.bodyMedium?.copyWith(color: context.cc.muted),
                  ),
                  const SizedBox(height: Space.m),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: FakeHomeScreen(key: ValueKey(shown), themeId: shown),
                  ),
                  const SizedBox(height: Space.l),
                  Container(
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
                    decoration: BoxDecoration(
                      color: context.cc.card,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: dark ? null : softCardShadow,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _Heading(icon: AppIcons.palette, title: 'Theme', trailing: paletteFor(shown).name),
                        const SizedBox(height: Space.s),
                        SizedBox(
                          // Room for the names, also with big phone text.
                          height: 56 + 24 * context.textGrowth,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: WidgetThemes.all.length,
                            separatorBuilder: (_, _) => const SizedBox(width: 4),
                            itemBuilder: (context, i) {
                              final id = WidgetThemes.all[i];
                              return _ThemeSwatch(
                                palette: paletteFor(id),
                                selected: current == id,
                                previewing: _preview == id && _preview != current,
                                locked: WidgetThemes.plus.contains(id) && !plus,
                                onTap: () {
                                  HapticFeedback.selectionClick().ignore();
                                  setState(() => _preview = id == current ? null : id);
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    child: _preview != null && _preview != current
                        ? Padding(
                            padding: const EdgeInsets.only(top: Space.s),
                            child: _applyButton(_preview!, plus),
                          )
                        : const SizedBox(width: double.infinity),
                  ),
                  const SizedBox(height: Space.l),
                  const _Heading(icon: AppIcons.addToHomeScreen, title: 'Add a widget'),
                  const SizedBox(height: Space.s),
                  // Two in a row, as high as the taller one's text needs. One in a row
                  // when the text is too big for two.
                  for (var i = 0; i < widgets.length; i += perRow) ...[
                    if (i > 0) const SizedBox(height: Space.s + 4),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final (j, w) in widgets.skip(i).take(perRow).indexed) ...[
                            if (j > 0) const SizedBox(width: Space.s + 4),
                            Expanded(
                              child: _WidgetCard(
                                info: w,
                                wide: perRow == 1,
                              ).animate().fadeIn(delay: (60 * (i + j)).ms, duration: 300.ms).slideY(begin: 0.08),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: Space.m),
                  const AdBanner(),
                ],
              ),
            ),
          ],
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
            label: 'Unlock ${paletteFor(id).name} with Plus',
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
                showToast(context, 'Trying ${paletteFor(id).name} for 24 hours ${ref.read(pairModeProvider).emoji}');
              },
            ),
          ],
        ],
      );
    }
    return CloserButton(
      label: 'Use ${paletteFor(id).name} on my widgets',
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
      showToast(context, 'Your widgets are ${paletteFor(id).name} now ${ref.read(pairModeProvider).emoji}');
    }
  }
}

class _Heading extends StatelessWidget {
  const _Heading({required this.icon, required this.title, this.trailing});

  final IconData icon;
  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(color: SoftTone.pink.fill(context), shape: BoxShape.circle),
          child: AppIcon(icon, size: 17, color: SoftTone.pink.ink(context), twoTone: true),
        ),
        const SizedBox(width: Space.s),
        Text(title, style: context.tt.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
        const Spacer(),
        if (trailing != null) Text(trailing!, style: context.tt.labelLarge?.copyWith(color: context.cc.muted)),
      ],
    );
  }
}

class _WidgetInfo {
  const _WidgetInfo({
    required this.title,
    required this.subtitle,
    required this.sizes,
    required this.preview,
    required this.onAdd,
  });

  final String title;
  final String subtitle;
  final String sizes;
  final Widget preview;
  final VoidCallback onAdd;
}

/// A widget in the gallery: live preview, name, sizes and an Add button.
/// [wide]: the preview beside the text instead of above it.
class _WidgetCard extends StatelessWidget {
  const _WidgetCard({required this.info, this.wide = false});

  final _WidgetInfo info;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    // Figma: white card, preview filling the width, title + size chip,
    // description and a solid violet "+ Add" pill.
    final words = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          // The sizes go under the name when they don't fit beside it.
          child: SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 4,
              runSpacing: 4,
              children: [
                Text(info.title, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700, height: 1.15)),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: SoftTone.violet.fill(context),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    info.sizes,
                    style: context.tt.labelSmall?.copyWith(
                      color: SoftTone.violet.ink(context),
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 3),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(info.subtitle, style: context.tt.bodySmall?.copyWith(color: context.cc.muted, height: 1.25)),
          ),
        ),
        const SizedBox(height: 8),
        PillButton(label: 'Add', icon: AppIcons.add, height: 36, glow: false, onPressed: info.onAdd),
      ],
    );
    return Container(
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(22),
        boxShadow: dark ? null : softCardShadow,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: info.onAdd,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: wide
                ? Row(
                    children: [
                      SizedBox(width: 112, child: info.preview),
                      const SizedBox(width: 8),
                      Expanded(child: words),
                    ],
                  )
                : Column(
                    children: [
                      info.preview,
                      const SizedBox(height: 10),
                      Expanded(child: words),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

/// The medium "Always with me" widget shrunk into a gallery tile.
class _AlwaysMini extends ConsumerWidget {
  const _AlwaysMini({required this.themeId});

  final String themeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = paletteFor(themeId);
    return WidgetPreviewBox(
      child: WidgetFrame(
        palette: p,
        padding: 5,
        child: WidgetPhoto(
          palette: p,
          placeholder: ref.watch(pairModeProvider).emoji,
          overlay: const FitText(
            'Saw each other 3 h ago',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 10),
          ),
        ),
      ),
    );
  }
}

/// A theme: its gradient with a heart, a check when in use.
class _ThemeSwatch extends StatelessWidget {
  const _ThemeSwatch({
    required this.palette,
    required this.selected,
    required this.previewing,
    required this.locked,
    required this.onTap,
  });

  final WidgetPalette palette;
  final bool selected;
  final bool previewing;
  final bool locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final g = palette.gradient;
    final ring = selected || previewing;
    return Semantics(
      button: true,
      selected: selected,
      label: '${palette.name} theme${locked ? ', Plus' : ''}',
      child: GestureDetector(
        onTap: onTap,
        child: SizedBox(
          width: 58,
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(2.5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(17),
                  border: Border.all(color: ring ? context.cs.primary : Colors.transparent, width: 2),
                ),
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(13),
                    color: palette.bg,
                    gradient: g == null
                        ? null
                        : LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: g),
                    border: g == null ? Border.all(color: context.cs.outlineVariant) : null,
                    boxShadow: [
                      BoxShadow(color: palette.bg.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 4)),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      AppIcon(
                        selected ? AppIcons.check : AppIcons.favoriteFilled,
                        color: palette.text.withValues(alpha: selected ? 1 : 0.85),
                        size: 20,
                      ),
                      if (locked)
                        const Positioned(
                          top: 4,
                          right: 4,
                          child: AppIcon(AppIcons.workspacePremiumFilled, size: 15, color: Brand.amber),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 4),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  palette.name,
                  maxLines: 1,
                  style: context.tt.labelSmall?.copyWith(fontWeight: ring ? FontWeight.w700 : FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
