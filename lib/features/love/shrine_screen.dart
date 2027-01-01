import 'dart:ui' show ImageFilter;

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/love/love_widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

/// One shrine theme: the hero card gradient, the swatch gradient for the
/// theme picker and the text colour on the card (Figma "shrine" screens).
typedef _ShrineTheme = ({Color top, Color bottom, Color dotTop, Color dotBottom, Color ink});

const _themes = <String, _ShrineTheme>{
  'rose': (
    top: Color(0xFFFF9CCB),
    bottom: Color(0xFFFFE3F0),
    dotTop: Color(0xFFFFC6D3),
    dotBottom: Color(0xFFFF9DB5),
    ink: Brand.ink,
  ),
  'lavender': (
    top: Color(0xFFB9A6FF),
    bottom: Color(0xFFE4DCFF),
    dotTop: Color(0xFFDDD2FF),
    dotBottom: Color(0xFFB5A2FF),
    ink: Brand.ink,
  ),
  'sunset': (
    top: Color(0xFFFFB68A),
    bottom: Color(0xFFFFEBDB),
    dotTop: Color(0xFFFFE0C7),
    dotBottom: Color(0xFFFFB68A),
    ink: Brand.ink,
  ),
  'midnight': (
    top: Color(0xFF2F2A66),
    bottom: Color(0xFF4A4390),
    dotTop: Color(0xFF2F2A66),
    dotBottom: Color(0xFF17142E),
    ink: Colors.white,
  ),
  'mint': (
    top: Color(0xFF8FDDB4),
    bottom: Color(0xFFE3F7EE),
    dotTop: Color(0xFFC4F0CD),
    dotBottom: Color(0xFF6FD3A0),
    ink: Brand.ink,
  ),
};

const _addPink = Color(0xFFD6246E);

/// "Love shrine" ("Friendship shrine" for best friends): a space you build for your person, and one they build
/// for you.
class ShrineScreen extends ConsumerWidget {
  const ShrineScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final title = ref.watch(pairModeProvider) == PairMode.friends
        ? context.l10n.shrineFriends
        : context.l10n.shrineLove;
    // Both loaded first: an edit made before the shrine shows would start
    // from an empty one.
    if (!ref.watch(itemsProvider).hasValue || !ref.watch(shrinesProvider).hasValue) {
      return SkeletonScaffold(title: title);
    }
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Column(
          children: [
            PlainPageHeader(title: title, titleSize: 22),
            _ShrineTabs(labels: [context.l10n.commonFrom(name), context.l10n.shFor(name)]),
            const Expanded(child: TabBarView(children: [_PartnerShrine(), _MyShrine()])),
          ],
        ),
      ),
    );
  }
}

/// Two text tabs with a short rounded violet bar under the selected one.
class _ShrineTabs extends StatelessWidget {
  const _ShrineTabs({required this.labels});

  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final controller = DefaultTabController.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: AnimatedBuilder(
        animation: controller.animation!,
        builder: (context, _) {
          final at = controller.animation!.value;
          return Row(
            children: [
              for (final (i, label) in labels.indexed)
                Expanded(
                  child: Semantics(
                    button: true,
                    selected: controller.index == i,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () => controller.animateTo(i),
                      child: SizedBox(
                        height: 44,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: FitText(
                                label,
                                style: context.tt.labelMedium?.copyWith(
                                  color: Color.lerp(
                                    context.cs.primary,
                                    dark ? context.cc.muted : Brand.grey700,
                                    (at - i).abs().clamp(0.0, 1.0),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 7),
                            Opacity(
                              opacity: (1 - (at - i).abs()).clamp(0.0, 1.0),
                              child: Container(
                                width: 32,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: context.cs.primary,
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _PartnerShrine extends ConsumerWidget {
  const _PartnerShrine();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final partner = ref.watch(partnerUidProvider);
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final shrine = partner == null ? null : ref.watch(shrinesProvider).value?[partner];
    if (shrine == null || shrine.isEmpty) return _NotBuiltYet(name: name);
    return _ShrineView(
      shrine: shrine,
      heading: shrine.title.isEmpty ? context.l10n.shMade(name) : shrine.title,
      editable: false,
    );
  }
}

class _MyShrine extends ConsumerWidget {
  const _MyShrine();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(authUidProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    if (me == null) return const SizedBox.shrink();
    final shrine = ref.watch(shrinesProvider).value?[me] ?? Shrine(ownerUid: me);
    final heading = ref.watch(pairModeProvider) == PairMode.friends
        ? context.l10n.shBestie(name)
        : context.l10n.shWithLove(name);
    return _ShrineView(shrine: shrine, heading: shrine.title.isEmpty ? heading : shrine.title, editable: true);
  }
}

/// Before your person has built yours: the hero card in lavender with a
/// candle, and a nudge to build theirs first.
class _NotBuiltYet extends StatelessWidget {
  const _NotBuiltYet({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final theme = _themes['lavender']!;
    return ListView(
      padding: EdgeInsets.fromLTRB(20, 14, 20, MediaQuery.paddingOf(context).bottom + 34),
      children: [
        _HeroCard(
          theme: theme,
          children: [
            const _HeroCircle(child: Text('🕯️', style: TextStyle(fontSize: 54, height: 1))),
            const SizedBox(height: 18),
            Text(
              context.l10n.shNotBuilt(name),
              textAlign: TextAlign.center,
              style: context.tt.headlineSmall?.copyWith(fontSize: 22, color: theme.ink),
            ),
            const SizedBox(height: 6),
            Text(
              context.l10n.shBuildHint,
              textAlign: TextAlign.center,
              style: context.tt.bodyMedium?.copyWith(color: Brand.grey700),
            ),
          ],
        ),
        const SizedBox(height: 18),
        PillButton(
          label: context.l10n.shBuild,
          icon: AppIcons.favoriteFilled,
          onPressed: () => DefaultTabController.of(context).animateTo(1),
        ),
      ],
    );
  }
}

/// Rounded gradient card at the top of a shrine, with drifting sparkles
/// and hearts (Figma: 350 wide, radius 34, soft shadow).
class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.theme, required this.children, this.bottom = 24});

  final _ShrineTheme theme;
  final List<Widget> children;
  final double bottom;

  /// (left or right offset, top, size, opacity, heart?) per decoration.
  static const _decor = [
    (left: true, x: 26.0, y: 18.0, size: 22.0, opacity: 0.9, heart: false),
    (left: false, x: 26.0, y: 22.0, size: 22.0, opacity: 0.9, heart: true),
    (left: true, x: 22.0, y: 92.0, size: 16.0, opacity: 0.7, heart: true),
    (left: false, x: 26.0, y: 96.0, size: 16.0, opacity: 0.75, heart: false),
    (left: true, x: 40.0, y: 160.0, size: 12.0, opacity: 0.6, heart: false),
    (left: false, x: 36.0, y: 160.0, size: 18.0, opacity: 0.8, heart: true),
  ];

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(34),
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x2E1E1B3A), blurRadius: 34, offset: Offset(0, 18), spreadRadius: -16)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(34),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [theme.top, theme.bottom],
            ),
          ),
          child: Stack(
            children: [
              for (final (i, d) in _decor.indexed)
                PositionedDirectional(
                  start: d.left ? d.x : null,
                  end: d.left ? null : d.x,
                  top: d.y,
                  child:
                      IgnorePointer(
                            child: Opacity(
                              opacity: d.opacity,
                              child: d.heart
                                  ? AppIcon(AppIcons.favoriteFilled, size: d.size, color: Colors.white)
                                  : CustomPaint(size: Size.square(d.size), painter: const _SparklePainter()),
                            ),
                          )
                          .animate(onPlay: loopUnlessStill(context, reverse: true), delay: (i * 300).ms)
                          .moveY(begin: 0, end: -6, duration: 1800.ms, curve: Curves.easeInOut),
                ),
              Padding(
                padding: EdgeInsets.fromLTRB(16, 26, 16, bottom),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(mainAxisSize: MainAxisSize.min, children: children),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Four-pointed white sparkle.
class _SparklePainter extends CustomPainter {
  const _SparklePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final c = Offset(w / 2, h / 2);
    final path = Path()
      ..moveTo(c.dx, 0)
      ..quadraticBezierTo(c.dx + w * 0.08, c.dy - h * 0.08, w, c.dy)
      ..quadraticBezierTo(c.dx + w * 0.08, c.dy + h * 0.08, c.dx, h)
      ..quadraticBezierTo(c.dx - w * 0.08, c.dy + h * 0.08, 0, c.dy)
      ..quadraticBezierTo(c.dx - w * 0.08, c.dy - h * 0.08, c.dx, 0)
      ..close();
    canvas.drawPath(path, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_SparklePainter oldDelegate) => false;
}

/// The 148px frosted circle with a thick white ring in the middle of the
/// hero card.
class _HeroCircle extends StatelessWidget {
  const _HeroCircle({required this.child, this.onTap});

  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      // Figma: frosted fill, a soft shade blurred inside the circle (not
      // spilling out), then the white ring on top.
      child: SizedBox(
        width: 148,
        height: 148,
        child: ClipOval(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Positioned.fill(child: ColoredBox(color: Colors.white.withValues(alpha: 0.4))),
              Positioned(
                top: 32,
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: Container(
                    width: 116,
                    height: 116,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0x141E1B3A)),
                  ),
                ),
              ),
              child,
              Positioned.fill(
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 5),
                    ),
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

/// Pink-to-raspberry heart with a white edge (Figma shrine heart).
class _GradientHeart extends StatelessWidget {
  const _GradientHeart({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size + 6,
      height: size + 6,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AppIcon(AppIcons.favoriteFilled, size: size + 6, color: Colors.white),
          ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (r) => const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFFF8FC4), Color(0xFFE0245E)],
            ).createShader(r),
            child: AppIcon(AppIcons.favoriteFilled, size: size, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _ShrineView extends ConsumerWidget {
  const _ShrineView({required this.shrine, required this.heading, required this.editable});

  final Shrine shrine;
  final String heading;
  final bool editable;

  Future<void> _save(BuildContext context, WidgetRef ref, Shrine Function(Shrine s) change) async {
    await runAction(context, () => ref.read(backendProvider).updateShrine(change));
  }

  Future<String?> _pickAndUpload(BuildContext context, WidgetRef ref) async {
    final x = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 2000,
      maxHeight: 2000,
      imageQuality: 92,
    );
    if (x == null || !context.mounted) return null;
    String? path;
    final ok = await runAction(context, () async => path = await ref.read(backendProvider).uploadPhoto(x.path));
    return ok ? path : null;
  }

  Future<void> _addPhoto(BuildContext context, WidgetRef ref) async {
    final p = await _pickAndUpload(context, ref);
    if (p != null && context.mounted) await _save(context, ref, (s) => s.copyWith(photos: [...s.photos, p]));
  }

  Future<void> _addFavorite(BuildContext context, WidgetRef ref) async {
    final label = await showSoftSheet<String>(
      context,
      header: SoftSheetHeader(
        icon: const AppIcon(AppIcons.favorite),
        title: context.l10n.shFavTitle,
        subtitle: context.l10n.shFavSub,
      ),
      children: [
        Builder(
          builder: (ctx) => Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final l in Shrine.favoriteLabels)
                Material(
                  color: SoftTone.violet.fill(ctx),
                  shape: const StadiumBorder(),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => Navigator.pop(ctx, l),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                      child: Text(
                        ctx.l10n.shFav(ctx.l10n.inside(ctx.l10n.content(l))),
                        style: ctx.tt.labelMedium?.copyWith(color: ctx.cs.primary),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
    if (label == null || !context.mounted) return;
    final value = await _askText(
      context,
      title: context.l10n.shTheirFav(context.l10n.inside(context.l10n.content(label))),
      hint: context.l10n.shWriteHere,
    );
    if (value == null || value.isEmpty || !context.mounted) return;
    await _save(context, ref, (s) => s.copyWith(favorites: [...s.favorites, ShrineFavorite(label, value)]));
  }

  Future<void> _addMessage(BuildContext context, WidgetRef ref) async {
    final m = await _askText(context, title: context.l10n.shMessage, hint: context.l10n.shHeart);
    if (m != null && m.isNotEmpty && context.mounted) {
      await _save(context, ref, (s) => s.copyWith(messages: [...s.messages, m]));
    }
  }

  Future<void> _addMemory(BuildContext context, WidgetRef ref) async {
    final picked = await showAppSheet<String>(context, builder: (ctx) => _MemoryPicker(exclude: shrine.pinnedItemIds));
    if (picked != null && context.mounted) {
      await _save(context, ref, (s) => s.copyWith(pinnedItemIds: [...s.pinnedItemIds, picked]));
    }
  }

  Future<void> _rename(BuildContext context, WidgetRef ref) async {
    final t = await _askText(
      context,
      title: context.l10n.shName,
      initial: shrine.title,
      hint: heading,
      max: Shrine.maxTitle,
    );
    if (t != null && context.mounted) await _save(context, ref, (s) => s.copyWith(title: t));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = _themes[shrine.theme] ?? _themes['rose']!;
    // Each pin from the live list, or on its own when it's older than that.
    final pinned = [for (final id in shrine.pinnedItemIds) ?ref.watch(itemByIdProvider(id)).value];

    final photoGrid = GridView.count(
      crossAxisCount: 3,
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      children: [
        for (final p in shrine.photos)
          GestureDetector(
            onLongPress: editable
                ? () async {
                    final ok = await confirm(
                      context,
                      title: context.l10n.shRemovePhoto,
                      body: context.l10n.shLeaves,
                      ok: context.l10n.commonRemove,
                    );
                    if (ok && context.mounted) {
                      await _save(context, ref, (s) => s.copyWith(photos: [...s.photos]..remove(p)));
                    }
                  }
                : null,
            child: ClipRRect(borderRadius: BorderRadius.circular(16), child: StoredImage(p)),
          ),
      ],
    );
    final favorites = [
      for (final f in shrine.favorites)
        _FavoriteRow(
          favorite: f,
          flat: editable,
          onLongPress: editable
              ? () => _save(context, ref, (s) => s.copyWith(favorites: [...s.favorites]..remove(f)))
              : null,
        ),
    ];
    final messages = [
      for (final m in shrine.messages)
        _MessageRow(
          text: m,
          onLongPress: editable
              ? () => _save(context, ref, (s) => s.copyWith(messages: [...s.messages]..remove(m)))
              : null,
        ),
    ];
    final memories = SizedBox(
      height: 110,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          for (final i in pinned)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: GestureDetector(
                onTap: () => context.push('/item/${i.id}'),
                onLongPress: editable
                    ? () => _save(context, ref, (s) => s.copyWith(pinnedItemIds: [...s.pinnedItemIds]..remove(i.id)))
                    : null,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: SizedBox(width: 110, child: StoredImage(i.thumbPath)),
                ),
              ),
            ),
        ],
      ),
    );

    return ListView(
      padding: EdgeInsets.fromLTRB(20, 14, 20, MediaQuery.paddingOf(context).bottom + 34),
      children: [
        _hero(context, ref, theme),
        if (editable) ...[
          const SizedBox(height: 12),
          _EditSection(
            icon: AppIcons.image,
            tone: SoftTone.pink,
            title: context.l10n.commonPhotos,
            subtitle: shrine.photos.isEmpty
                ? context.l10n.shAddUpTo(context.l10n.digits(Shrine.maxPhotos))
                : context.l10n.shPhotosOf(
                    context.l10n.digits(shrine.photos.length),
                    context.l10n.digits(Shrine.maxPhotos),
                  ),
            onAdd: shrine.photos.length >= Shrine.maxPhotos ? null : () => _addPhoto(context, ref),
            children: [
              if (shrine.photos.isNotEmpty) Padding(padding: const EdgeInsets.only(bottom: 12), child: photoGrid),
            ],
          ),
          _EditSection(
            icon: AppIcons.favorite,
            tone: SoftTone.violet,
            title: context.l10n.shFavs,
            subtitle: context.l10n.shFavsBody,
            onAdd: shrine.favorites.length >= Shrine.maxFavorites ? null : () => _addFavorite(context, ref),
            children: favorites,
          ),
          _EditSection(
            icon: AppIcons.chatBubble,
            tone: SoftTone.mint,
            title: context.l10n.shMessages,
            subtitle: context.l10n.shMessagesBody,
            onAdd: shrine.messages.length >= Shrine.maxMessages ? null : () => _addMessage(context, ref),
            children: messages,
          ),
          _EditSection(
            icon: AppIcons.place,
            tone: SoftTone.yellow,
            title: context.l10n.shMemories,
            subtitle: context.l10n.shMemoriesBody,
            onAdd: shrine.pinnedItemIds.length >= Shrine.maxPinned ? null : () => _addMemory(context, ref),
            children: [if (pinned.isNotEmpty) Padding(padding: const EdgeInsets.only(bottom: 12), child: memories)],
          ),
          const SizedBox(height: 10),
          Text(
            context.l10n.shLongPress,
            textAlign: TextAlign.center,
            style: context.tt.bodySmall?.copyWith(color: _muted(context)),
          ),
        ] else ...[
          _SectionTitle(context.l10n.commonPhotos),
          if (shrine.photos.isEmpty) _EmptySlot(icon: AppIcons.image, text: context.l10n.shNoPhotos) else photoGrid,
          _SectionTitle(context.l10n.shFavs),
          if (favorites.isEmpty) _EmptySlot(icon: AppIcons.favorite, text: context.l10n.wishNothing) else ...favorites,
          _SectionTitle(context.l10n.shMessages),
          if (messages.isEmpty) _EmptySlot(icon: AppIcons.chatBubble, text: context.l10n.shNoMessages) else ...messages,
          _SectionTitle(context.l10n.shMemories),
          if (pinned.isEmpty) _EmptySlot(icon: AppIcons.place, text: context.l10n.shNoPinned) else memories,
        ],
      ],
    );
  }

  Widget _hero(BuildContext context, WidgetRef ref, _ShrineTheme theme) {
    final cover = shrine.coverPath;
    final circle = _HeroCircle(
      onTap: editable
          ? () async {
              final p = await _pickAndUpload(context, ref);
              if (p != null && context.mounted) await _save(context, ref, (s) => s.copyWith(coverPath: () => p));
            }
          : null,
      child: cover != null
          ? SizedBox.expand(child: StoredImage(cover))
          : editable
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const _GradientHeart(size: 38),
                const SizedBox(height: 8),
                Text(context.l10n.photoAdd, style: context.tt.labelMedium?.copyWith(fontSize: 13, color: Brand.ink)),
              ],
            )
          : const _GradientHeart(size: 52),
    );
    final title = Text(
      heading,
      textAlign: TextAlign.center,
      style: context.tt.headlineSmall?.copyWith(fontSize: 25, color: theme.ink),
    );
    if (!editable) return _HeroCard(theme: theme, bottom: 22, children: [circle, const SizedBox(height: 16), title]);
    return _HeroCard(
      theme: theme,
      bottom: 20,
      children: [
        circle,
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(child: title),
            const SizedBox(width: 8),
            Tooltip(
              message: context.l10n.commonRename,
              child: Material(
                color: Colors.white.withValues(alpha: 0.7),
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => _rename(context, ref),
                  child: const SizedBox(
                    width: 34,
                    height: 34,
                    child: AppIcon(AppIcons.edit, size: 16, color: Brand.ink),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 11),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (final (i, t) in Shrine.themes.indexed) ...[
              if (i > 0) const SizedBox(width: 8),
              _ThemeDot(
                theme: _themes[t]!,
                name: t,
                selected: shrine.theme == t,
                onTap: () => _save(context, ref, (s) => s.copyWith(theme: t)),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

Color _muted(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark ? context.cc.muted : Brand.grey700;

/// A text prompt in the Figma dialog style: rounded card, bold title, soft
/// field, a quiet Cancel and a violet Save pill.
Future<String?> _askText(
  BuildContext context, {
  required String title,
  String initial = '',
  String hint = '',
  int max = Shrine.maxText,
}) {
  final ctrl = TextEditingController(text: initial);
  return showDialog<String>(
    context: context,
    builder: (ctx) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(title, style: ctx.tt.titleLarge),
            const SizedBox(height: 14),
            ValueListenableBuilder(
              valueListenable: ctrl,
              builder: (ctx, value, _) => TextField(
                controller: ctrl,
                autofocus: true,
                maxLength: max,
                maxLines: 4,
                minLines: 1,
                textCapitalization: TextCapitalization.sentences,
                decoration: softFieldDecoration(ctx, hint: hint, max: max, length: value.text.characters.length),
              ),
            ),
            const SizedBox(height: 16),
            PillButton(label: context.l10n.chatSave, height: 52, onPressed: () => Navigator.pop(ctx, ctrl.text.trim())),
            const SizedBox(height: 4),
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(context.l10n.commonCancel, style: ctx.tt.labelLarge),
            ),
          ],
        ),
      ),
    ),
  ).whenComplete(() => disposeAfterRoute(ctrl));
}

/// Theme swatch: a white-edged gradient dot; the chosen one gets a dark
/// outer ring (Figma: 34px, 41px when picked).
class _ThemeDot extends StatelessWidget {
  const _ThemeDot({required this.theme, required this.name, required this.selected, required this.onTap});

  final _ShrineTheme theme;
  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dot = Container(
      width: 34,
      height: 34,
      padding: const EdgeInsets.all(2),
      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [theme.dotTop, theme.dotBottom],
          ),
        ),
      ),
    );
    return Semantics(
      button: true,
      selected: selected,
      label: context.l10n.shTheme(name),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: 150.ms,
          width: 41,
          height: 41,
          alignment: Alignment.center,
          decoration: BoxDecoration(shape: BoxShape.circle, color: selected ? Brand.ink : Colors.transparent),
          child: selected ? Transform.scale(scale: 36 / 34, child: dot) : dot,
        ),
      ),
    );
  }
}

/// Section title on the read-only shrine ("Photos", "Messages").
class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 9),
      child: Text(title, style: context.tt.titleMedium?.copyWith(fontSize: 18)),
    );
  }
}

/// Lavender placeholder with a dashed outline (Figma "No photos yet").
class _EmptySlot extends StatelessWidget {
  const _EmptySlot({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return CustomPaint(
      painter: _DashedRRectPainter(color: dark ? context.cs.outline : const Color(0xFFC6B6FF), radius: 20),
      child: Container(
        height: 50,
        padding: const EdgeInsets.symmetric(horizontal: 17),
        decoration: BoxDecoration(
          color: dark ? context.cc.card : Brand.grey100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            AppIcon(icon, size: 20, color: _muted(context)),
            const SizedBox(width: 11),
            Expanded(
              child: Text(text, style: context.tt.bodySmall?.copyWith(fontSize: 13, color: _muted(context))),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedRRectPainter extends CustomPainter {
  const _DashedRRectPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final rrect = RRect.fromRectAndRadius((Offset.zero & size).deflate(0.5), Radius.circular(radius - 0.5));
    for (final metric in (Path()..addRRect(rrect)).computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 9) {
        canvas.drawPath(metric.extractPath(d, d + 5), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DashedRRectPainter old) => old.color != color || old.radius != radius;
}

/// Favourite thing: a small violet label pill and the value. White card on
/// the read-only shrine, lavender row inside an edit card.
class _FavoriteRow extends StatelessWidget {
  const _FavoriteRow({required this.favorite, required this.flat, this.onLongPress});

  final ShrineFavorite favorite;
  final bool flat;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: dark || flat ? null : softCardShadow,
        ),
        child: Material(
          color: flat ? (dark ? context.cs.surfaceContainerHigh : Brand.grey100) : context.cc.card,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onLongPress: onLongPress,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                child: Row(
                  children: [
                    Container(
                      height: 24,
                      padding: const EdgeInsets.symmetric(horizontal: 11),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: flat ? context.cc.card : SoftTone.violet.fill(context),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        context.l10n.content(favorite.label),
                        style: context.tt.labelSmall?.copyWith(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: context.cs.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        favorite.value,
                        style: context.tt.labelMedium?.copyWith(fontSize: 13, height: 1.3, color: context.cs.onSurface),
                      ),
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

/// A message: lavender card with a violet bar on the left.
class _MessageRow extends StatelessWidget {
  const _MessageRow({required this.text, this.onLongPress});

  final String text;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: SoftTone.violet.fill(context),
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onLongPress: onLongPress,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 51),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 23,
                    decoration: BoxDecoration(color: context.cs.primary, borderRadius: BorderRadius.circular(2)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '“$text”',
                      textDirection: writtenDirection(text),
                      style: context.tt.bodyMedium?.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: context.cs.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Edit card on your own shrine (Figma "shrine for sam"): tinted icon tile,
/// title and hint, a pink round add button, and what's been added so far.
class _EditSection extends StatelessWidget {
  const _EditSection({
    required this.icon,
    required this.tone,
    required this.title,
    required this.subtitle,
    required this.onAdd,
    required this.children,
  });

  final IconData icon;
  final SoftTone tone;
  final String title;
  final String subtitle;

  /// Null hides the add button (the section is full).
  final VoidCallback? onAdd;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        // Items carry a 12px gap under each, so the card ends 14px below the last.
        padding: EdgeInsets.fromLTRB(14, 14, 14, children.isEmpty ? 14 : 2),
        decoration: BoxDecoration(
          color: context.cc.card,
          borderRadius: BorderRadius.circular(22),
          boxShadow: dark ? null : softCardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(15)),
                  child: AppIcon(icon, size: 21, color: tone.ink(context), twoTone: true),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: context.tt.titleSmall?.copyWith(color: context.cs.onSurface)),
                      const SizedBox(height: 2),
                      Text(subtitle, style: context.tt.bodySmall?.copyWith(height: 1.35, color: _muted(context))),
                    ],
                  ),
                ),
                if (onAdd != null) ...[
                  const SizedBox(width: 10),
                  Tooltip(
                    message: context.l10n.commonAdd,
                    child: Material(
                      color: _addPink,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: onAdd,
                        child: const SizedBox(
                          width: 36,
                          height: 36,
                          child: AppIcon(AppIcons.add, size: 20, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
            if (children.isNotEmpty) ...[const SizedBox(height: 12), ...children],
          ],
        ),
      ),
    );
  }
}

class _MemoryPicker extends ConsumerWidget {
  const _MemoryPicker({required this.exclude});

  final List<String> exclude;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(deepItemsProvider);
    final items = (ref.watch(itemsProvider).value ?? const <Item>[])
        .where((i) => i.saveToMemories && i.thumbPath != null && !exclude.contains(i.id))
        .toList();
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: SoftSheetHeader(
                icon: const AppIcon(AppIcons.place),
                tone: SoftTone.yellow,
                title: context.l10n.shPin,
                subtitle: context.l10n.shPinBody,
              ),
            ),
            Flexible(
              child: items.isEmpty
                  ? EmptyState(emoji: '📸', title: context.l10n.shNoMemories)
                  : GridView.builder(
                      shrinkWrap: true,
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                      ),
                      itemCount: items.length,
                      itemBuilder: (_, i) => GestureDetector(
                        onTap: () => Navigator.pop(context, items[i].id),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: StoredImage(items[i].thumbPath),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
