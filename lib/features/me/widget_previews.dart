import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/always_with_me.dart';
import 'package:closer_app/core/services/widget_contract.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/plant_art.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Which widget a palette is for: a theme gives each its own tile colour.
enum WidgetTile { photo, countdown, plant, always }

/// Colours of one widget: a flat [bg] with bold text and solid chips.
class WidgetPalette {
  const WidgetPalette(this.bg, this.text, this.muted, this.chip, this.onChip, this.disc);

  final Color bg;
  final Color text;
  final Color muted;

  /// Pills and the ring of a badge.
  final Color chip;
  final Color onChip;

  /// The bright disc inside a badge.
  final Color disc;
}

/// A widget theme: its name and a palette per [WidgetTile], in that order.
class WidgetThemeColors {
  const WidgetThemeColors(this.name, this.tiles);

  final String name;
  final List<WidgetPalette> tiles;

  WidgetPalette operator [](WidgetTile tile) => tiles[tile.index];
}

/// Must match WidgetTheme.kt. (Material You is only a sample here: the real
/// widgets take the phone's own colours.)
const widgetPalettes = <String, WidgetThemeColors>{
  WidgetThemes.classic: WidgetThemeColors('Duosy', [
    WidgetPalette(
      Color(0xFFE9B9FB),
      Color(0xFF1D1B22),
      Color(0xFF5A4166),
      Color(0xFF1D1B22),
      Color(0xFFFFFFFF),
      Color(0xFFD6F078),
    ),
    WidgetPalette(
      Color(0xFFFF5A36),
      Color(0xFF1D1B22),
      Color(0xFF3D1A14),
      Color(0xFF1D1B22),
      Color(0xFFFFFFFF),
      Color(0xFFE9B9FB),
    ),
    WidgetPalette(
      Color(0xFFD6F078),
      Color(0xFF1D1B22),
      Color(0xFF4A5426),
      Color(0xFF1D1B22),
      Color(0xFFFFFFFF),
      Color(0xFFFF5A36),
    ),
    WidgetPalette(
      Color(0xFF232129),
      Color(0xFFFFFFFF),
      Color(0xFFA5A1B0),
      Color(0xFF3A3742),
      Color(0xFFFFFFFF),
      Color(0xFFE9B9FB),
    ),
  ]),
  WidgetThemes.blush: WidgetThemeColors('Blush', [
    WidgetPalette(
      Color(0xFFFFC4D6),
      Color(0xFF3B0E1F),
      Color(0xFF7A3450),
      Color(0xFF3B0E1F),
      Color(0xFFFFE9F0),
      Color(0xFFFFEFD9),
    ),
    WidgetPalette(
      Color(0xFFFF7BA3),
      Color(0xFF3B0E1F),
      Color(0xFF4F1229),
      Color(0xFF3B0E1F),
      Color(0xFFFFE9F0),
      Color(0xFFFFC4D6),
    ),
    WidgetPalette(
      Color(0xFFFFEFD9),
      Color(0xFF3B0E1F),
      Color(0xFF7A4A52),
      Color(0xFF3B0E1F),
      Color(0xFFFFE9F0),
      Color(0xFFFF7BA3),
    ),
    WidgetPalette(
      Color(0xFF4A1026),
      Color(0xFFFFE9F0),
      Color(0xFFD79BB0),
      Color(0xFF6B2440),
      Color(0xFFFFE9F0),
      Color(0xFFFF7BA3),
    ),
  ]),
  WidgetThemes.midnight: WidgetThemeColors('Midnight', [
    WidgetPalette(
      Color(0xFF2A2A31),
      Color(0xFFFFFFFF),
      Color(0xFFA9A9B4),
      Color(0xFF43434D),
      Color(0xFFFFFFFF),
      Color(0xFFE9B9FB),
    ),
    WidgetPalette(
      Color(0xFF1B1B20),
      Color(0xFFDDF56B),
      Color(0xFFA9A9B4),
      Color(0xFF35353D),
      Color(0xFFFFFFFF),
      Color(0xFFDDF56B),
    ),
    WidgetPalette(
      Color(0xFF2F3A34),
      Color(0xFFFFFFFF),
      Color(0xFFAEBDB4),
      Color(0xFF1B1B20),
      Color(0xFFFFFFFF),
      Color(0xFFDDF56B),
    ),
    WidgetPalette(
      Color(0xFF1B1B20),
      Color(0xFFE9B9FB),
      Color(0xFFA9A9B4),
      Color(0xFF35353D),
      Color(0xFFFFFFFF),
      Color(0xFFE9B9FB),
    ),
  ]),
  WidgetThemes.mint: WidgetThemeColors('Mint', [
    WidgetPalette(
      Color(0xFFBDE8CF),
      Color(0xFF0E2F27),
      Color(0xFF35614F),
      Color(0xFF0E2F27),
      Color(0xFFEFFBEF),
      Color(0xFFD8F27C),
    ),
    WidgetPalette(
      Color(0xFF12463A),
      Color(0xFFD8F27C),
      Color(0xFFA3CDB6),
      Color(0xFF0A2C24),
      Color(0xFFEFFBEF),
      Color(0xFFBDE8CF),
    ),
    WidgetPalette(
      Color(0xFFD8F27C),
      Color(0xFF0E2F27),
      Color(0xFF465A22),
      Color(0xFF0E2F27),
      Color(0xFFEFFBEF),
      Color(0xFFBDE8CF),
    ),
    WidgetPalette(
      Color(0xFFF6F2E3),
      Color(0xFF0E2F27),
      Color(0xFF5F6E62),
      Color(0xFF0E2F27),
      Color(0xFFEFFBEF),
      Color(0xFFBDE8CF),
    ),
  ]),
  WidgetThemes.sunset: WidgetThemeColors('Sunset', [
    WidgetPalette(
      Color(0xFFFFD0A6),
      Color(0xFF2E1028),
      Color(0xFF704234),
      Color(0xFF2E1028),
      Color(0xFFFFF0E0),
      Color(0xFFFFD45E),
    ),
    WidgetPalette(
      Color(0xFFFF6B3D),
      Color(0xFF2E1028),
      Color(0xFF42122A),
      Color(0xFF2E1028),
      Color(0xFFFFF0E0),
      Color(0xFFFFD45E),
    ),
    WidgetPalette(
      Color(0xFFFFD45E),
      Color(0xFF2E1028),
      Color(0xFF68431F),
      Color(0xFF2E1028),
      Color(0xFFFFF0E0),
      Color(0xFFFF6B3D),
    ),
    WidgetPalette(
      Color(0xFF3A1533),
      Color(0xFFFFE7D1),
      Color(0xFFCFA0B5),
      Color(0xFF5B2A50),
      Color(0xFFFFF0E0),
      Color(0xFFFFD45E),
    ),
  ]),
  WidgetThemes.dynamic: WidgetThemeColors('Material You', [
    WidgetPalette(
      Color(0xFFE8DEF8),
      Color(0xFF1D192B),
      Color(0xFF1D192B),
      Color(0xFF322F35),
      Color(0xFFF5EFF7),
      Color(0xFFEADDFF),
    ),
    WidgetPalette(
      Color(0xFF6750A4),
      Color(0xFFFFFFFF),
      Color(0xFFFFFFFF),
      Color(0xFF322F35),
      Color(0xFFF5EFF7),
      Color(0xFFEADDFF),
    ),
    WidgetPalette(
      Color(0xFFFFD8E4),
      Color(0xFF31111D),
      Color(0xFF31111D),
      Color(0xFF322F35),
      Color(0xFFF5EFF7),
      Color(0xFFEADDFF),
    ),
    WidgetPalette(
      Color(0xFFF3EDF7),
      Color(0xFF1D1B20),
      Color(0xFF49454F),
      Color(0xFF322F35),
      Color(0xFFF5EFF7),
      Color(0xFFEADDFF),
    ),
  ]),
};

WidgetThemeColors themeColorsFor(String id) => widgetPalettes[id] ?? widgetPalettes[WidgetThemes.classic]!;

WidgetPalette paletteFor(String id, WidgetTile tile) => themeColorsFor(id)[tile];

// ------------------------------------------------------------- building blocks

/// The widget's flat rounded body.
class WidgetFrame extends StatelessWidget {
  const WidgetFrame({required this.palette, required this.child, super.key, this.padding = 11, this.radius = 26});

  final WidgetPalette palette;
  final Widget child;
  final double padding;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
    clipBehavior: Clip.antiAlias,
    padding: EdgeInsets.all(padding),
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius), color: palette.bg),
    child: child,
  );
}

/// Solid pill ("💕 Next date"). [trailing] ("17h ago") is never cut.
class WidgetChip extends StatelessWidget {
  const WidgetChip(this.text, {required this.palette, super.key, this.trailing, this.fontSize = 10});

  final String text;
  final String? trailing;
  final WidgetPalette palette;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(color: palette.onChip, fontWeight: FontWeight.w700, fontSize: fontSize);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(color: palette.chip, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(text, maxLines: 1, overflow: TextOverflow.ellipsis, style: style),
          ),
          if (trailing != null) Text(' · $trailing', maxLines: 1, style: style),
        ],
      ),
    );
  }
}

/// An emoji on a bright disc in a dark ring.
class WidgetBadge extends StatelessWidget {
  const WidgetBadge(this.emoji, {required this.palette, super.key, this.size = 30});

  final String emoji;
  final WidgetPalette palette;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    padding: EdgeInsets.all(size * 0.12),
    decoration: BoxDecoration(color: palette.chip, shape: BoxShape.circle),
    child: Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(color: palette.disc, shape: BoxShape.circle),
      child: Text(emoji, style: TextStyle(fontSize: size * 0.4, height: 1.2)),
    ),
  );
}

final _sinceValue = RegExp(r'\d+ (h ago|days?)');

/// "Saw each other 3 h ago" with the time in [strong] and the rest in [soft];
/// all [strong] when there's no time in it.
class WidgetSinceText extends StatelessWidget {
  const WidgetSinceText(
    this.text, {
    required this.strong,
    required this.soft,
    required this.fontSize,
    super.key,
    this.maxLines = 3,
  });

  final String text;
  final Color strong;
  final Color soft;
  final double fontSize;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final m = _sinceValue.firstMatch(text);
    return Text.rich(
      TextSpan(
        children: [
          if (m == null)
            TextSpan(text: text)
          else ...[
            TextSpan(text: text.substring(0, m.start)),
            TextSpan(
              // Never broken over two lines.
              text: m[0]!.replaceAll(' ', '\u00A0'),
              style: TextStyle(color: strong),
            ),
            TextSpan(text: text.substring(m.end)),
          ],
        ],
      ),
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(color: m == null ? strong : soft, fontWeight: FontWeight.w700, fontSize: fontSize, height: 1.2),
    );
  }
}

/// A photo with a pill or words at the bottom; a dark fade behind [caption].
class WidgetPhoto extends StatelessWidget {
  const WidgetPhoto({
    required this.palette,
    super.key,
    this.url,
    this.photo,
    this.caption = '',
    this.chip,
    this.placeholder = '💞',
    this.badge,
    this.radius = 0,
  });

  final WidgetPalette palette;
  final String? url;

  /// Drawn instead of [url] (a sample picture).
  final Widget? photo;
  final String caption;
  final Widget? chip;
  final String placeholder;
  final Widget? badge;

  /// 0 for a photo that fills the widget.
  final double radius;

  @override
  Widget build(BuildContext context) {
    final empty = photo == null && url == null;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (photo != null)
            photo!
          else if (url == null)
            Align(
              alignment: chip == null ? Alignment.center : const Alignment(0, -0.35),
              child: WidgetBadge(placeholder, palette: palette, size: 56),
            )
          else
            AppImage(url),
          if (caption.isNotEmpty || chip != null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(9, 22, 9, 9),
                decoration: caption.isEmpty || empty
                    ? null
                    : const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x00000000), Color(0x8C000000), Color(0xCC000000)],
                        ),
                      ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (caption.isNotEmpty)
                      Text(
                        caption,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: empty ? palette.text : Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 11,
                          letterSpacing: 0,
                        ),
                      ),
                    if (caption.isNotEmpty && chip != null) const SizedBox(height: 4),
                    ?chip,
                  ],
                ),
              ),
            ),
          if (badge != null) Positioned(top: 8, right: 8, child: badge!),
        ],
      ),
    );
  }
}

/// Lays a widget out at its real size ([small] 2×2, or [medium]) and scales
/// it to fit, so it looks the same at any preview size (and with any phone
/// text size).
class WidgetPreviewBox extends StatelessWidget {
  const WidgetPreviewBox({required this.child, super.key, this.size = small});

  static const small = Size.square(130);

  /// Figma: 316 x 150 inside the preview frame.
  static const medium = Size(316, 150);

  final Size size;
  final Widget child;

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: size.aspectRatio,
    child: FittedBox(
      child: MediaQuery.withNoTextScaling(
        child: SizedBox.fromSize(size: size, child: child),
      ),
    ),
  );
}

// ------------------------------------------------------------------- previews

/// Partner photo widget (small), as PartnerPhotoWidget.kt draws it.
class PhotoWidgetPreview extends ConsumerWidget {
  const PhotoWidgetPreview({required this.themeId, super.key});

  final String themeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = paletteFor(themeId, WidgetTile.photo);
    final me = ref.watch(authUidProvider).value;
    final pair = ref.watch(pairProvider).value;
    final name = ref.watch(partnerNameProvider);
    final latest = me == null ? null : pair?.latestItemByUser[pair.partnerOf(me)];
    final image = ref.watch(imageUrlProvider(latest?.thumbPath)).value;
    final friends = ref.watch(pairModeProvider) == PairMode.friends;
    return WidgetPreviewBox(
      child: WidgetFrame(
        palette: p,
        padding: latest == null ? 11 : 0,
        child: latest == null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WidgetBadge(friends ? '📸' : '💌', palette: p, size: 36),
                  const Spacer(),
                  Text(
                    'Waiting for $name’s first photo',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: p.text, fontWeight: FontWeight.w700, fontSize: 14, height: 1.2),
                  ),
                ],
              )
            : WidgetPhoto(
                palette: p,
                url: image,
                placeholder: friends ? '📸' : '💌',
                badge: image == null ? null : WidgetBadge(friends ? '✨' : '❤️', palette: p, size: 28),
                caption: latest.caption,
                chip: WidgetChip('${friends ? '👋' : '💌'} $name', trailing: timeAgo(latest.sentAt), palette: p),
              ),
      ),
    );
  }
}

/// Countdown widget (small), as CountdownWidget.kt draws it.
class CountdownWidgetPreview extends ConsumerWidget {
  const CountdownWidgetPreview({required this.themeId, super.key});

  final String themeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = paletteFor(themeId, WidgetTile.countdown);
    final list = ref.watch(countdownsProvider).value ?? const <Countdown>[];
    final c = list.isEmpty ? null : list.first;
    final days = c?.daysLeft(DateTime.now());
    final corner = ref.watch(pairModeProvider) == PairMode.friends ? '🎉' : '💕';
    return WidgetPreviewBox(
      child: WidgetFrame(
        palette: p,
        child: c == null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WidgetBadge('📅', palette: p),
                  const Spacer(),
                  Text(
                    'Add a date',
                    style: TextStyle(color: p.text, fontWeight: FontWeight.w700, fontSize: 17),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WidgetBadge(c.emoji.isEmpty ? corner : c.emoji, palette: p),
                  // As big as the room above the words allows.
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          days == 0 ? 'Today!' : '$days',
                          style: TextStyle(
                            color: p.text,
                            fontWeight: FontWeight.w700,
                            fontSize: 56,
                            height: 1,
                            letterSpacing: -2,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Text(
                    days == 0 ? c.title : '${days == 1 ? 'day' : 'days'} to ${c.title}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: p.muted, fontWeight: FontWeight.w700, fontSize: 11, height: 1.2),
                  ),
                ],
              ),
      ),
    );
  }
}

/// Plant widget (small), as PlantWidget.kt draws it.
class PlantWidgetPreview extends ConsumerWidget {
  const PlantWidgetPreview({required this.themeId, super.key});

  final String themeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = paletteFor(themeId, WidgetTile.plant);
    final pair = ref.watch(pairProvider).value;
    final streak = pair?.streak.count ?? 0;
    return WidgetPreviewBox(
      child: WidgetFrame(
        palette: p,
        padding: 9,
        child: Stack(
          children: [
            Positioned.fill(
              top: 16,
              child: DecoratedBox(
                decoration: const BoxDecoration(color: Color(0x40FFFFFF), shape: BoxShape.circle),
                child: FittedBox(
                  child: PlantArt(stage: pair?.plant.stage ?? 0, health: pair?.plant.health ?? PlantHealth.healthy),
                ),
              ),
            ),
            WidgetChip(streak > 0 ? '🔥 $streak' : '🌱 Day 1', palette: p, fontSize: 12),
          ],
        ),
      ),
    );
  }
}

/// "Always with me" widget (small) without a photo, as AlwaysWithMeWidget.kt
/// draws it.
class AlwaysSmallPreview extends ConsumerWidget {
  const AlwaysSmallPreview({required this.themeId, super.key});

  final String themeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = paletteFor(themeId, WidgetTile.always);
    final mode = ref.watch(pairModeProvider);
    return WidgetPreviewBox(
      child: WidgetFrame(
        palette: p,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WidgetBadge(mode.emoji, palette: p),
            const Spacer(),
            WidgetSinceText(
              AlwaysWithMe.sinceLabel(ref.watch(pairProvider).value?.lastMetAt, DateTime.now(), mode: mode),
              strong: p.text,
              soft: p.muted,
              fontSize: 18,
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------ home mock-up

/// A pretend phone home screen showing the widgets in a theme (plan F11).
class FakeHomeScreen extends StatelessWidget {
  const FakeHomeScreen({required this.themeId, super.key});

  final String themeId;

  @override
  Widget build(BuildContext context) {
    // Figma "widgets screen": lavender home screen, dark time + date on one
    // line, and a frosted white dock with violet app icons on white tiles.
    const ink = Color(0xFF1E1B3A);
    const violet = Color(0xFF6A3DF0);
    Widget app(IconData i) => Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        boxShadow: const [BoxShadow(color: Color(0x1A6A3DF0), blurRadius: 8, offset: Offset(0, 3))],
      ),
      child: AppIcon(i, color: violet, size: 19),
    );
    final now = DateTime.now();
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withValues(alpha: 0.85), width: 3),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFE2D6FF), Color(0xFFEBDCFD), Color(0xFFF6DCF3)],
        ),
        boxShadow: const [BoxShadow(color: Color(0x2E6A3DF0), blurRadius: 26, offset: Offset(0, 14), spreadRadius: -8)],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Status line: time and date.
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              children: [
                Text(
                  DateFormat(phoneUses24h ? 'H:mm' : 'h:mm').format(now),
                  style: const TextStyle(color: ink, fontWeight: FontWeight.w700, fontSize: 12),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Text(
                    DateFormat('EEEE, d MMMM').format(now),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: ink, fontWeight: FontWeight.w700, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(flex: 2, child: PhotoWidgetPreview(themeId: themeId)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  children: [
                    CountdownWidgetPreview(themeId: themeId),
                    const SizedBox(height: 12),
                    PlantWidgetPreview(themeId: themeId),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                app(AppIcons.phone),
                app(AppIcons.chatBubbleFilled),
                app(AppIcons.cameraAlt),
                app(AppIcons.musicNote),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
