import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/plant_art.dart';
import 'package:closer_app/features/me/always_with_me_screen.dart';
import 'package:closer_app/features/me/widget_previews.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// The sizes a widget changes its look at when its edges are dragged.
enum WidgetSize {
  small('Small', '2 × 2'),
  medium('Medium', '4 × 2'),
  large('Large', '4 × 4');

  WidgetSize(this.label, this.cells);

  final String label;

  /// Home screen cells, across × down.
  final String cells;

  Size get box => switch (this) {
    small => WidgetPreviewBox.small,
    medium => WidgetPreviewBox.medium,
    large => WidgetPreviewBox.large,
  };
}

/// Any of the widgets at any of its sizes, as the Kotlin widgets draw them.
class SizedWidgetPreview extends StatelessWidget {
  const SizedWidgetPreview({required this.tile, required this.size, required this.themeId, super.key});

  final WidgetTile tile;
  final WidgetSize size;
  final String themeId;

  @override
  Widget build(BuildContext context) => switch ((tile, size)) {
    (WidgetTile.photo, WidgetSize.small) => PhotoWidgetPreview(themeId: themeId),
    (WidgetTile.photo, _) => _PhotoWide(themeId: themeId, large: size == WidgetSize.large),
    (WidgetTile.countdown, WidgetSize.small) => CountdownWidgetPreview(themeId: themeId),
    (WidgetTile.countdown, _) => _CountdownWide(themeId: themeId),
    (WidgetTile.plant, WidgetSize.small) => PlantWidgetPreview(themeId: themeId),
    (WidgetTile.plant, _) => _PlantWide(themeId: themeId),
    (WidgetTile.always, _) => AlwaysWidgetPreview(themeId: themeId, size: size),
  };
}

TextStyle _bold(Color color, double size, {double height = 1.2}) =>
    TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: size, height: height);

/// Medium: the photo beside its words. Large: who sent it over a big photo.
class _PhotoWide extends ConsumerWidget {
  const _PhotoWide({required this.themeId, required this.large});

  final String themeId;
  final bool large;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = paletteFor(themeId, WidgetTile.photo);
    final me = ref.watch(authUidProvider).value;
    final pair = ref.watch(pairProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final latest = me == null ? null : pair?.latestItemByUser[pair.partnerOf(me)];
    final image = ref.watch(imageUrlProvider(latest?.thumbPath)).value;
    final friends = ref.watch(pairModeProvider) == PairMode.friends;
    final hello = friends ? '👋' : '💌';
    final size = large ? WidgetPreviewBox.large : WidgetPreviewBox.medium;

    if (latest == null) {
      return WidgetPreviewBox(
        size: size,
        child: WidgetFrame(
          palette: p,
          padding: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WidgetBadge(friends ? '📸' : '💌', palette: p, size: 44),
              const Spacer(),
              Text(
                context.l10n.wdWaiting(name),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: _bold(p.text, 18),
              ),
            ],
          ),
        ),
      );
    }

    final mood = Mood.current(ref.watch(partnerProvider).value?.mood, DateTime.now());
    final line = [
      if (mood != null) '${mood.emoji} ${context.l10n.mood(mood.label)}',
      timeAgo(latest.sentAt, l10n: context.l10n),
    ].join(' · ');
    Widget photo({String caption = ''}) =>
        WidgetPhoto(palette: p, url: image, placeholder: friends ? '📸' : '💌', caption: caption, radius: 18);
    return WidgetPreviewBox(
      size: size,
      child: WidgetFrame(
        palette: p,
        padding: 9,
        child: large
            ? Column(
                children: [
                  Row(
                    children: [
                      WidgetBadge(hello, palette: p, size: 46),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: _bold(p.text, 18)),
                            Text(line, maxLines: 1, overflow: TextOverflow.ellipsis, style: _bold(p.muted, 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 9),
                  Expanded(
                    child: SizedBox(
                      width: double.infinity,
                      child: photo(caption: latest.caption),
                    ),
                  ),
                ],
              )
            : Row(
                children: [
                  AspectRatio(aspectRatio: 1, child: photo()),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(0, 4, 4, 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          WidgetChip('${friends ? '👋' : '💕'} ${context.l10n.commonFrom(name)}', palette: p),
                          const SizedBox(height: 8),
                          Expanded(
                            child: Text(
                              latest.caption.isEmpty ? context.l10n.wdThinking : latest.caption,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: _bold(p.text, 17),
                            ),
                          ),
                          Text(line, maxLines: 1, overflow: TextOverflow.ellipsis, style: _bold(p.muted, 12)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _CountdownWide extends ConsumerWidget {
  const _CountdownWide({required this.themeId});

  final String themeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = paletteFor(themeId, WidgetTile.countdown);
    final list = ref.watch(countdownsProvider).value ?? const <Countdown>[];
    final c = list.isEmpty ? null : list.first;
    final days = c?.daysLeft(DateTime.now());
    final friends = ref.watch(pairModeProvider) == PairMode.friends;
    final emoji = c == null ? '📅' : (c.emoji.isEmpty ? (friends ? '🎉' : '💕') : c.emoji);
    return WidgetPreviewBox(
      size: WidgetPreviewBox.medium,
      child: WidgetFrame(
        palette: p,
        padding: 16,
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WidgetChip(friends ? context.l10n.wdNextUp : context.l10n.wdNextDate, palette: p),
                  const SizedBox(height: 4),
                  if (c == null)
                    Text(context.l10n.wdAddDate, style: _bold(p.text, 22))
                  else ...[
                    if (days == 0)
                      Text(context.l10n.wdToday, style: _bold(p.text, 34))
                    else
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(context.l10n.digits(days ?? 0), style: _bold(p.text, 48, height: 1.1)),
                          const SizedBox(width: 6),
                          Text(context.l10n.wdDaysWord(days ?? 0), style: _bold(p.text, 16)),
                        ],
                      ),
                    Text(c.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: _bold(p.muted, 14)),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            WidgetBadge(emoji, palette: p, size: 72),
          ],
        ),
      ),
    );
  }
}

class _PlantWide extends ConsumerWidget {
  const _PlantWide({required this.themeId});

  final String themeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = paletteFor(themeId, WidgetTile.plant);
    final pair = ref.watch(pairProvider).value;
    final friends = ref.watch(pairModeProvider) == PairMode.friends;
    final streak = pair?.streak.count ?? 0;
    final health = pair?.plant.health ?? PlantHealth.healthy;
    return WidgetPreviewBox(
      size: WidgetPreviewBox.medium,
      child: WidgetFrame(
        palette: p,
        padding: 14,
        child: Row(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: DecoratedBox(
                decoration: const BoxDecoration(color: Color(0x40FFFFFF), shape: BoxShape.circle),
                child: FittedBox(
                  child: PlantArt(stage: pair?.plant.stage ?? 0, health: health),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WidgetChip(friends ? context.l10n.wdOurStreak : context.l10n.wdOurLove, palette: p),
                  const SizedBox(height: 6),
                  Text(
                    streak > 0 ? context.l10n.plantStreak(context.l10n.digits(streak)) : context.l10n.wdStartStreak,
                    maxLines: 2,
                    style: _bold(p.text, 17),
                  ),
                  if (health == PlantHealth.wilted) Text(context.l10n.wdNeeds, maxLines: 1, style: _bold(p.muted, 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
