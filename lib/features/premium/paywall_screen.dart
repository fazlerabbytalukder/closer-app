import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// Duosy Plus paywall (plan section 11).
///
/// Production: offerings from RevenueCat (`purchases_flutter`), products
/// `closer_plus_monthly` / `closer_plus_yearly`, no free trial; the
/// RevenueCat webhook writes `pairs/{pairId}.premium` so both partners get
/// Plus. In demo mode the purchase toggles Plus locally.
class PaywallScreen extends ConsumerStatefulWidget {
  const PaywallScreen({required this.trigger, super.key});

  final String trigger;

  @override
  ConsumerState<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends ConsumerState<PaywallScreen> {
  bool _yearly = true;
  bool _busy = false;

  // Best friends don't have the Spicy pack.
  static List<(IconData, SoftTone, String)> _features(BuildContext context, PairMode mode) => [
    if (AppConfig.callsEnabled) (AppIcons.callFilled, SoftTone.mint, context.l10n.pwCalls),
    (AppIcons.photoLibrary, SoftTone.pink, context.l10n.pwPhotos),
    (AppIcons.nightlight, SoftTone.violet, context.l10n.pwPacks(mode == PairMode.couple ? 'couple' : 'friends')),
    (AppIcons.event, SoftTone.blue, context.l10n.pwCountdowns),
    (AppIcons.photoCamera, SoftTone.mint, context.l10n.pwMemories),
    (AppIcons.palette, SoftTone.yellow, context.l10n.pwThemes),
    (AppIcons.acUnit, SoftTone.blue, context.l10n.pwFreezes),
  ];

  String get _headline => switch (widget.trigger) {
    'calls' => context.l10n.pwH1,
    'sends' => context.l10n.pwH2,
    'countdowns' => context.l10n.pwH3,
    'memories' => context.l10n.pwH4,
    'packs' => context.l10n.pwH5,
    'themes' || 'stickers' => context.l10n.pwH6,
    _ => 'Duosy Plus',
  };

  Future<void> _buy() async {
    setState(() => _busy = true);
    final backend = ref.read(backendProvider);
    final ok = await runAction(context, () async {
      if (!backend.isSimulated) {
        throw UnsupportedError('RevenueCat is not configured yet');
      }
      await backend.debugSetPremium(active: true);
    });
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) {
      hapticMedium();
      showToast(context, context.l10n.pwWelcome(context.l10n.partnerName(ref.read(partnerNameProvider))));
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final plus = ref.watch(isPlusProvider);
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final backend = ref.watch(backendProvider);
    final top = MediaQuery.paddingOf(context).top;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ClockFade(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // Violet header: close button, the mascot and the headline.
                  Stack(
                    children: [
                      const Positioned.fill(child: HeroBackdrop(radius: 32)),
                      Padding(
                        padding: EdgeInsets.fromLTRB(24, top + 12, 24, 28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: HeaderIconButton(
                                icon: AppIcons.close,
                                tooltip: context.l10n.commonClose,
                                onTap: () => context.pop(),
                              ),
                            ),
                            Center(
                              child: Image.asset('assets/together/streak_mascot.png', width: 112, height: 122)
                                  .animate(onPlay: loopUnlessStill(context, reverse: true))
                                  .moveY(begin: 0, end: -6, duration: 1800.ms, curve: Curves.easeInOut),
                            ),
                            const SizedBox(height: 10),
                            Center(child: _PlusTag(active: plus)),
                            const SizedBox(height: 10),
                            Text(
                              _headline,
                              textAlign: TextAlign.center,
                              style: context.tt.headlineMedium?.copyWith(
                                color: Colors.white,
                                fontSize: 30,
                                height: 1.15,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              context.l10n.pwOne(name),
                              textAlign: TextAlign.center,
                              style: context.tt.bodyLarge?.copyWith(
                                color: Colors.white.withValues(alpha: 0.85),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          decoration: BoxDecoration(
                            color: context.cc.card,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: dark ? null : softCardShadow,
                          ),
                          child: Column(
                            children: [
                              for (final (icon, tone, text) in _features(context, ref.watch(pairModeProvider)))
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                                  child: Row(
                                    children: [
                                      IconTile(icon: icon, tone: tone, size: 38, filled: true),
                                      const SizedBox(width: 13),
                                      Expanded(
                                        child: Text(
                                          text,
                                          style: context.tt.titleSmall?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            height: 1.3,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      AppIcon(AppIcons.check, size: 18, color: SoftTone.mint.ink(context)),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                        if (!plus) ...[
                          const SizedBox(height: 18),
                          _Plan(
                            title: context.l10n.pwYearly,
                            price: r'$29.99',
                            per: context.l10n.pwPerYear,
                            note: context.l10n.pwNote(r'$2.50'),
                            selected: _yearly,
                            badge: context.l10n.pwBest,
                            onTap: () => setState(() => _yearly = true),
                          ),
                          const SizedBox(height: 10),
                          _Plan(
                            title: context.l10n.pwMonthly,
                            price: r'$4.99',
                            per: context.l10n.pwPerMonth,
                            note: context.l10n.pwCancel,
                            selected: !_yearly,
                            onTap: () => setState(() => _yearly = false),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (plus) ...[
                    Text(
                      context.l10n.pwHave(name, ref.watch(pairModeProvider) == PairMode.friends ? '✨' : '💖'),
                      textAlign: TextAlign.center,
                      style: context.tt.titleMedium,
                    ),
                    const SizedBox(height: 14),
                    CloserButton(
                      label: context.l10n.pwManage,
                      kind: CloserButtonKind.secondary,
                      onPressed: () => launchUrl(
                        Uri.parse('https://play.google.com/store/account/subscriptions?package=com.duosy.app'),
                        mode: LaunchMode.externalApplication,
                      ),
                    ),
                    if (backend.isSimulated)
                      CloserButton(
                        label: context.l10n.pwDemoTurnOff,
                        kind: CloserButtonKind.ghost,
                        onPressed: () => runAction(context, () => backend.debugSetPremium(active: false)),
                      ),
                  ] else ...[
                    PillButton(
                      label: context.l10n.pwSubscribe,
                      icon: AppIcons.autoAwesomeFilled,
                      color: const Color(0xFFD6246E),
                      loading: _busy,
                      onPressed: _buy,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${_yearly ? context.l10n.pwPriceYear(r'$29.99') : context.l10n.pwPriceMonth(r'$4.99')}${backend.isSimulated ? ' ${context.l10n.pwDemoNoCharge}' : ''}',
                      textAlign: TextAlign.center,
                      style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
                    ),
                    TextButton(
                      onPressed: () => showHint(
                        context,
                        backend.isSimulated ? context.l10n.pwDemoNothingRestore : context.l10n.pwRestoring,
                      ),
                      child: Text(context.l10n.pwRestore),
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

/// Frosted "Duosy Plus" pill on the header.
class _PlusTag extends StatelessWidget {
  const _PlusTag({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsetsDirectional.fromSTEB(10, 5, 13, 5),
    decoration: ShapeDecoration(
      color: Colors.white.withValues(alpha: 0.2),
      shape: StadiumBorder(side: BorderSide(color: Colors.white.withValues(alpha: 0.4))),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AppIcon(AppIcons.autoAwesomeFilled, size: 15, color: Colors.white),
        const SizedBox(width: 5),
        Text(
          active ? context.l10n.pwOn : 'Duosy Plus',
          style: context.tt.labelMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
        ),
      ],
    ),
  );
}

/// A plan card: lavender with a violet ring and check when chosen.
class _Plan extends StatelessWidget {
  const _Plan({
    required this.title,
    required this.price,
    required this.per,
    required this.note,
    required this.selected,
    required this.onTap,
    this.badge,
  });

  final String title;
  final String price;
  final String per;
  final String note;
  final bool selected;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 16, 14),
          decoration: BoxDecoration(
            color: selected ? SoftTone.violet.fill(context) : context.cc.card,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: selected ? Brand.royal : Colors.transparent, width: 2),
            boxShadow: dark || selected ? null : softCardShadow,
          ),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? Brand.royal : Colors.transparent,
                  border: selected
                      ? null
                      : Border.all(color: dark ? Colors.white38 : const Color(0xFFC6B6FF), width: 1.6),
                ),
                child: selected ? const AppIcon(AppIcons.check, size: 13, color: Colors.white) : null,
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(title, style: context.tt.titleMedium?.copyWith(fontSize: 18)),
                        if (badge != null) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                            decoration: const ShapeDecoration(color: Color(0xFFD6246E), shape: StadiumBorder()),
                            child: Text(
                              badge!,
                              style: context.tt.labelSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      note,
                      style: context.tt.bodySmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),
              Text(price, style: context.tt.titleLarge?.copyWith(fontSize: 20)),
              const SizedBox(width: 3),
              Text(
                per,
                style: context.tt.bodySmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
