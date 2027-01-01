import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/ads.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/loader.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/reactions.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Memories scrapbook (F9): timeline grid grouped by month. Free plans see
/// the last 30 days; older memories are blurred behind Plus.
class MemoriesScreen extends ConsumerWidget {
  const MemoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemsAsync = ref.watch(itemsProvider);
    final window = ref.watch(itemsWindowProvider);
    if (!itemsAsync.hasValue) {
      return const Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(child: SkeletonGrid()),
      );
    }
    final plus = ref.watch(isPlusProvider);
    final me = ref.watch(authUidProvider).value;
    // Your own secret sends stay here until you reveal them, saved or not:
    // this is the only place to do that.
    final items = (itemsAsync.value ?? const <Item>[])
        .where((i) => i.saveToMemories || (i.secret && i.senderId == me && i.revealedAt == null))
        .toList();
    final cutoff = DateTime.now().subtract(const Duration(days: FreeLimits.memoriesDays));

    final groups = <String, List<Item>>{};
    for (final i in items) {
      groups.putIfAbsent(context.l10n.date('MMMM yyyy').format(i.createdAt), () => []).add(i);
    }

    final top = MediaQuery.paddingOf(context).top;
    final entries = groups.entries.toList();
    // Past the live window there may be older ones, even if none of the
    // newest were kept as memories.
    final older = (itemsAsync.value?.length ?? 0) >= window || (itemsAsync.isLoading && window > ItemsWindow.first);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ClockFade(
        child: CustomScrollView(
          slivers: [
            // Violet header with the title and mascots (Figma "memories-screen");
            // the first month pill sits on its rounded bottom edge.
            SliverToBoxAdapter(
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(left: 0, right: 0, top: 0, height: top + 110, child: const HeroBackdrop(radius: 32)),
                  PositionedDirectional(
                    end: -8,
                    top: top - 14,
                    child: Image.asset('assets/together/header_mascots.png', width: 112, height: 124)
                        .animate(onPlay: loopUnlessStill(context, reverse: true))
                        .moveY(begin: 0, end: -5, duration: 1800.ms, curve: Curves.easeInOut),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(20, top + 22, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.l10n.memTitle,
                          style: context.tt.headlineLarge?.copyWith(color: Colors.white, fontSize: 40, height: 1.1),
                        ),
                        const SizedBox(height: 22),
                        // With nothing saved yet, this month's pill still sits
                        // on the header edge, as in the Figma.
                        _MonthPill(
                          entries.isEmpty ? context.l10n.date('MMMM yyyy').format(DateTime.now()) : entries.first.key,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (items.isEmpty && !older)
              SliverPadding(
                // The bottom padding here includes the dock.
                padding: EdgeInsets.fromLTRB(20, 22, 20, MediaQuery.paddingOf(context).bottom + 22),
                sliver: SliverToBoxAdapter(child: _EmptyScrapbook(onSend: () => context.go('/compose'))),
              )
            else ...[
              const SliverPadding(
                padding: EdgeInsets.fromLTRB(20, Space.s, 20, 0),
                sliver: SliverToBoxAdapter(child: AdBanner()),
              ),
              for (final (g, e) in entries.indexed) ...[
                if (g > 0)
                  SliverPadding(
                    padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
                    sliver: SliverToBoxAdapter(
                      child: Align(alignment: AlignmentDirectional.centerStart, child: _MonthPill(e.key)),
                    ),
                  ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                  sliver: SliverGrid.builder(
                    // Figma: 163 × 183 frames, 17 apart across and down.
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 17,
                      crossAxisSpacing: 17,
                      childAspectRatio: 163 / 183,
                    ),
                    itemCount: e.value.length,
                    itemBuilder: (context, i) {
                      final item = e.value[i];
                      final locked = !plus && item.createdAt.isBefore(cutoff);
                      return _Tile(item: item, locked: locked, tilt: _tilts[i % _tilts.length]);
                    },
                  ),
                ),
              ],
              // Past the live window: the next page loads as this comes into view.
              // A spinner while the next page loads too.
              if (older) SliverToBoxAdapter(child: _LoadOlder(key: ValueKey(window))),
              const SliverToBoxAdapter(child: SizedBox(height: 120)),
            ],
          ],
        ),
      ),
    );
  }

  /// Small alternating tilts (radians) so the grid reads like a scrapbook
  /// (Figma: 2.5°, −2°, −2.5°, 2°).
  static const _tilts = [0.0436, -0.0349, -0.0436, 0.0349];
}

/// Shown at the end of the grid while older memories may remain: asks for
/// the next page once built.
class _LoadOlder extends ConsumerStatefulWidget {
  const _LoadOlder({super.key});

  @override
  ConsumerState<_LoadOlder> createState() => _LoadOlderState();
}

class _LoadOlderState extends ConsumerState<_LoadOlder> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final loaded = ref.read(itemsProvider).value?.length ?? 0;
      if (loaded >= ref.read(itemsWindowProvider)) ref.read(itemsWindowProvider.notifier).grow();
    });
  }

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.only(top: 28),
    child: Center(child: AppLoader(size: 34)),
  );
}

/// White month label pill (Figma: "November 2026" on the header edge).
class _MonthPill extends StatelessWidget {
  const _MonthPill(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(999),
        boxShadow: dark ? null : softCardShadow,
      ),
      child: Text(label, style: context.tt.titleLarge?.copyWith(fontSize: 19, height: 1.2)),
    );
  }
}

/// Polaroid-style memory: the thumbnail inside a white frame with a deeper
/// bottom edge, slightly tilted, with a soft shadow.
class _Tile extends ConsumerWidget {
  const _Tile({required this.item, required this.locked, required this.tilt});

  final Item item;
  final bool locked;
  final double tilt;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final image = ref.watch(imageUrlProvider(item.thumbPath)).value;
    final dark = Theme.of(context).brightness == Brightness.dark;
    // Figma: white 163 × 183 frame (radius 22), the picture inset 8 with a
    // deeper bottom edge (radius 18), and a violet glow under it.
    return Transform.rotate(
      angle: tilt,
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 26),
        decoration: BoxDecoration(
          color: context.cc.card,
          borderRadius: BorderRadius.circular(22),
          boxShadow: dark ? null : _frameGlow,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: LockedCard(
            locked: locked,
            label: 'Plus',
            sigma: 10,
            onTap: () => context.push('/paywall?from=memories'),
            child: Semantics(
              button: true,
              label: '${context.l10n.memKind(item.type.name)}${item.caption.isEmpty ? '' : ': ${item.caption}'}',
              child: GestureDetector(
                onTap: () => context.push('/item/${item.id}'),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AppImage(image),
                    if (item.secret && item.revealedAt == null)
                      const PositionedDirectional(top: 6, start: 6, child: Text('🕵️', style: TextStyle(fontSize: 18))),
                    if (item.reactions.isNotEmpty)
                      PositionedDirectional(
                        end: 7,
                        bottom: 7,
                        child: _ReactionPill(item.reactions.values.toSet().join()),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Violet glow under a memory frame (Figma: #6A3DF0 at 28%, blur 30).
const _frameGlow = [BoxShadow(color: Color(0x476A3DF0), blurRadius: 30, offset: Offset(0, 14), spreadRadius: -12)];

/// White reaction pill in the corner of a memory (Figma: 32 × 27).
class _ReactionPill extends StatelessWidget {
  const _ReactionPill(this.emojis);

  final String emojis;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 32, minHeight: 27),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        boxShadow: const [BoxShadow(color: Color(0x331E1B3A), blurRadius: 10, offset: Offset(0, 3))],
      ),
      child: Text(emojis, style: const TextStyle(fontSize: 15, height: 1.1)),
    );
  }
}

/// Nothing saved yet: a white card with two sample memories (the Figma's
/// note cards, tilted like the real grid), the title, a line and a violet
/// "Send something" pill.
class _EmptyScrapbook extends StatelessWidget {
  const _EmptyScrapbook({required this.onSend});

  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final mq = MediaQuery.of(context);
    // On a short screen the picture gives way, so the button isn't left
    // behind the dock. 354 is everything else, from the status bar down.
    final picture = (mq.size.height - mq.padding.vertical - 354 - 12).clamp(108.0, 178.0);
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 22),
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(28),
        boxShadow: dark ? null : softCardShadow,
      ),
      child: Column(
        children: [
          Container(
            height: picture,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: dark ? Colors.white.withValues(alpha: 0.05) : const Color(0xFFF3EEFF),
              borderRadius: BorderRadius.circular(22),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                children: [
                  _SampleNote(
                    text: context.l10n.memSampleHaha,
                    colors: const [Color(0xFFC4F0CD), Color(0xFF86D197)],
                    ink: const Color(0xFF143F20),
                    tilt: -0.07,
                  ),
                  const SizedBox(width: 6),
                  _SampleNote(
                    text: context.l10n.replyLove,
                    colors: const [Color(0xFFFFD0DB), Color(0xFFFF9FB6)],
                    ink: const Color(0xFF5A0F2A),
                    tilt: 0.06,
                    reaction: '😘',
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(duration: 400.ms).moveY(begin: 10, end: 0, curve: Curves.easeOutCubic),
          const SizedBox(height: 22),
          Text(
            context.l10n.memStart,
            textAlign: TextAlign.center,
            style: context.tt.headlineSmall?.copyWith(fontSize: 22),
          ),
          const SizedBox(height: 6),
          Text(
            context.l10n.memStartBody,
            textAlign: TextAlign.center,
            style: context.tt.bodyMedium?.copyWith(color: context.cc.muted, height: 1.4),
          ),
          const SizedBox(height: 20),
          PillButton(label: context.l10n.memSend, icon: AppIcons.addAPhoto, height: 52, onPressed: onSend),
        ],
      ),
    );
  }
}

/// Small sample memory for the empty state: a white frame around a
/// gradient note with soft circles, like the Figma cards.
class _SampleNote extends StatelessWidget {
  const _SampleNote({required this.text, required this.colors, required this.ink, required this.tilt, this.reaction});

  final String text;
  final List<Color> colors;
  final Color ink;
  final double tilt;
  final String? reaction;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Transform.rotate(
      angle: tilt,
      child: Container(
        width: 120,
        padding: const EdgeInsets.fromLTRB(6, 6, 6, 20),
        decoration: BoxDecoration(
          color: dark ? Colors.white.withValues(alpha: 0.08) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: dark ? null : _frameGlow,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Container(
            height: 112,
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: colors),
            ),
            child: Stack(
              children: [
                const PositionedDirectional(start: 8, top: 8, child: _Dot(size: 16, alpha: 0.3)),
                const PositionedDirectional(end: -10, bottom: -10, child: _Dot(size: 40, alpha: 0.25)),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      text,
                      textAlign: TextAlign.center,
                      style: context.tt.titleMedium?.copyWith(fontSize: 15, height: 1.2, color: ink),
                    ),
                  ),
                ),
                if (reaction != null) PositionedDirectional(end: 6, bottom: 6, child: _ReactionPill(reaction!)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.size, required this.alpha});

  final double size;
  final double alpha;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: alpha),
      shape: BoxShape.circle,
    ),
  );
}

class ItemViewerScreen extends ConsumerWidget {
  const ItemViewerScreen({required this.itemId, super.key});

  final String itemId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final found = ref.watch(itemByIdProvider(itemId));
    final item = found.value;
    final me = ref.watch(authUidProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final image = ref.watch(imageUrlProvider(item?.storagePath)).value;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: item == null
            ? null
            : Text(
                item.senderId == me
                    ? context.l10n.chatYou
                    : item.hidesSenderFrom(me)
                    ? context.l10n.memAdmirer
                    : name,
                // The app's title colour is dark: on black it hardly showed.
                style: const TextStyle(color: Colors.white),
              ),
        actions: [
          if (image != null)
            IconButton(
              tooltip: context.l10n.commonShare,
              icon: const AppIcon(AppIcons.iosShare),
              onPressed: () => runAction(context, () async {
                // A download URL: share the cached file (the photo is already on screen).
                final path = image.startsWith('http') ? (await DefaultCacheManager().getSingleFile(image)).path : image;
                await SharePlus.instance.share(ShareParams(files: [XFile(path)]));
              }),
            ),
          // Sent the wrong one: take it back.
          if (item != null && item.senderId == me)
            IconButton(
              tooltip: context.l10n.memTakeBack,
              icon: const AppIcon(AppIcons.delete),
              onPressed: () async {
                final yes = await confirm(
                  context,
                  title: context.l10n.memTakeBackTitle,
                  body: context.l10n.memTakeBackBody(name),
                  ok: context.l10n.memTakeBack,
                  destructive: true,
                );
                if (!yes || !context.mounted) return;
                final ok = await runAction(context, () => ref.read(backendProvider).deleteItem(item.id));
                if (ok && context.mounted) {
                  showToast(context, context.l10n.memTakenBack);
                  if (context.canPop()) context.pop();
                }
              },
            ),
        ],
      ),
      body: item == null
          ? Center(
              child: found.isLoading
                  ? const AppLoader(size: 44, color: Colors.white)
                  : Text(context.l10n.memNotFound, style: const TextStyle(color: Colors.white)),
            )
          : Column(
              children: [
                Expanded(
                  child: InteractiveViewer(
                    child: Center(child: AppImage(image, fit: BoxFit.contain)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(Space.m),
                  child: Column(
                    children: [
                      if (item.caption.isNotEmpty)
                        Text(
                          item.caption,
                          textDirection: writtenDirection(item.caption),
                          style: context.tt.titleMedium?.copyWith(color: Colors.white),
                        ),
                      if (item.secret) _SecretLine(item: item, mine: item.senderId == me, name: name),
                      const SizedBox(height: Space.s),
                      ReactionBar(item: item, onDark: true),
                      const SizedBox(height: Space.s),
                      if (item.geo case final geo?)
                        TextButton.icon(
                          style: TextButton.styleFrom(foregroundColor: Colors.white),
                          icon: const AppIcon(AppIcons.locationOnFilled),
                          label: Text(geo.place.isEmpty ? geo.coords : geo.place, overflow: TextOverflow.ellipsis),
                          onPressed: () => launchUrl(geo.mapsUri, mode: LaunchMode.externalApplication),
                        ),
                      Text(
                        dateAndTime('EEEE d MMMM yyyy', item.createdAt, l10n: context.l10n),
                        style: context.tt.bodySmall?.copyWith(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

/// Secret-admirer status under an item: the sender can reveal it; the
/// receiver sees a playful hint until then.
class _SecretLine extends ConsumerWidget {
  const _SecretLine({required this.item, required this.mine, required this.name});

  final Item item;
  final bool mine;
  final String name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const style = TextStyle(color: Colors.white70);
    if (item.revealedAt != null) {
      return Padding(
        padding: const EdgeInsets.only(top: Space.xs),
        child: Text(mine ? context.l10n.memYouRevealed : context.l10n.memAdmirerWas(name), style: style),
      );
    }
    if (!mine) {
      return Padding(
        padding: const EdgeInsets.only(top: Space.xs),
        child: Text(context.l10n.memGuess, style: style),
      );
    }
    return Padding(
      padding: const EdgeInsets.only(top: Space.xs),
      child: TextButton.icon(
        style: TextButton.styleFrom(foregroundColor: Colors.white),
        icon: const Text('🕵️'),
        label: Text(context.l10n.memSentSecret),
        onPressed: () async {
          final ok = await confirm(
            context,
            title: context.l10n.memRevealTitle,
            body: context.l10n.memRevealBody(name),
            ok: context.l10n.memReveal,
          );
          if (!ok || !context.mounted) return;
          final done = await runAction(context, () => ref.read(backendProvider).revealSecret(item.id));
          if (done && context.mounted) showToast(context, context.l10n.memRevealed);
        },
      ),
    );
  }
}
