import 'dart:io';
import 'dart:ui' show ImageFilter;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/theme/gloss.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/loader.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

enum CloserButtonKind { primary, accent, secondary, ghost }

/// Pill button used across the app.
class CloserButton extends StatelessWidget {
  const CloserButton({
    required this.label,
    required this.onPressed,
    super.key,
    this.kind = CloserButtonKind.primary,
    this.icon,
    this.loading = false,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final CloserButtonKind kind;
  final IconData? icon;
  final bool loading;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final child = loading
        // Compact buttons go grey while busy: the brand colours read on it.
        ? const AppLoader(size: 26)
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[AppIcon(icon, size: 20), const SizedBox(width: 8)],
              Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
            ],
          );
    final onTap = loading ? null : onPressed;
    final dark = Theme.of(context).brightness == Brightness.dark;
    // Full width: the design system's pill button (violet, pink, or the
    // lavender secondary). Hugging its label: the themed pill buttons.
    if (expand && kind != CloserButtonKind.ghost) {
      return switch (kind) {
        CloserButtonKind.accent => PillButton(
          label: label,
          icon: icon,
          loading: loading,
          color: const Color(0xFFD6246E),
          onPressed: onPressed,
        ),
        CloserButtonKind.secondary => PillButton(
          label: label,
          icon: icon,
          loading: loading,
          glow: false,
          color: dark ? Brand.royal.withValues(alpha: 0.18) : Brand.blue50,
          foreground: dark ? Brand.blue100 : Brand.royal,
          onPressed: onPressed,
        ),
        _ => PillButton(label: label, icon: icon, loading: loading, onPressed: onPressed),
      };
    }
    final Widget button = switch (kind) {
      CloserButtonKind.primary => FilledButton(onPressed: onTap, child: child),
      CloserButtonKind.accent => FilledButton(
        style: FilledButton.styleFrom(backgroundColor: const Color(0xFFD6246E), foregroundColor: Colors.white),
        onPressed: onTap,
        child: child,
      ),
      CloserButtonKind.secondary => OutlinedButton(onPressed: onTap, child: child),
      CloserButtonKind.ghost => TextButton(onPressed: onTap, child: child),
    };
    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

/// Rounded white card with optional tap.
class CloserCard extends StatelessWidget {
  const CloserCard({
    required this.child,
    super.key,
    this.onTap,
    this.padding = const EdgeInsets.all(Space.m),
    this.color,
    this.gradient,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final Color? color;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    // The design system's white card: 24px corners and a soft violet glow.
    return Container(
      decoration: BoxDecoration(
        color: gradient == null ? (color ?? context.cc.card) : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: dark || color != null || gradient != null ? null : softCardShadow,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// Image from a local file path or a URL.
class AppImage extends StatelessWidget {
  const AppImage(this.source, {super.key, this.fit = BoxFit.cover, this.loading});

  final String? source;
  final BoxFit fit;

  /// Shown while it loads instead of the shimmer (a blurred preview).
  final Widget? loading;

  @override
  Widget build(BuildContext context) {
    final s = source;
    final placeholder = ColoredBox(color: context.cs.surfaceContainer);
    if (s == null || s.isEmpty) return loading ?? placeholder;
    if (s.startsWith('http')) {
      return CachedNetworkImage(
        imageUrl: s,
        fit: fit,
        // Sized like the plain placeholder (fills what it's given), just
        // shimmering while it loads.
        placeholder: (_, _) => loading ?? Shimmer(child: placeholder),
        errorWidget: (_, url, error) {
          debugPrint('AppImage failed ($url): $error');
          // A download cut off by a bad connection can leave an empty file in
          // the cache, served from then on. Drop it, so the next showing
          // downloads it again instead of staying blank.
          CachedNetworkImage.evictFromCache(url).ignore();
          return placeholder;
        },
      );
    }
    return Image.file(File(s), fit: fit, gaplessPlayback: true, errorBuilder: (_, _, _) => placeholder);
  }
}

class Avatar extends StatelessWidget {
  const Avatar({required this.name, super.key, this.photo, this.size = 48, this.ring});

  final String name;
  final String? photo;
  final double size;
  final Color? ring;

  @override
  Widget build(BuildContext context) {
    final initial = name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(ring == null ? 0 : 2.5),
      decoration: BoxDecoration(shape: BoxShape.circle, color: ring),
      child: ClipOval(
        child: photo != null && photo!.isNotEmpty
            ? AppImage(photo)
            : DecoratedBox(
                decoration: BoxDecoration(gradient: LinearGradient(colors: context.cc.gradient)),
                child: Center(
                  child: Text(
                    initial,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: size * 0.42),
                  ),
                ),
              ),
      ),
    );
  }
}

/// Two overlapping avatars with a heart.
class AvatarPair extends StatelessWidget {
  const AvatarPair({
    required this.me,
    required this.partner,
    super.key,
    this.mePhoto,
    this.partnerPhoto,
    this.size = 56,
    this.ring,
  });

  final String me;
  final String partner;
  final String? mePhoto;
  final String? partnerPhoto;
  final double size;

  /// Ring around each photo (defaults to the page background).
  final Color? ring;

  @override
  Widget build(BuildContext context) {
    final bg = ring ?? Theme.of(context).scaffoldBackgroundColor;
    return SizedBox(
      width: size * 1.75,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Avatar(name: me, photo: mePhoto, size: size, ring: bg),
          PositionedDirectional(
            start: size * 0.75,
            child: Avatar(name: partner, photo: partnerPhoto, size: size, ring: bg),
          ),
          PositionedDirectional(
            start: size * 0.62,
            bottom: -4,
            child: Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
              child: AppIcon(AppIcons.favoriteFilled, size: size * 0.32, color: context.cc.accent),
            ),
          ),
        ],
      ),
    );
  }
}

/// Blurred content with a lock + call to action (Plus walls, unrevealed
/// answers).
class LockedCard extends StatelessWidget {
  const LockedCard({
    required this.child,
    required this.label,
    super.key,
    this.onTap,
    this.icon = AppIcons.lockFilled,
    this.locked = true,
    this.sigma = 8,
  });

  final Widget child;
  final String label;
  final VoidCallback? onTap;
  final IconData icon;
  final bool locked;
  final double sigma;

  @override
  Widget build(BuildContext context) {
    if (!locked) return child;
    return Semantics(
      button: onTap != null,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          alignment: Alignment.center,
          children: [
            ExcludeSemantics(
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
                child: child,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: context.cs.surface.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppIcon(icon, size: 16),
                  const SizedBox(width: 6),
                  Text(label, style: context.tt.labelMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CounterChip extends StatelessWidget {
  const CounterChip({required this.label, super.key, this.icon, this.color});

  final String label;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? context.cc.accent;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: c.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[AppIcon(icon, size: 16, color: c, twoTone: true), const SizedBox(width: 4)],
          Text(label, style: context.tt.labelSmall?.copyWith(color: c)),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader(this.title, {super.key, this.action, this.onAction});

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: Space.l, bottom: Space.s),
      child: Row(
        children: [
          Expanded(child: Text(title, style: context.tt.titleMedium)),
          if (action != null) TextButton(onPressed: onAction, child: Text(action!)),
        ],
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({required this.emoji, required this.title, super.key, this.body, this.action, this.onAction});

  final String emoji;
  final String title;
  final String? body;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Space.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Emoji on a lavender tile, as on the redesigned empty cards.
            Container(
              width: 88,
              height: 88,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: SoftTone.violet.fill(context), borderRadius: BorderRadius.circular(28)),
              child: Text(emoji, style: const TextStyle(fontSize: 42)),
            ),
            const SizedBox(height: 18),
            Text(title, style: context.tt.headlineSmall?.copyWith(fontSize: 21), textAlign: TextAlign.center),
            if (body != null) ...[
              const SizedBox(height: 6),
              Text(
                body!,
                style: context.tt.bodyMedium?.copyWith(color: context.cc.muted, height: 1.45),
                textAlign: TextAlign.center,
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: Space.l),
              CloserButton(label: action!, onPressed: onAction, expand: false),
            ],
          ],
        ),
      ),
    );
  }
}

/// Round icon button with a semantics label (TalkBack).
class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    super.key,
    this.color,
    this.background,
    this.size = 48,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final Color? color;
  final Color? background;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: background ?? context.cs.surfaceContainer,
        shape: const CircleBorder(),
        elevation: onPressed == null ? 0 : 1,
        shadowColor: context.cs.primary.withValues(alpha: 0.4),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: Gloss(
            circle: true,
            enabled: onPressed != null,
            strength: 0.5,
            child: SizedBox(
              width: size,
              height: size,
              child: AppIcon(icon, color: color, size: size * 0.48),
            ),
          ),
        ),
      ),
    );
  }
}

/// Says something was done, in a small dark pill with a tick (pale in dark
/// mode): the opposite of the page's own cards, so it's never taken for one.
/// For what's still to do or can't be done, see [showHint].
void showToast(BuildContext context, String message, {IconData? icon, SoftTone? tone}) {
  showToastCard(
    ScaffoldMessenger.of(context),
    // Error messages come in English from places with no screen.
    message: context.l10n.content(message),
    icon: icon ?? AppIcons.check,
    tone: tone ?? (icon == null ? SoftTone.mint : SoftTone.violet),
  );
}

/// [showToast] with an "i" instead of a tick: a tip, or why nothing happened.
void showHint(BuildContext context, String message) =>
    showToast(context, message, icon: AppIcons.info, tone: SoftTone.yellow);

/// The same pill through a messenger (for code without a BuildContext, such as
/// push notices), optionally with a [title] and one action button.
void showToastCard(
  ScaffoldMessengerState messenger, {
  required String message,
  String? title,
  IconData icon = AppIcons.check,
  SoftTone tone = SoftTone.violet,
  String? actionLabel,
  VoidCallback? onAction,
  Duration duration = const Duration(seconds: 3),
}) {
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        // A notice must never stick on screen, even with a button.
        persist: false,
        duration: duration,
        backgroundColor: Colors.transparent,
        elevation: 0,
        padding: EdgeInsets.zero,
        behavior: SnackBarBehavior.floating,
        // Its shadow and its pop go past its box.
        clipBehavior: Clip.none,
        margin: const EdgeInsets.fromLTRB(Space.m, 0, Space.m, Space.m),
        content: ToastCard(
          message: message,
          title: title,
          icon: icon,
          tone: tone,
          actionLabel: actionLabel,
          onAction: onAction == null
              ? null
              : () {
                  messenger.hideCurrentSnackBar();
                  onAction();
                },
        ),
      ),
    );
}

/// The pill [showToast] shows: only as wide as its words, in the middle.
class ToastCard extends StatelessWidget {
  const ToastCard({
    required this.message,
    required this.icon,
    required this.tone,
    super.key,
    this.title,
    this.actionLabel,
    this.onAction,
  });

  final String message;
  final String? title;
  final IconData icon;
  final SoftTone tone;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final ground = dark ? Colors.white : Brand.ink;
    final words = dark ? Brand.ink : Colors.white;
    final title = this.title;
    final action = actionLabel;
    final pill = Container(
      constraints: const BoxConstraints(minHeight: 48, maxWidth: 480),
      padding: const EdgeInsets.fromLTRB(9, 8, 9, 8),
      decoration: BoxDecoration(
        color: ground,
        borderRadius: BorderRadius.circular(25),
        // Its edge on a black camera.
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
        boxShadow: const [BoxShadow(color: Color(0x401E1B3A), blurRadius: 22, offset: Offset(0, 8))],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(color: tone.background, shape: BoxShape.circle),
            child: AppIcon(icon, size: 17, color: tone.icon),
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null && title.isNotEmpty)
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.tt.titleSmall?.copyWith(color: words, fontWeight: FontWeight.w700),
                  ),
                Text(
                  message,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style:
                      (title == null
                              ? context.tt.bodyMedium?.copyWith(fontWeight: FontWeight.w700)
                              : context.tt.bodySmall)
                          ?.copyWith(color: title == null ? words : words.withValues(alpha: 0.78), height: 1.3),
                ),
              ],
            ),
          ),
          if (action != null && onAction != null) ...[
            const SizedBox(width: 12),
            FilledButton(
              onPressed: onAction,
              style: FilledButton.styleFrom(
                backgroundColor: words.withValues(alpha: dark ? 0.09 : 0.16),
                foregroundColor: words,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                minimumSize: const Size(0, 34),
                shape: const StadiumBorder(),
                textStyle: context.tt.labelLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              child: Text(action),
            ),
          ] else
            const SizedBox(width: 9),
        ],
      ),
    );
    // A small pop as it comes up; the eye catches it, nothing keeps moving.
    return Center(
      heightFactor: 1,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: MediaQuery.disableAnimationsOf(context) ? 1 : 0.86, end: 1),
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutBack,
        builder: (_, v, child) => Transform.scale(scale: v, child: child),
        child: pill,
      ),
    );
  }
}

void hapticSoft() => HapticFeedback.lightImpact();
void hapticMedium() => HapticFeedback.mediumImpact();

/// Relative time like "just now", "2m ago", "3h ago", "Yesterday".
String timeAgo(DateTime t, {DateTime? now, AppLocalizations? l10n}) {
  final l = l10n ?? englishL10n;
  final n = now ?? DateTime.now();
  final d = n.difference(t);
  if (d.inSeconds < 45) return l.agoNow;
  if (d.inMinutes < 60) return l.agoMinutes(d.inMinutes);
  if (d.inHours < 24) return l.agoHours(d.inHours);
  if (d.inDays == 1) return l.agoYesterday;
  if (d.inDays < 7) return l.agoDays(d.inDays);
  return l.date(t.year == n.year ? 'd MMM' : 'd MMM yyyy').format(t);
}
