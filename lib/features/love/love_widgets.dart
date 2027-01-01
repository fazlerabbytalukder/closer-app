import 'dart:io';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

/// "Opens in 3 days", "Opens tomorrow at 8:00 AM", "Opens in 25 min".
/// With [readerZone] (the partner lives elsewhere: see [otherZone]) the day
/// and time are theirs, marked "their time".
/// With [forName]: "Opens for Sam in 3 days".
String opensIn(DateTime at, DateTime now, {String? readerZone, String? forName, AppLocalizations? l10n}) {
  final words = l10n ?? englishL10n;
  final when = opensWhen(at, now, words, readerZone: readerZone);
  if (when == null) return words.opensReady;
  return forName == null ? words.opensWhen(when) : words.opensForWhen(forName, when);
}

/// "in 3 days" of [opensIn]; null once it can be opened.
String? opensWhen(DateTime at, DateTime now, AppLocalizations l10n, {String? readerZone}) {
  final d = at.difference(now);
  if (d.isNegative || d.inSeconds <= 0) return null;
  if (d.inMinutes < 60) return l10n.opensMin(l10n.digits(d.inMinutes + 1));
  final zone = readerZone;
  final there = zone == null ? at : wallClockIn(zone, at);
  final nowThere = zone == null ? now : wallClockIn(zone, now);
  final days = daysBetween(nowThere, there);
  final clock = clockTime(there, l10n);
  final time = zone == null ? clock : l10n.timeTheirs(clock);
  if (days == 0) return l10n.opensToday(time);
  if (days == 1) return l10n.opensTomorrow(time);
  if (days < 7) return l10n.opensDayAt(l10n.date('EEEE').format(there), time);
  if (days < 60) return l10n.opensDays(days);
  return l10n.onDate(l10n.date('d MMM yyyy').format(at));
}

/// [zone] when its clock differs from this phone's right now; null when
/// it's the same (or unknown: 'UTC' is a profile whose phone hasn't said).
String? otherZone(String? zone, [DateTime? at]) {
  if (zone == null || zone.isEmpty || zone == 'UTC') return null;
  final now = at ?? DateTime.now();
  final there = wallClockIn(zone, now);
  final here = DateTime(now.year, now.month, now.day, now.hour, now.minute, now.second);
  return there.difference(here).abs() < const Duration(minutes: 1) ? null : zone;
}

/// A wobbling gift box that invites a tap.
class GiftBox extends StatelessWidget {
  const GiftBox({super.key, this.size = 64, this.wobble = true});

  final double size;
  final bool wobble;

  @override
  Widget build(BuildContext context) {
    final box = Text('🎁', style: TextStyle(fontSize: size));
    if (!wobble) return box;
    return box
        .animate(onPlay: loopUnlessStill(context))
        .rotate(begin: 0, end: 0.03, duration: 120.ms)
        .then()
        .rotate(begin: 0.03, end: -0.03, duration: 120.ms)
        .then()
        .rotate(begin: -0.03, end: 0, duration: 120.ms)
        .then(delay: 1400.ms);
  }
}

/// Outlined pill with light text for the night sky (Figma "goodnight").
class NightPill extends StatelessWidget {
  const NightPill({required this.icon, required this.label, required this.onTap, super.key});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.04),
      shape: StadiumBorder(side: BorderSide(color: Colors.white.withValues(alpha: 0.22), width: 1.2)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 46,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppIcon(icon, size: 17, color: Colors.white),
                const SizedBox(width: 7),
                Flexible(
                  // A little smaller where "Add a photo" is a long one.
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      maxLines: 1,
                      style: context.tt.labelLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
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

/// Picks a photo from the gallery and shows it, with a remove button.
class PhotoField extends StatelessWidget {
  const PhotoField({required this.path, required this.onChanged, super.key, this.label, this.onDark = false});

  /// Local file path of the picked photo (before upload).
  final String? path;
  final ValueChanged<String?> onChanged;

  /// "Add a photo" when null.
  final String? label;

  /// Outlined light pill for night screens (Figma "goodnight screen").
  final bool onDark;

  Future<void> _pick() async {
    final x = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 2000,
      maxHeight: 2000,
      imageQuality: 92,
    );
    if (x != null) onChanged(x.path);
  }

  @override
  Widget build(BuildContext context) {
    final p = path;
    final label = this.label ?? context.l10n.photoAdd;
    final dark = Theme.of(context).brightness == Brightness.dark;
    if (p == null && onDark) return NightPill(icon: AppIcons.image, label: label, onTap: _pick);
    if (p == null) {
      // Lavender pill with violet text (Duosy secondary button).
      return PillButton(
        label: label,
        icon: AppIcons.addPhotoAlternate,
        height: 52,
        glow: false,
        color: SoftTone.violet.fill(context),
        foreground: dark ? Colors.white : Brand.royal,
        onPressed: _pick,
      );
    }
    // The photo in a white card, with round white remove / change buttons.
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(26),
        boxShadow: dark ? null : softCardShadow,
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: AspectRatio(
              aspectRatio: 4 / 3,
              child: Image.file(File(p), fit: BoxFit.cover),
            ),
          ),
          PositionedDirectional(
            top: 10,
            end: 10,
            child: CircleIconButton(
              icon: AppIcons.close,
              tooltip: context.l10n.sendRemovePhoto,
              onTap: () => onChanged(null),
            ),
          ),
          PositionedDirectional(
            bottom: 10,
            end: 10,
            child: CircleIconButton(icon: AppIcons.edit, tooltip: context.l10n.photoChange, onTap: _pick),
          ),
        ],
      ),
    );
  }
}

/// Image stored by the backend (storage ref or local path).
class StoredImage extends ConsumerWidget {
  const StoredImage(this.path, {super.key, this.fit = BoxFit.cover, this.loading});

  /// Storage ref or local file path.
  final String? path;
  final BoxFit fit;

  /// Shown while it loads (see [AppImage.loading]).
  final Widget? loading;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final url = ref.watch(imageUrlProvider(path)).value;
    return AppImage(url, fit: fit, loading: loading);
  }
}

/// Loads and shows a capsule's content (text, photo, gift).
class CapsuleBody extends ConsumerWidget {
  const CapsuleBody({required this.capsule, super.key, this.textStyle, this.center = false});

  final Capsule capsule;
  final TextStyle? textStyle;
  final bool center;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final content = ref.watch(capsuleContentProvider(capsule));
    return content.when(
      loading: () => const Padding(
        padding: EdgeInsets.all(Space.m),
        child: Shimmer(child: SkeletonBox(height: 120, radius: 20)),
      ),
      error: (e, _) => Padding(
        padding: const EdgeInsets.all(Space.m),
        child: Text(e is CloserException ? context.l10n.content(e.message) : context.l10n.capsuleFailed),
      ),
      data: (c) {
        final gift = VirtualGift.byId(c.giftId);
        return Column(
          crossAxisAlignment: center ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          children: [
            if (gift != null) ...[
              Text(gift.emoji, style: const TextStyle(fontSize: 72)),
              Text(gift.name, style: context.tt.titleLarge),
              const SizedBox(height: Space.s),
            ],
            if (c.photoPath != null) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(Radii.small + 4),
                child: AspectRatio(aspectRatio: 4 / 3, child: StoredImage(c.photoPath)),
              ),
              const SizedBox(height: Space.s),
            ],
            if (c.text.isNotEmpty)
              Text(
                c.text,
                textDirection: writtenDirection(c.text),
                textAlign: center ? TextAlign.center : TextAlign.start,
                style: textStyle ?? context.tt.bodyLarge?.copyWith(height: 1.5),
              ),
          ],
        );
      },
    );
  }
}
