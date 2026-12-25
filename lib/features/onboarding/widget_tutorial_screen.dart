import 'dart:async';
import 'dart:math' as math;

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/notifications.dart';
import 'package:closer_app/core/services/widget_bridge.dart';
import 'package:closer_app/core/services/widget_contract.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/me/widget_previews.dart';
import 'package:closer_app/features/onboarding/onboarding_screens.dart' show SampleNotice;
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Whether this phone already lets the app post notifications (then the
/// screen that asks for them is skipped). Swapped in tests.
@visibleForTesting
Future<bool> Function() notificationsAllowed = () async {
  try {
    return await NotificationService.instance.areEnabled();
  } on Object catch (e) {
    debugPrint('notificationsAllowed: $e');
    return false;
  }
};

/// Whether the launcher can add a widget by itself. Swapped in tests.
@visibleForTesting
Future<bool> Function() canPinWidget = WidgetBridge.canPin;

/// How many Duosy widgets are on the home screen. Swapped in tests.
@visibleForTesting
Future<int> Function() installedWidgets = WidgetBridge.installedCount;

/// "Add widget to home screen" tutorial (plan 5.5): a phone on the violet
/// stage plays what the widget does, the ways to add it are below, and the
/// button stays in reach at the bottom.
class WidgetTutorialScreen extends ConsumerStatefulWidget {
  const WidgetTutorialScreen({super.key});

  @override
  ConsumerState<WidgetTutorialScreen> createState() => _WidgetTutorialScreenState();
}

class _WidgetTutorialScreenState extends ConsumerState<WidgetTutorialScreen> with WidgetsBindingObserver {
  // Nearly every Android launcher can; corrected as soon as it answers.
  bool _canPin = defaultTargetPlatform == TargetPlatform.android;
  bool _added = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(
      canPinWidget().then((v) {
        if (mounted) setState(() => _canPin = v);
      }),
    );
    unawaited(_checkAdded());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Back from the launcher's "add widget" sheet, or from adding it by hand.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(_checkAdded());
  }

  Future<void> _checkAdded() async {
    final added = await installedWidgets() > 0;
    if (!mounted || added == _added) return;
    if (added) HapticFeedback.mediumImpact().ignore();
    setState(() => _added = added);
  }

  Future<void> _add() async {
    HapticFeedback.selectionClick().ignore();
    await WidgetBridge.requestPin(WidgetReceivers.partnerPhoto);
  }

  Future<void> _finish() async {
    final flags = ref.read(onboardingFlagsProvider.notifier);
    await flags.mark(OnboardingFlags.widgetTutorial);
    // Allowed already (signed in again, or before on this phone): no need to ask.
    final allowed = await notificationsAllowed();
    if (allowed) await flags.mark(OnboardingFlags.notifications);
    if (mounted) context.go(allowed ? '/home' : '/notifications-permission');
  }

  @override
  Widget build(BuildContext context) {
    final name = ref.watch(partnerNameProvider);
    // White status bar icons: the stage behind them is violet in both modes.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, box) => Column(
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Column(
                          children: [
                            _Stage(height: (box.maxHeight * 0.48).clamp(290.0, 480.0), name: name),
                            Center(
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(maxWidth: 560),
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(24, 22, 24, 0),
                                  child: _Words(name: name, added: _added, canPin: _canPin),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // The page fades out above the buttons instead of being cut.
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      height: 24,
                      child: IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0),
                                Theme.of(context).scaffoldBackgroundColor,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              _ActionBar(canPin: _canPin, added: _added, onAdd: _add, onFinish: _finish),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------- stage

/// The violet top half: a phone rising from the bottom edge whose photo
/// widget gets a picture, with the two mascots looking on.
class _Stage extends ConsumerStatefulWidget {
  const _Stage({required this.height, required this.name});

  final double height;
  final String name;

  @override
  ConsumerState<_Stage> createState() => _StageState();
}

class _StageState extends ConsumerState<_Stage> with SingleTickerProviderStateMixin {
  /// One round of the story: the widget waits, a photo lands, it leaves.
  late final _story = AnimationController(vsync: this, duration: const Duration(milliseconds: 7000));

  /// The photo is in place: where it rests with animations turned off.
  static const _landed = 0.6;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      _story
        ..stop()
        ..value = _landed;
    } else if (!_story.isAnimating) {
      _story.repeat();
    }
  }

  @override
  void dispose() {
    _story.dispose();
    super.dispose();
  }

  /// 0 → 1 over [from]–[to], back to 0 over [out]–[gone].
  Animation<double> _visit(double from, double to, double out, double gone, {Curve curve = Curves.easeOutBack}) =>
      TweenSequence<double>([
        TweenSequenceItem(tween: ConstantTween(0), weight: from),
        TweenSequenceItem(
          tween: Tween<double>(begin: 0, end: 1).chain(CurveTween(curve: curve)),
          weight: to - from,
        ),
        TweenSequenceItem(tween: ConstantTween(1), weight: out - to),
        TweenSequenceItem(
          tween: Tween<double>(begin: 1, end: 0).chain(CurveTween(curve: Curves.easeInCubic)),
          weight: gone - out,
        ),
        TweenSequenceItem(tween: ConstantTween(0), weight: 1 - gone),
      ]).animate(_story);

  late final Animation<double> _photo = _visit(0.16, 0.24, 0.92, 0.97);
  late final Animation<double> _notice = _visit(0.19, 0.27, 0.86, 0.91);

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return Semantics(
      image: true,
      label: 'A phone’s home screen with a photo from ${widget.name} on the Duosy widget',
      child: ExcludeSemantics(
        child: SizedBox(
          height: widget.height,
          width: double.infinity,
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(36)),
            // A picture: big text settings must not push it apart.
            child: MediaQuery.withNoTextScaling(
              child: LayoutBuilder(
                builder: (context, box) {
                  final width = math.min<double>(box.maxWidth - 104, 300);
                  final scale = width / _Phone.width;
                  final edge = (box.maxWidth - width) / 2;
                  final phoneTop = top + 14;
                  return Stack(
                    children: [
                      const Positioned.fill(child: HeroBackdrop(radius: 0)),
                      // Light behind the phone, so it lifts off the violet.
                      Positioned(
                        left: edge - 90,
                        right: edge - 90,
                        top: phoneTop - 60,
                        height: width + 180,
                        child: const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: RadialGradient(colors: [Color(0x73FFFFFF), Color(0x00FFFFFF)], stops: [0.25, 1]),
                          ),
                        ),
                      ),
                      Positioned(
                        left: edge,
                        top: phoneTop,
                        width: width,
                        height: _Phone.height * scale,
                        child: FittedBox(child: _Phone(name: widget.name, story: _story, photo: _photo))
                            .animate()
                            .fadeIn(duration: 350.ms)
                            .slideY(begin: 0.22, end: 0, duration: 800.ms, curve: Curves.easeOutCubic),
                      ),
                      Positioned(
                        left: math.max(-16, edge - 84),
                        bottom: -26,
                        width: 104,
                        child: Image.asset('assets/together/streak_mascot.png')
                            .animate()
                            .slideY(begin: 1, end: 0, delay: 350.ms, duration: 700.ms, curve: Curves.easeOutBack)
                            .animate(onPlay: loopUnlessStill(context, reverse: true), delay: 1100.ms)
                            .moveY(begin: 0, end: -6, duration: 1900.ms, curve: Curves.easeInOut),
                      ),
                      // Cut off on its right and bottom: it peeks in from there.
                      Positioned(
                        right: 0,
                        bottom: -12,
                        width: 88,
                        child: Image.asset('assets/onboarding/ob1_mascot.png')
                            .animate()
                            .slideY(begin: 1, end: 0, delay: 480.ms, duration: 700.ms, curve: Curves.easeOutBack)
                            .animate(onPlay: loopUnlessStill(context, reverse: true), delay: 1250.ms)
                            .moveY(begin: 0, end: -7, duration: 1600.ms, curve: Curves.easeInOut),
                      ),
                      Positioned(
                        // Over the phone's top edge, clear of the date.
                        right: math.max(12, edge - 44),
                        top: math.max(top, phoneTop - 18),
                        child: FadeTransition(
                          opacity: _clamped(_notice),
                          child: ScaleTransition(
                            scale: Tween<double>(begin: 0.7, end: 1).animate(_notice),
                            alignment: Alignment.topRight,
                            child: Transform.rotate(
                              angle: 0.045,
                              child: SampleNotice(
                                icon: AppIcons.photo,
                                tone: SoftTone.pink,
                                title: widget.name,
                                text: 'sent a photo',
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// [a] without the overshoot of a bouncy curve, for an opacity.
Animation<double> _clamped(Animation<double> a) => a.drive(Tween<double>(begin: 0, end: 1).chain(_Clamp()));

class _Clamp extends Animatable<double> {
  @override
  double transform(double t) => t.clamp(0.0, 1.0);
}

/// The phone: a dark bezel around a home screen with the three widgets.
/// Drawn at one size and scaled by the stage.
class _Phone extends StatelessWidget {
  const _Phone({required this.name, required this.story, required this.photo});

  static const width = 280.0;
  static const height = 520.0;

  final String name;
  final Animation<double> story;
  final Animation<double> photo;

  @override
  Widget build(BuildContext context) {
    const theme = WidgetThemes.classic;
    final now = DateTime.now();
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: const Color(0xFF15112B),
        borderRadius: BorderRadius.circular(48),
        border: Border.all(color: const Color(0xFF5B4E9C), width: 1.5),
        boxShadow: const [BoxShadow(color: Color(0x80200A73), blurRadius: 44, offset: Offset(0, 22))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(39),
        child: Stack(
          children: [
            const Positioned.fill(child: _Wallpaper()),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _StatusLine(time: DateFormat(phoneUses24h ? 'H:mm' : 'h:mm').format(now)),
                  const SizedBox(height: 14),
                  Text(
                    DateFormat('EEEE, d MMMM').format(now),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _display.copyWith(fontSize: 17, color: Brand.ink),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: _PhotoLands(name: name, story: story, photo: photo),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Column(
                          children: [
                            CountdownWidgetPreview(themeId: theme),
                            SizedBox(height: 10),
                            PlantWidgetPreview(themeId: theme),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const _Dock(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

const _display = TextStyle(
  fontFamily: AppTheme.displayFamily,
  fontVariations: AppTheme.displayVariations,
  fontWeight: FontWeight.w600,
);

/// Soft lavender, pink and peach light, like a phone's own wallpapers.
class _Wallpaper extends StatelessWidget {
  const _Wallpaper();

  @override
  Widget build(BuildContext context) {
    Widget glow(Color c, Alignment at, double radius) => Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(center: at, radius: radius, colors: [c, c.withValues(alpha: 0)]),
        ),
      ),
    );
    return ColoredBox(
      color: const Color(0xFFEDE4FF),
      child: Stack(
        children: [
          glow(const Color(0xFFFFD3E8), const Alignment(-1, -0.9), 1.1),
          glow(const Color(0xFFC9B8FF), const Alignment(1.2, -0.3), 1),
          glow(const Color(0xFFFFE0CC), const Alignment(-0.9, 0.5), 0.9),
          glow(const Color(0xFFFFB8DA), Alignment.bottomRight, 1),
        ],
      ),
    );
  }
}

/// Time, camera hole and battery.
class _StatusLine extends StatelessWidget {
  const _StatusLine({required this.time});

  final String time;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 18,
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Text(
                time,
                style: const TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                  color: Brand.ink,
                ),
              ),
            ),
          ),
          Container(
            width: 15,
            height: 15,
            decoration: const BoxDecoration(color: Color(0xFF15112B), shape: BoxShape.circle),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: Container(
                width: 22,
                height: 11,
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(color: Brand.ink, borderRadius: BorderRadius.circular(4)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The photo widget as it is now ("Waiting for Sam’s first photo"), and over
/// it the sample photo that lands with a ring of light. A partner who has
/// sent one already is shown with their own photo instead.
class _PhotoLands extends ConsumerWidget {
  const _PhotoLands({required this.name, required this.story, required this.photo});

  final String name;
  final Animation<double> story;
  final Animation<double> photo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(authUidProvider).value;
    final pair = ref.watch(pairProvider).value;
    final hasOwn = me != null && pair?.latestItemByUser[pair.partnerOf(me)] != null;
    const now = PhotoWidgetPreview(themeId: WidgetThemes.classic);
    if (hasOwn) return now;
    final ring = CurvedAnimation(
      parent: story,
      curve: const Interval(0.18, 0.36, curve: Curves.easeOutCubic),
    );
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: AnimatedBuilder(
            animation: ring,
            builder: (_, _) => CustomPaint(painter: _RingPainter(ring.value)),
          ),
        ),
        now,
        Positioned.fill(
          child: FadeTransition(
            opacity: _clamped(photo),
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.8, end: 1).animate(photo),
              child: _SamplePhoto(name: name),
            ),
          ),
        ),
      ],
    );
  }
}

/// A ring of light that spreads from the widget's edge and fades.
class _RingPainter extends CustomPainter {
  const _RingPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0 || t >= 1) return;
    final r = RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(24)).inflate(16 * t);
    canvas.drawRRect(
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5 * (1 - t) + 1
        ..color = Colors.white.withValues(alpha: 0.9 * (1 - t)),
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.t != t;
}

/// The photo widget with a made-up picture: the two mascots at sunset.
class _SamplePhoto extends ConsumerWidget {
  const _SamplePhoto({required this.name});

  final String name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = paletteFor(WidgetThemes.classic);
    final from = ref.watch(pairModeProvider) == PairMode.friends ? '👋' : '💌';
    const label = TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 11);
    return WidgetPreviewBox(
      child: WidgetFrame(
        palette: p,
        padding: 5,
        child: WidgetPhoto(
          palette: p,
          photo: Stack(
            fit: StackFit.expand,
            children: [
              const CustomPaint(painter: _SunsetPainter()),
              Positioned(right: 0, bottom: 4, width: 84, child: Image.asset('assets/home/header_mascots.png')),
            ],
          ),
          badge: const WidgetHeartBadge(),
          overlay: Row(
            children: [
              Expanded(
                child: Text('$from $name', maxLines: 1, overflow: TextOverflow.ellipsis, style: label),
              ),
              const SizedBox(width: 4),
              Text('now', style: label.copyWith(fontSize: 9.5, color: const Color(0xD1FFFFFF))),
            ],
          ),
        ),
      ),
    );
  }
}

class _SunsetPainter extends CustomPainter {
  const _SunsetPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF8F7BFF), Color(0xFFFF9CC8), Color(0xFFFFD2A1)],
          stops: [0, 0.5, 0.85],
        ).createShader(Offset.zero & size),
    );
    final sun = Offset(w * 0.27, h * 0.44);
    canvas
      ..drawCircle(sun, w * 0.21, Paint()..color = const Color(0x40FFF6DC))
      ..drawCircle(sun, w * 0.13, Paint()..color = const Color(0xFFFFF3CF))
      ..drawPath(
        Path()
          ..moveTo(0, h * 0.68)
          ..quadraticBezierTo(w * 0.3, h * 0.5, w * 0.62, h * 0.7)
          ..quadraticBezierTo(w * 0.85, h * 0.8, w, h * 0.66)
          ..lineTo(w, h)
          ..lineTo(0, h)
          ..close(),
        Paint()..color = const Color(0xFFB07BE8),
      )
      ..drawPath(
        Path()
          ..moveTo(0, h * 0.84)
          ..quadraticBezierTo(w * 0.45, h * 0.66, w, h * 0.88)
          ..lineTo(w, h)
          ..lineTo(0, h)
          ..close(),
        Paint()..color = const Color(0xFF7A4BE0),
      );
  }

  @override
  bool shouldRepaint(_SunsetPainter old) => false;
}

/// The row of everyday apps under the widgets.
class _Dock extends StatelessWidget {
  const _Dock();

  @override
  Widget build(BuildContext context) {
    Widget app(IconData icon, Color light, Color deep) => Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [light, deep]),
      ),
      child: AppIcon(icon, color: Colors.white, size: 22, filled: true),
    );
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 11),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Colors.white.withValues(alpha: 0.7)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          app(AppIcons.phone, const Color(0xFF5FE0C8), Brand.green),
          app(AppIcons.chatBubble, const Color(0xFF9C7BFF), Brand.royal),
          app(AppIcons.cameraAlt, const Color(0xFFFF9AC4), Brand.pink),
          app(AppIcons.musicNote, const Color(0xFFFFCB7A), const Color(0xFFFF9440)),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------- words

/// Title, one line about the widget, and the card under them: how to add it
/// by hand, or a tip once it's there.
class _Words extends StatelessWidget {
  const _Words({required this.name, required this.added, required this.canPin});

  final String name;
  final bool added;
  final bool canPin;

  @override
  Widget build(BuildContext context) {
    final title = _display.copyWith(fontSize: 26, height: 1.2, color: context.cs.onSurface);
    final accent = TextStyle(color: inkOn(context, Brand.royal));
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      switchInCurve: Curves.easeOutCubic,
      layoutBuilder: (current, previous) =>
          Stack(alignment: Alignment.topCenter, children: [...previous, ?current]),
      child: Column(
        key: ValueKey(added),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Big already: a big text setting only grows it a little.
          MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.3,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: added ? 'All set! ' : 'Put '),
                  TextSpan(text: name, style: accent),
                  TextSpan(text: added ? ' is on your home screen' : ' on your home screen'),
                ],
              ),
              style: title,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            added
                ? 'Everything they send now shows up there, no app to open.'
                : 'The widget is the heart of Duosy. Everything they send shows up here instantly.',
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontWeight: FontWeight.w600,
              fontSize: 15,
              height: 1.45,
              color: context.cc.muted,
            ),
          ),
          const SizedBox(height: 18),
          if (added) const _ResizeTip() else _StepsCard(title: canPin ? 'Or place it yourself' : 'How to add it'),
        ],
      ),
    ).animate().fadeIn(delay: 150.ms, duration: 450.ms).slideY(begin: 0.06, end: 0, curve: Curves.easeOutCubic);
  }
}

BoxDecoration _card(BuildContext context) => BoxDecoration(
  color: context.cc.card,
  borderRadius: BorderRadius.circular(28),
  boxShadow: Theme.of(context).brightness == Brightness.dark ? null : softCardShadow,
);

const _steps = [
  (AppIcons.touchApp, SoftTone.violet, 'Hold', 'an empty home screen spot'),
  (AppIcons.widgets, SoftTone.pink, 'Find', '“Duosy” under Widgets'),
  (AppIcons.addToHomeScreen, SoftTone.mint, 'Drop', 'the photo widget in place'),
];

/// Hold → Find → Drop, side by side, or under each other where the phone is
/// too narrow (or the text too big) for three columns.
class _StepsCard extends StatelessWidget {
  const _StepsCard({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final text = MediaQuery.textScalerOf(context).scale(13) / 13;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
      decoration: _card(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontWeight: FontWeight.w700,
              fontSize: 13,
              color: context.cc.muted,
            ),
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, box) {
              if (box.maxWidth / 3 < 84 * text) {
                return Column(
                  children: [
                    for (final (i, s) in _steps.indexed) ...[
                      if (i > 0) const SizedBox(height: 14),
                      _StepView(n: i + 1, step: s, row: true),
                    ],
                  ],
                );
              }
              return Stack(
                children: [
                  Positioned(
                    left: box.maxWidth / 6 + 32,
                    right: box.maxWidth / 6 + 32,
                    top: _StepView.badge / 2 - 1,
                    height: 2,
                    child: CustomPaint(
                      painter: _DashPainter(
                        color: inkOn(context, Brand.blue100).withValues(alpha: 0.8),
                        gap: _StepView.badge + 16,
                      ),
                    ),
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final (i, s) in _steps.indexed) Expanded(child: _StepView(n: i + 1, step: s)),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

/// Two dashed stretches with a [gap] in the middle, where the second step is.
class _DashPainter extends CustomPainter {
  const _DashPainter({required this.color, required this.gap});

  final Color color;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final y = size.height / 2;
    final stretch = (size.width - gap) / 2;
    if (stretch < 4) return;
    for (final from in [0.0, stretch + gap]) {
      for (var x = from; x <= from + stretch; x += 7) {
        canvas.drawLine(Offset(x, y), Offset(math.min(x + 2, from + stretch), y), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashPainter old) => old.color != color || old.gap != gap;
}

class _StepView extends StatelessWidget {
  const _StepView({required this.n, required this.step, this.row = false});

  static const badge = 48.0;

  final int n;
  final (IconData, SoftTone, String, String) step;
  final bool row;

  @override
  Widget build(BuildContext context) {
    final (icon, tone, title, text) = step;
    final ink = tone.ink(context);
    final picture = SizedBox.square(
      dimension: badge,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(17)),
              child: Center(child: AppIcon(icon, size: 23, color: ink, twoTone: true)),
            ),
          ),
          Positioned(
            right: -5,
            top: -5,
            child: Container(
              width: 20,
              height: 20,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: ink,
                shape: BoxShape.circle,
                border: Border.all(color: context.cc.card, width: 2),
              ),
              child: Text(
                '$n',
                textScaler: TextScaler.noScaling,
                style: _display.copyWith(fontSize: 10.5, height: 1, color: context.cc.card),
              ),
            ),
          ),
        ],
      ),
    );
    final align = row ? TextAlign.start : TextAlign.center;
    final words = Column(
      crossAxisAlignment: row ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Text(
          title,
          textAlign: align,
          style: _display.copyWith(fontSize: 16, height: 1.2, color: context.cs.onSurface),
        ),
        const SizedBox(height: 3),
        Text(
          text,
          textAlign: align,
          style: TextStyle(
            fontFamily: AppTheme.fontFamily,
            fontWeight: FontWeight.w600,
            fontSize: 13,
            height: 1.3,
            color: context.cc.muted,
          ),
        ),
      ],
    );
    return MergeSemantics(
      child: row
          ? Row(
              children: [
                picture,
                const SizedBox(width: 14),
                Expanded(child: words),
              ],
            )
          : Column(
              children: [
                picture,
                const SizedBox(height: 8),
                Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: words),
              ],
            ),
    );
  }
}

/// Once it's there: the widget can be made bigger.
class _ResizeTip extends StatelessWidget {
  const _ResizeTip();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _card(context),
      child: Row(
        children: [
          const IconTile(icon: AppIcons.openInFull, tone: SoftTone.violet, size: 48, filled: true),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Want bigger photos?',
                  style: _display.copyWith(fontSize: 16, height: 1.2, color: context.cs.onSurface),
                ),
                const SizedBox(height: 3),
                Text(
                  'Long-press the widget and drag its edges.',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    height: 1.3,
                    color: context.cc.muted,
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

// --------------------------------------------------------------------- action

/// Always in reach: add the widget, or go on.
class _ActionBar extends StatelessWidget {
  const _ActionBar({required this.canPin, required this.added, required this.onAdd, required this.onFinish});

  final bool canPin;
  final bool added;
  final VoidCallback onAdd;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 4, 24, 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (canPin && !added)
                  PillButton(label: 'Add to home screen', icon: AppIcons.addToHomeScreen, onPressed: onAdd)
                else
                  PillButton(label: 'Done', icon: added ? AppIcons.check : null, onPressed: onFinish),
                const SizedBox(height: 4),
                // Keeps its room once the widget is there, so nothing jumps.
                Visibility(
                  visible: !added,
                  maintainSize: true,
                  maintainAnimation: true,
                  maintainState: true,
                  child: TextButton(
                    onPressed: onFinish,
                    child: Text(
                      'I’ll do it later',
                      style: context.tt.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                    ),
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
