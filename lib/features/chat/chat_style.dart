import 'dart:ui' as ui;

import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';

/// The chat's look: its backdrop, the frosted bars, the colours that run
/// through your own bubbles, and the hello of a chat with nothing in it.
abstract final class ChatColors {
  /// Your bubbles, from the top of the screen to the bottom: one sweep of
  /// colour the whole chat shares, so a bubble changes as it scrolls. White
  /// text reads on every shade of it.
  static const flow = [Color(0xFFC2378F), Color(0xFF8F3FE0), Color(0xFF5F35EC)];

  /// Send, record, and the ring round your partner's photo.
  static const action = [Brand.royalLight, Brand.royal];
  static const ring = [Color(0xFFFF7AB8), Color(0xFF8A4DFF)];

  /// The camera that films a disappearing snap.
  static const snap = [Color(0xFFFF5FA2), Color(0xFFC2378F)];

  static const seenInk = Color(0xFFC2185B);
  static const failed = Color(0xFFD64560);

  static List<Color> page(bool dark) => dark
      ? const [Color(0xFF1D1840), Brand.darkBg, Color(0xFF1B1430)]
      : const [Color(0xFFF1EBFF), Color(0xFFF9F6FF), Color(0xFFFFF3F9)];

  /// Your partner's bubbles, day labels, the reply box: one solid step
  /// above the page.
  static Color raised(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? Brand.darkSurfaceHigh : Colors.white;

  /// The hairline that keeps white on lavender crisp.
  static Color line(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? const Color(0x14FFFFFF) : const Color(0xFFECE5FF);
}

/// Behind the messages: lavender running into a blush, with two soft glows.
class ChatBackdrop extends StatelessWidget {
  const ChatBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    Widget glow(Color color) => DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)], stops: const [0, 0.7]),
      ),
    );
    return RepaintBoundary(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: ChatColors.page(dark),
          ),
        ),
        child: Stack(
          children: [
            PositionedDirectional(
              start: -170,
              top: -120,
              width: 460,
              height: 460,
              child: glow(dark ? const Color(0x3D7A45F0) : const Color(0x38A98BFF)),
            ),
            PositionedDirectional(
              end: -190,
              bottom: -60,
              width: 480,
              height: 480,
              child: glow(dark ? const Color(0x26FF5C9E) : const Color(0x33FF9AD5)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Fades the messages out where they pass behind a bar, and under the clock
/// and battery, so those stay readable over any message.
class ChatEdgeFade extends StatelessWidget {
  const ChatEdgeFade.top({required this.height, super.key}) : _top = true;
  const ChatEdgeFade.bottom({required this.height, super.key}) : _top = false;

  final double height;
  final bool _top;

  @override
  Widget build(BuildContext context) {
    final page = ChatColors.page(Theme.of(context).brightness == Brightness.dark);
    final color = _top ? page.first : page.last;
    return IgnorePointer(
      child: SizedBox(
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: _top ? Alignment.topCenter : Alignment.bottomCenter,
              end: _top ? Alignment.bottomCenter : Alignment.topCenter,
              // Solid behind the clock and the battery: no half-seen words there.
              colors: [color, color, color.withValues(alpha: 0)],
              stops: const [0, 0.48, 1],
            ),
          ),
        ),
      ),
    );
  }
}

/// A disappearing snap: a solid video camera with a spark cut out of it.
class SnapIcon extends StatelessWidget {
  const SnapIcon({super.key, this.color, this.size = 24});

  /// The icon theme's colour when null.
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _SnapPainter(color ?? IconTheme.of(context).color ?? Colors.white));
}

class _SnapPainter extends CustomPainter {
  const _SnapPainter(this.color);

  final Color color;

  /// Drawn on a 24×24 grid.
  static final Path _camera = () {
    const c = Offset(8.6, 12);
    const r = 4.2;
    final spark = Path()
      ..moveTo(c.dx, c.dy - r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx + r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy + r)
      ..quadraticBezierTo(c.dx, c.dy, c.dx - r, c.dy)
      ..quadraticBezierTo(c.dx, c.dy, c.dx, c.dy - r)
      ..close();
    final body = Path()..addRRect(RRect.fromLTRBR(1, 5, 16.2, 19, const Radius.circular(4.8)));
    return Path.combine(PathOperation.difference, body, spark);
  }();
  static final Path _lens = Path()
    ..moveTo(18.7, 10.5)
    ..lineTo(22, 8.4)
    ..lineTo(22, 15.6)
    ..lineTo(18.7, 13.5)
    ..close();

  @override
  void paint(Canvas canvas, Size size) {
    final fill = Paint()..color = color;
    canvas
      ..scale(size.width / 24)
      ..drawPath(_camera, fill)
      ..drawPath(_lens, fill)
      // Rounds the lens's corners.
      ..drawPath(
        _lens,
        Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..strokeJoin = StrokeJoin.round,
      );
  }

  @override
  bool shouldRepaint(_SnapPainter old) => old.color != color;
}

/// A frosted bar floating over the messages (the header and the composer).
class ChatGlass extends StatelessWidget {
  const ChatGlass({required this.child, super.key, this.radius = 30, this.padding = EdgeInsets.zero, this.lit = false});

  final Widget child;
  final double radius;
  final EdgeInsetsGeometry padding;

  /// A violet edge (the message box has the keyboard).
  final bool lit;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final shape = BorderRadius.circular(radius);
    return CustomPaint(
      painter: _GlassShadow(radius, dark ? const Color(0x66000000) : const Color(0x246A3DF0)),
      child: ClipRRect(
        borderRadius: shape,
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: padding,
            decoration: BoxDecoration(
              borderRadius: shape,
              color: dark ? const Color(0xD12A2659) : const Color(0xD9FFFFFF),
              border: Border.all(
                color: lit
                    ? context.cs.primary.withValues(alpha: dark ? 0.7 : 0.45)
                    : (dark ? const Color(0x1FFFFFFF) : Colors.white),
                width: 1.4,
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// The bar's soft shadow, only outside the bar: it is see-through, a shadow
/// under it would show. (`BlurStyle.outer` leaves a bare strip where the
/// shadow is moved down.)
class _GlassShadow extends CustomPainter {
  const _GlassShadow(this.radius, this.color);

  final double radius;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final bar = RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius));
    canvas
      ..save()
      ..clipPath(
        Path()
          ..fillType = PathFillType.evenOdd
          ..addRect((Offset.zero & size).inflate(60))
          ..addRRect(bar),
      )
      ..drawRRect(
        bar.deflate(4).shift(const Offset(0, 8)),
        Paint()
          ..color = color
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, Shadow.convertRadiusToSigma(26)),
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_GlassShadow old) => old.color != color || old.radius != radius;
}

/// Paints [ChatColors.flow] over the whole chat and shows the part behind
/// this bubble, so all of them share one sweep of colour while scrolling.
class ChatFlow extends StatelessWidget {
  const ChatFlow({required this.radius, required this.child, super.key});

  final BorderRadius radius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _FlowPainter(list: Scrollable.maybeOf(context), bubble: context, radius: radius),
      child: child,
    );
  }
}

class _FlowPainter extends CustomPainter {
  _FlowPainter({required this.list, required this.bubble, required this.radius}) : super(repaint: list?.position);

  final ScrollableState? list;
  final BuildContext bubble;
  final BorderRadius radius;

  @override
  void paint(Canvas canvas, Size size) {
    var top = 0.0;
    var height = size.height;
    final view = list?.context.findRenderObject();
    final box = bubble.findRenderObject();
    if (view is RenderBox && box is RenderBox && view.hasSize && box.hasSize) {
      top = box.localToGlobal(Offset.zero, ancestor: view).dy;
      height = view.size.height;
    }
    final paint = Paint()
      ..shader = ui.Gradient.linear(Offset(0, -top), Offset(size.width * 0.35, height - top), ChatColors.flow, const [
        0,
        0.45,
        1,
      ]);
    canvas.drawRRect(radius.toRRect(Offset.zero & size), paint);
  }

  // A new message moves the ones above it without a scroll.
  @override
  bool shouldRepaint(_FlowPainter old) => true;
}

/// The corners of a bubble: round, and tight on the sender's side where it
/// meets the next one of the same run.
BorderRadius chatBubbleRadius(BuildContext context, {required bool mine, required bool first, required bool last}) {
  const round = Radius.circular(22);
  const tight = Radius.circular(7);
  final top = first ? round : tight;
  final bottom = last ? round : tight;
  final radius = mine
      ? BorderRadiusDirectional.only(topStart: round, bottomStart: round, topEnd: top, bottomEnd: bottom)
      : BorderRadiusDirectional.only(topEnd: round, bottomEnd: round, topStart: top, bottomStart: bottom);
  return radius.resolve(Directionality.of(context));
}

final _emoji = RegExp(
  // Valid with `unicode` on: the lint doesn't know \p{…}.
  // ignore: valid_regexps
  r'^(?:\p{Extended_Pictographic}|\p{Regional_Indicator}{2})[\p{Emoji_Modifier}\p{Extended_Pictographic}\u200D\uFE0F]*$',
  unicode: true,
);

/// How many emoji [text] is, if it's one to three of them and nothing else
/// (those show big, with no bubble); otherwise 0.
int chatEmojiCount(String text) {
  // Three of the longest (families, flags) stay well under this.
  if (text.isEmpty || text.length > 60) return 0;
  final parts = text.replaceAll(RegExp(r'\s'), '').characters;
  if (parts.isEmpty || parts.length > 3) return 0;
  return parts.every(_emoji.hasMatch) ? parts.length : 0;
}

/// Your partner's photo with a pink-to-violet ring.
class ChatAvatar extends StatelessWidget {
  const ChatAvatar({required this.name, super.key, this.photo, this.size = 44});

  final String name;
  final String? photo;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(2),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: ChatColors.ring),
      ),
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(shape: BoxShape.circle, color: ChatColors.raised(context)),
        child: Avatar(name: name, photo: photo, size: size - 8),
      ),
    );
  }
}

/// How long messages stay, as a tappable pill: opens the setting.
class ChatTtlPill extends StatelessWidget {
  const ChatTtlPill({required this.ttl, required this.onTap, super.key});

  final ChatTtl ttl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = switch (ttl) {
      ChatTtl.never => context.l10n.chatKept,
      ChatTtl.viewed => context.l10n.chatGoViewed,
      _ => context.l10n.chatGoAfter(ttl.labelIn(context.l10n)),
    };
    return Material(
      color: ChatColors.raised(context).withValues(alpha: 0.75),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: ChatColors.line(context)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 9, 14, 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(
                ttl == ChatTtl.never ? AppIcons.timerOff : AppIcons.timer,
                size: 17,
                color: SoftTone.pink.ink(context),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  text,
                  style: context.tt.labelMedium?.copyWith(
                    color: context.cs.onSurface.withValues(alpha: 0.72),
                    fontWeight: FontWeight.w700,
                    height: 1.25,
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

/// A chat with nothing in it yet: the two mascots say hi, and a few first
/// lines to start from. Tapping one puts it in the message box, to send or
/// change.
class ChatHello extends StatelessWidget {
  const ChatHello({
    required this.name,
    required this.friends,
    required this.ttl,
    required this.onTtl,
    required this.onStarter,
    super.key,
  });

  final String name;

  /// A pair of friends: no sweet nothings.
  final bool friends;
  final ChatTtl ttl;
  final VoidCallback onTtl;
  final ValueChanged<String> onStarter;

  @override
  Widget build(BuildContext context) {
    final bars = MediaQuery.paddingOf(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return LayoutBuilder(
      builder: (context, box) {
        final free = box.maxHeight - bars.vertical;
        // The keyboard is up, or a short phone: smaller mascots.
        final art = (free * 0.34).clamp(96.0, 196.0);
        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(24, bars.top + 12, 24, bars.bottom + 12),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: (free - 24).clamp(0, double.infinity)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: art * 1.3,
                      height: art * 1.1,
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          colors: dark
                              ? const [Color(0x596A3DF0), Color(0x006A3DF0)]
                              : const [Color(0x59C6B6FF), Color(0x00C6B6FF)],
                          stops: const [0, 0.72],
                        ),
                      ),
                    ),
                    Image.asset('assets/onboarding/ob3_mascots.png', height: art, excludeFromSemantics: true)
                        .animate(onPlay: loopUnlessStill(context, reverse: true))
                        .moveY(begin: 0, end: -7, duration: 1800.ms, curve: Curves.easeInOut),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  context.l10n.chatSayHi(name),
                  textAlign: TextAlign.center,
                  style: context.tt.headlineSmall?.copyWith(fontSize: 25, height: 1.15),
                ),
                const SizedBox(height: 6),
                Text(
                  context.l10n.chatOnlyTwo,
                  textAlign: TextAlign.center,
                  style: context.tt.bodyMedium?.copyWith(color: context.cc.muted, height: 1.4),
                ),
                const SizedBox(height: 20),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final line in [
                      if (friends) ...[
                        context.l10n.chatStarterHeyFriend,
                        context.l10n.chatStarterGuess,
                      ] else ...[
                        context.l10n.chatStarterHeyCouple,
                        context.l10n.chatStarterThinking,
                      ],
                      context.l10n.chatStarterDay,
                    ])
                      _Starter(text: line, onTap: () => onStarter(line)),
                  ],
                ),
                const SizedBox(height: 18),
                ChatTtlPill(ttl: ttl, onTap: onTtl),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Starter extends StatelessWidget {
  const _Starter({required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: SoftTone.violet.fill(context),
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          child: Text(
            text,
            style: context.tt.labelLarge?.copyWith(color: SoftTone.violet.ink(context), fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}

/// Where the chat begins (nothing older): the two of you, and how long
/// messages stay.
class ChatStart extends StatelessWidget {
  const ChatStart({
    required this.name,
    required this.partner,
    required this.me,
    required this.ttl,
    required this.onTtl,
    required this.older,
    super.key,
  });

  final String name;
  final AppUser? partner;
  final AppUser? me;
  final ChatTtl ttl;
  final VoidCallback onTtl;

  /// Older messages are still loading in above: just the setting.
  final bool older;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
      child: Column(
        children: [
          if (!older) ...[
            AvatarPair(
              me: me?.displayName ?? context.l10n.chatYou,
              partner: partner?.displayName ?? name,
              mePhoto: me?.photoUrl,
              partnerPhoto: partner?.photoUrl,
              size: 54,
              ring: ChatColors.raised(context),
            ),
            const SizedBox(height: 14),
            Text(
              context.l10n.homeYouAnd(name),
              textAlign: TextAlign.center,
              style: context.tt.titleLarge?.copyWith(fontSize: 19, height: 1.15),
            ),
            const SizedBox(height: 12),
          ],
          ChatTtlPill(ttl: ttl, onTap: onTtl),
        ],
      ),
    );
  }
}

/// Shows up once you've scrolled away from the newest message; back to it.
class ChatDownButton extends StatelessWidget {
  const ChatDownButton({required this.shown, required this.onTap, super.key});

  final bool shown;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !shown,
      child: ExcludeSemantics(
        excluding: !shown,
        child: AnimatedScale(
          scale: shown ? 1 : 0.6,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutBack,
          child: AnimatedOpacity(
            opacity: shown ? 1 : 0,
            duration: const Duration(milliseconds: 150),
            child: Tooltip(
              message: context.l10n.chatNewest,
              child: Material(
                color: ChatColors.raised(context),
                elevation: 6,
                shadowColor: const Color(0x666A3DF0),
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: onTap,
                  child: SizedBox(
                    width: 44,
                    height: 44,
                    child: AppIcon(AppIcons.keyboardArrowDown, size: 22, color: context.cs.primary),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
