import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';

/// Skeleton loading: grey placeholder shapes with a soft shimmer, shown
/// while a screen's data loads instead of a bare spinner.

/// Base colour of the placeholder shapes.
Color _bone(BuildContext context) => Theme.of(context).brightness == Brightness.dark
    ? Colors.white.withValues(alpha: 0.08)
    : const Color(0xFF6A3DF0).withValues(alpha: 0.07);

/// Shimmers its whole subtree (one sweep for all the bones inside).
class Shimmer extends StatelessWidget {
  const Shimmer({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return child
        .animate(onPlay: loopUnlessStill(context))
        .shimmer(
          duration: 1300.ms,
          color: dark ? Colors.white.withValues(alpha: 0.10) : Colors.white.withValues(alpha: 0.75),
        );
  }
}

/// One placeholder shape.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({this.width, this.height = 14, this.radius = 10, super.key});

  /// A round placeholder (avatars).
  const SkeletonBox.circle({required double size, super.key}) : width = size, height = size, radius = 999;

  final double? width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(color: _bone(context), borderRadius: BorderRadius.circular(radius)),
  );
}

/// A generic page: a big header block and a few cards with text lines.
class SkeletonPage extends StatelessWidget {
  const SkeletonPage({this.cards = 4, super.key});

  final int cards;

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(Space.l, Space.l, Space.l, Space.l),
        children: [
          const Row(
            children: [
              SkeletonBox.circle(size: 48),
              SizedBox(width: Space.m),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SkeletonBox(width: 160, height: 18),
                    SizedBox(height: 8),
                    SkeletonBox(width: 100, height: 12),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.l),
          const SkeletonBox(height: 170, radius: 28),
          for (var i = 0; i < cards; i++) ...[const SizedBox(height: Space.m), _SkeletonCard(lines: i.isEven ? 2 : 3)],
        ],
      ),
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard({required this.lines});

  final int lines;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Space.m),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _bone(context)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SkeletonBox(width: 44, height: 44, radius: 14),
          const SizedBox(width: Space.m),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SkeletonBox(width: 140, height: 15),
                for (var i = 0; i < lines; i++) ...[
                  const SizedBox(height: 8),
                  FractionallySizedBox(widthFactor: i == lines - 1 ? 0.6 : 1, child: const SkeletonBox(height: 11)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Chat bubbles placeholder, alternating sides like a conversation.
class ChatSkeleton extends StatelessWidget {
  const ChatSkeleton({super.key});

  static const _rows = <(bool, double, double)>[
    // (mine, width factor, height)
    (false, 0.55, 44),
    (false, 0.35, 44),
    (true, 0.6, 44),
    (false, 0.5, 160),
    (true, 0.4, 44),
    (true, 0.65, 62),
    (false, 0.45, 44),
    (true, 0.5, 44),
  ];

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      child: ListView(
        reverse: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
        children: [
          for (final (mine, w, h) in _rows)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Align(
                alignment: mine ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
                child: FractionallySizedBox(
                  widthFactor: w,
                  child: SkeletonBox(height: h, radius: 22),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// A list of cards (no page header): for list screens that keep their own
/// header or app bar while the data loads.
class SkeletonList extends StatelessWidget {
  const SkeletonList({
    this.cards = 5,
    this.padding = const EdgeInsets.fromLTRB(Space.l, Space.m, Space.l, Space.l),
    super.key,
  });

  final int cards;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        padding: padding,
        children: [
          for (var i = 0; i < cards; i++) ...[
            if (i > 0) const SizedBox(height: Space.m),
            _SkeletonCard(lines: i.isEven ? 2 : 3),
          ],
        ],
      ),
    );
  }
}

/// A photo grid placeholder (memories): a month label and square tiles.
class SkeletonGrid extends StatelessWidget {
  const SkeletonGrid({this.columns = 3, this.rows = 4, super.key});

  final int columns;
  final int rows;

  @override
  Widget build(BuildContext context) {
    return Shimmer(
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(Space.m, Space.l, Space.m, Space.l),
        children: [
          const Align(
            alignment: AlignmentDirectional.centerStart,
            child: SkeletonBox(width: 120, height: 26, radius: 999),
          ),
          const SizedBox(height: Space.m),
          GridView.count(
            crossAxisCount: columns,
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            children: [for (var i = 0; i < columns * rows; i++) const SkeletonBox(radius: 16)],
          ),
        ],
      ),
    );
  }
}

/// A plain app-bar screen while its data loads, so it never flashes
/// "nothing here yet" first. Screens with their own header put a
/// [SkeletonList] under that header instead.
class SkeletonScaffold extends StatelessWidget {
  const SkeletonScaffold({required this.title, this.cards = 5, super.key});

  final String title;
  final int cards;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SkeletonList(cards: cards),
    );
  }
}
