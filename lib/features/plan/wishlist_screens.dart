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
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

bool _isDark(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

/// Deep pink used for gifts (same as the love screens).
const _giftPink = Color(0xFFD6246E);

/// Soft tint for each wish category.
SoftTone _toneOf(WishCategory c) => switch (c) {
  WishCategory.gift => SoftTone.pink,
  WishCategory.date => SoftTone.pink,
  WishCategory.restaurant => SoftTone.yellow,
  WishCategory.travel => SoftTone.blue,
  WishCategory.experience => SoftTone.mint,
  WishCategory.other => SoftTone.violet,
};

void _openLink(String url) {
  final uri = Uri.tryParse(url.startsWith('http') ? url : 'https://$url');
  if (uri != null) launchUrl(uri, mode: LaunchMode.externalApplication).ignore();
}

/// Shared wishlist (F14): things to do together (date ideas, restaurants,
/// trips, experiences) and gift wishes the other one can secretly claim.
///
/// Our own design in the app's Figma style (no frame for this screen):
/// light header, a white pill tab switch, tinted category pills, white wish
/// cards with tinted action pills, and a floating "Add a wish" pill (on the
/// card itself while there are no shared wishes).
class WishlistScreen extends ConsumerWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(wishesProvider).hasValue) return SkeletonScaffold(title: context.l10n.wishTitle);
    // An empty list has the button on its card.
    final empty = ref.watch(wishesProvider).requireValue.every((w) => w.isGift);
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Stack(
          children: [
            Column(
              children: [
                PlainPageHeader(title: context.l10n.wishTitle, titleSize: 22),
                const Padding(padding: EdgeInsets.fromLTRB(20, 4, 20, 6), child: _TabSwitch()),
                const Expanded(child: TabBarView(children: [_Together(), _Gifts()])),
              ],
            ),
            PositionedDirectional(
              end: 20,
              bottom: (bottomInset > 20 ? bottomInset : 20) + 4,
              child: Builder(
                builder: (ctx) {
                  final tabs = DefaultTabController.of(ctx);
                  return AnimatedBuilder(
                    animation: tabs,
                    builder: (ctx, _) {
                      final gifts = tabs.index == 1;
                      if (empty && !gifts) return const SizedBox.shrink();
                      return _AddWishButton(
                        gifts: gifts,
                        onTap: () => ctx.push('/wishlist/edit${gifts ? '?category=gift' : ''}').ignore(),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// White pill with two halves; the chosen one is solid violet.
class _TabSwitch extends StatelessWidget {
  const _TabSwitch();

  @override
  Widget build(BuildContext context) {
    final label = context.tt.labelLarge?.copyWith(fontSize: 15, fontWeight: FontWeight.w700);
    return Container(
      height: 52,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(999),
        boxShadow: _isDark(context) ? null : softCardShadow,
      ),
      child: TabBar(
        indicator: BoxDecoration(color: Brand.royal, borderRadius: BorderRadius.circular(999)),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: Colors.white,
        unselectedLabelColor: context.cs.onSurface,
        labelStyle: label,
        unselectedLabelStyle: label,
        overlayColor: const WidgetStatePropertyAll(Colors.transparent),
        splashFactory: NoSplash.splashFactory,
        labelPadding: const EdgeInsets.symmetric(horizontal: 10),
        tabs: [
          _TabLabel(AppIcons.favoriteFilled, context.l10n.wishTogether),
          _TabLabel(AppIcons.cardGiftcard, context.l10n.wishGifts),
        ],
      ),
    );
  }
}

/// Icon and word of a tab; big text shrinks to stay inside it.
class _TabLabel extends StatelessWidget {
  const _TabLabel(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Tab(
    child: FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [AppIcon(icon, size: 18), const SizedBox(width: 6), Text(text)],
      ),
    ),
  );
}

class _Together extends ConsumerStatefulWidget {
  const _Together();

  @override
  ConsumerState<_Together> createState() => _TogetherState();
}

class _TogetherState extends ConsumerState<_Together> {
  WishCategory? _filter;
  bool _showDone = false;

  @override
  Widget build(BuildContext context) {
    final wishes = (ref.watch(wishesProvider).value ?? const <Wish>[]).where((w) => !w.isGift).toList();
    final shown = wishes.where((w) => _filter == null || w.category == _filter).toList();
    final open = shown.where((w) => w.doneAt == null).toList();
    final done = shown.where((w) => w.doneAt != null).toList();
    final categories = WishCategory.values.where((c) => c != WishCategory.gift).toList();
    final mode = ref.watch(pairModeProvider);
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return ListView(
      // Below the last card there's room for the floating button, if it's there.
      padding: EdgeInsets.fromLTRB(0, 8, 0, bottomInset + (wishes.isEmpty ? 24 : 100)),
      children: [
        if (wishes.isNotEmpty) ...[
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _FilterPill(
                  label: context.l10n.commonAll,
                  selected: _filter == null,
                  onTap: () => setState(() => _filter = null),
                ),
                for (final c in categories)
                  _FilterPill(
                    emoji: c.emojiFor(mode),
                    label: context.l10n.content(c.labelFor(mode)),
                    tone: _toneOf(c),
                    selected: _filter == c,
                    onTap: () => setState(() => _filter = c),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: _SummaryCard(
              open: wishes.where((w) => w.doneAt == null).length,
              done: wishes.where((w) => w.doneAt != null).length,
            ),
          ),
        ],
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (wishes.isEmpty)
                const _EmptyTogether()
              else ...[
                _SectionTitle(
                  _filter == null
                      ? context.l10n.wishIdeas
                      : '${_filter!.emoji} ${context.l10n.content(_filter!.label)}',
                  count: open.length,
                ),
                if (open.isEmpty)
                  _NoteCard(
                    emoji: done.isEmpty ? '💭' : '🎉',
                    tone: done.isEmpty ? SoftTone.violet : SoftTone.mint,
                    title: done.isEmpty ? context.l10n.wishNothing : context.l10n.commonAllDoneHere,
                    body: done.isEmpty ? context.l10n.wishAddBelow : context.l10n.wishAllDone,
                  ),
                for (final w in open) _WishCard(wish: w, showCategory: _filter == null),
                if (done.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: _DoneToggle(
                      count: done.length,
                      open: _showDone,
                      onTap: () => setState(() => _showDone = !_showDone),
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (_showDone)
                    for (final w in done) _WishCard(wish: w, showCategory: _filter == null),
                ],
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Gifts extends ConsumerWidget {
  const _Gifts();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(authUidProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final gifts = (ref.watch(wishesProvider).value ?? const <Wish>[]).where((w) => w.isGift).toList();
    final theirs = gifts.where((w) => w.ownerUid != me).toList();
    final mine = gifts.where((w) => w.ownerUid == me).toList();
    return ListView(
      padding: EdgeInsets.fromLTRB(20, 12, 20, MediaQuery.paddingOf(context).bottom + 100),
      children: [
        _SecretCard(name: name),
        _SectionTitle(context.l10n.wishTheirs(name), count: theirs.length),
        if (theirs.isEmpty)
          _NoteCard(emoji: '🤫', tone: SoftTone.pink, title: context.l10n.replyNothing, body: context.l10n.wishHint)
        else
          for (final w in theirs) _WishCard(wish: w, claimable: true),
        _SectionTitle(context.l10n.wishYours, count: mine.length),
        if (mine.isEmpty)
          _NoteCard(
            emoji: '🎁',
            tone: SoftTone.pink,
            title: context.l10n.wishAddLove,
            body: context.l10n.wishOnlyYou(name),
            onTap: () => context.push('/wishlist/edit?category=gift'),
          )
        else
          for (final w in mine) _WishCard(wish: w),
      ],
    );
  }
}

/// Category filter pill: tinted, solid violet when chosen.
class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.emoji,
    this.tone = SoftTone.violet,
  });

  final String label;
  final String? emoji;
  final SoftTone tone;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? Colors.white : context.cs.onSurface;
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: selected ? Brand.royal : tone.fill(context),
          shape: const StadiumBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(emoji == null ? 18 : 13, 0, 16, 0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (emoji != null) ...[
                    Text(emoji!, style: const TextStyle(fontSize: 15, height: 1)),
                    const SizedBox(width: 6),
                  ],
                  Text(label, style: context.tt.labelMedium?.copyWith(fontSize: 14, color: fg)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Pink-to-violet card: how many ideas are waiting and how many you did.
class _SummaryCard extends ConsumerWidget {
  const _SummaryCard({required this.open, required this.done});

  final int open;
  final int done;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final white = Colors.white.withValues(alpha: 0.85);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: _isDark(context)
            ? null
            : const [BoxShadow(color: Color(0x596A3DF0), blurRadius: 30, offset: Offset(0, 16), spreadRadius: -12)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Brand.heroStart, Color(0xFFE45CB0)],
            ),
          ),
          child: Stack(
            children: [
              PositionedDirectional(end: -30, top: -44, child: _Bubble(size: 130, color: white)),
              PositionedDirectional(end: 70, bottom: -56, child: _Bubble(size: 96, color: white)),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 18, 18, 18),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            open == 0 ? context.l10n.wishDreamsDone : context.l10n.wishToTry(open),
                            style: context.tt.headlineSmall?.copyWith(fontSize: 24, color: Colors.white, height: 1.15),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            done == 0
                                ? context.l10n.wishPick
                                : context.l10n.wishDoneSoFar(
                                    context.l10n.digits(done),
                                    ref.watch(pairModeProvider).emoji,
                                  ),
                            style: context.tt.bodySmall?.copyWith(fontSize: 13, color: white, height: 1.35),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 60,
                      height: 60,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.22), shape: BoxShape.circle),
                      child: const Text('🌠', style: TextStyle(fontSize: 30)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
  );
}

/// Pink card on the gifts tab: how secret claiming works, with the mascot.
class _SecretCard extends StatelessWidget {
  const _SecretCard({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: _isDark(context)
            ? null
            : const [BoxShadow(color: Color(0x80FF5C9E), blurRadius: 30, offset: Offset(0, 16), spreadRadius: -14)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: ColoredBox(
          color: const Color(0xFFFF9CCB),
          child: Stack(
            children: [
              PositionedDirectional(
                end: -10,
                bottom: -24,
                child: IgnorePointer(
                  child: Image.asset('assets/together/streak_mascot.png', width: 96, height: 106)
                      .animate(onPlay: loopUnlessStill(context, reverse: true))
                      .moveY(begin: 0, end: -4, duration: 1800.ms, curve: Curves.easeInOut),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(18, 18, 92, 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.wishSecretTitle,
                      style: context.tt.titleLarge?.copyWith(fontSize: 19, color: Brand.ink),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      context.l10n.wishSecretBody(name),
                      style: context.tt.bodyMedium?.copyWith(fontSize: 13, height: 1.45, color: Brand.ink),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Section title (Fredoka 18) with a small count pill.
class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {required this.count});

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 12),
      child: Row(
        children: [
          Flexible(child: Text(title, style: context.tt.titleMedium?.copyWith(fontSize: 18))),
          if (count > 0) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
              decoration: ShapeDecoration(color: SoftTone.violet.fill(context), shape: const StadiumBorder()),
              child: Text(
                context.l10n.digits(count),
                style: context.tt.labelMedium?.copyWith(color: _isDark(context) ? Colors.white : Brand.royal),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// White card with radius 22 and the soft violet lift.
class _WhiteCard extends StatelessWidget {
  const _WhiteCard({required this.child, this.padding = const EdgeInsets.all(14), this.onTap, this.radius = 22});

  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: _isDark(context) ? null : softCardShadow,
      ),
      child: Material(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(radius),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// Small white card with an emoji tile, a bold line and a muted one.
class _NoteCard extends StatelessWidget {
  const _NoteCard({required this.emoji, required this.tone, required this.title, required this.body, this.onTap});

  final String emoji;
  final SoftTone tone;
  final String title;
  final String body;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return _WhiteCard(
      onTap: onTap,
      child: Row(
        children: [
          _EmojiTile(emoji: emoji, tone: tone),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.tt.titleSmall),
                const SizedBox(height: 2),
                Text(body, style: context.tt.bodySmall?.copyWith(height: 1.35, color: context.cc.muted)),
              ],
            ),
          ),
          if (onTap != null) AppIcon(AppIcons.chevronRight, color: context.cc.muted),
        ],
      ),
    );
  }
}

class _EmojiTile extends StatelessWidget {
  const _EmojiTile({required this.emoji, required this.tone, this.size = 46});

  final String emoji;
  final SoftTone tone;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(size * 0.32)),
      child: Text(emoji, style: TextStyle(fontSize: size * 0.48)),
    );
  }
}

/// No shared wishes yet: a big white card with category shortcuts.
class _EmptyTogether extends ConsumerWidget {
  const _EmptyTogether();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = WishCategory.values.where((c) => c != WishCategory.gift).toList();
    final mode = ref.watch(pairModeProvider);
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: _WhiteCard(
        radius: 28,
        padding: const EdgeInsets.fromLTRB(22, 28, 22, 24),
        child: Column(
          children: [
            Container(
              width: 92,
              height: 92,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: SoftTone.violet.fill(context), shape: BoxShape.circle),
              child: const Text('🌠', style: TextStyle(fontSize: 42)),
            ).animate().scale(begin: const Offset(0.8, 0.8), duration: 400.ms, curve: Curves.easeOutBack),
            const SizedBox(height: 18),
            Text(context.l10n.wishDream, style: context.tt.headlineSmall?.copyWith(fontSize: 22)),
            const SizedBox(height: 6),
            Text(
              context.l10n.wishDreamBody(mode == PairMode.friends ? 'hangout' : 'date'),
              textAlign: TextAlign.center,
              style: context.tt.bodyMedium?.copyWith(color: context.cc.muted, height: 1.4),
            ),
            const SizedBox(height: 18),
            PillButton(
              label: context.l10n.wishAdd,
              icon: AppIcons.add,
              height: 52,
              onPressed: () => context.push('/wishlist/edit'),
            ),
            const SizedBox(height: 18),
            Text(
              context.l10n.wishOrStart,
              style: context.tt.labelMedium?.copyWith(fontSize: 13, color: context.cc.muted),
            ),
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 0,
              runSpacing: 8,
              children: [
                for (final c in categories)
                  SizedBox(
                    height: 40,
                    child: _FilterPill(
                      emoji: c.emojiFor(mode),
                      label: context.l10n.content(c.labelFor(mode)),
                      tone: _toneOf(c),
                      selected: false,
                      onTap: () => context.push('/wishlist/edit?category=${c.name}'),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// "Done (n)" mint pill that shows or hides the finished wishes.
class _DoneToggle extends StatelessWidget {
  const _DoneToggle({required this.count, required this.open, required this.onTap});

  final int count;
  final bool open;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = _isDark(context) ? Colors.white : SoftTone.mint.icon;
    return Material(
      color: SoftTone.mint.fill(context),
      shape: const StadiumBorder(),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 10, 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppIcon(AppIcons.checkCircleFilled, size: 18, color: SoftTone.mint.ink(context)),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  context.l10n.wishDoneTogether(context.l10n.digits(count)),
                  style: context.tt.labelLarge?.copyWith(fontSize: 15, color: fg),
                ),
              ),
              const SizedBox(width: 2),
              AnimatedRotation(
                turns: open ? 0.5 : 0,
                duration: 200.ms,
                child: AppIcon(AppIcons.expandMore, size: 20, color: SoftTone.mint.ink(context)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A wish: photo or emoji tile, title, price and note, and tinted action
/// pills (open link, done / got it, or the secret "I'll get this").
class _WishCard extends ConsumerWidget {
  const _WishCard({required this.wish, this.claimable = false, this.showCategory = false});

  final Wish wish;

  /// The partner's gift: show the secret "I'll get this" toggle.
  final bool claimable;

  /// Show the category chip (on the "All" filter).
  final bool showCategory;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final w = wish;
    final claimed = claimable && (ref.watch(wishClaimsProvider).value?.contains(w.id) ?? false);
    final done = w.doneAt != null;
    final tone = _toneOf(w.category);
    final mode = ref.watch(pairModeProvider);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AnimatedOpacity(
        duration: 250.ms,
        opacity: done ? 0.75 : 1,
        child: _WhiteCard(
          onTap: () => context.push('/wishlist/edit?id=${w.id}'),
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: SizedBox(
                  width: 64,
                  height: 64,
                  child: w.photoPath != null
                      ? StoredImage(w.photoPath)
                      : _EmojiTile(emoji: w.category.emojiFor(mode), tone: tone, size: 64),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      w.title,
                      textDirection: writtenDirection(w.title),
                      style: context.tt.titleSmall?.copyWith(
                        fontSize: 15,
                        height: 1.3,
                        decoration: done ? TextDecoration.lineThrough : null,
                        decorationColor: context.cc.muted,
                        color: done ? context.cc.muted : null,
                      ),
                    ),
                    if (w.note.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        w.note,
                        textDirection: writtenDirection(w.note),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.tt.bodySmall?.copyWith(height: 1.35, color: context.cc.muted),
                      ),
                    ],
                    if (showCategory || w.price.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          if (showCategory)
                            _MetaChip(
                              label: '${w.category.emojiFor(mode)} ${context.l10n.content(w.category.labelFor(mode))}',
                              tone: tone,
                            ),
                          if (w.price.isNotEmpty) _MetaChip(icon: AppIcons.sell, label: w.price, tone: SoftTone.yellow),
                        ],
                      ),
                    ],
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (claimable)
                          _ActionPill(
                            icon: claimed ? AppIcons.check : AppIcons.cardGiftcard,
                            label: claimed ? context.l10n.wishClaimed : context.l10n.wishClaim,
                            tone: SoftTone.pink,
                            solid: claimed ? _giftPink : null,
                            onTap: () async {
                              hapticSoft();
                              await runAction(
                                context,
                                () => ref.read(backendProvider).claimWish(w.id, claim: !claimed),
                              );
                            },
                          )
                        else
                          _ActionPill(
                            icon: done ? AppIcons.checkCircleFilled : AppIcons.check,
                            label: done
                                ? (w.isGift ? context.l10n.wishGot : context.l10n.wishDone)
                                : (w.isGift ? context.l10n.wishIGot : context.l10n.wishWeDid),
                            tone: SoftTone.mint,
                            solid: done ? SoftTone.mint.icon : null,
                            onTap: () async {
                              hapticSoft();
                              await runAction(context, () => ref.read(backendProvider).setWishDone(w.id, done: !done));
                            },
                          ),
                        if (w.url.isNotEmpty)
                          _ActionPill(
                            icon: AppIcons.openInNew,
                            label: context.l10n.commonOpenLink,
                            tone: SoftTone.violet,
                            onTap: () => _openLink(w.url),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Small tinted chip (category, price).
class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.label, required this.tone, this.icon});

  final String label;
  final SoftTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final fg = _isDark(context) ? Colors.white : tone.icon;
    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(icon == null ? 8 : 6, 3, 8, 3),
      decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[AppIcon(icon, size: 13, color: fg, twoTone: true), const SizedBox(width: 3)],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.tt.labelSmall?.copyWith(color: fg),
            ),
          ),
        ],
      ),
    );
  }
}

/// Tinted pill button on a wish card; [solid] fills it when it's on.
class _ActionPill extends StatelessWidget {
  const _ActionPill({required this.icon, required this.label, required this.tone, required this.onTap, this.solid});

  final IconData icon;
  final String label;
  final SoftTone tone;
  final Color? solid;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final on = solid != null;
    final fg = on ? Colors.white : (_isDark(context) ? Colors.white : tone.icon);
    return Semantics(
      button: true,
      selected: on,
      child: Material(
        color: solid ?? tone.fill(context),
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(10, 7, 13, 7),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppIcon(icon, size: 16, color: fg),
                const SizedBox(width: 5),
                Flexible(
                  child: Text(label, style: context.tt.labelMedium?.copyWith(fontSize: 13, color: fg)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Floating "Add a wish" pill: violet on Together, pink on Gifts.
class _AddWishButton extends StatelessWidget {
  const _AddWishButton({required this.gifts, required this.onTap});

  final bool gifts;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = gifts ? _giftPink : Brand.royal;
    return AnimatedContainer(
      duration: 200.ms,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        boxShadow: _isDark(context)
            ? null
            : [
                BoxShadow(
                  color: color.withValues(alpha: 0.5),
                  blurRadius: 28,
                  offset: const Offset(0, 14),
                  spreadRadius: -10,
                ),
              ],
      ),
      child: Material(
        color: color,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 54,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 22, 0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppIcon(gifts ? AppIcons.cardGiftcard : AppIcons.add, size: 20, color: Colors.white),
                  const SizedBox(width: 8),
                  Text(
                    gifts ? context.l10n.wishAddGift : context.l10n.wishAdd,
                    style: context.tt.labelLarge?.copyWith(fontSize: 15, color: Colors.white),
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

/// Add or edit a wish.
class WishEditScreen extends ConsumerStatefulWidget {
  const WishEditScreen({super.key, this.wishId, this.category});

  final String? wishId;
  final WishCategory? category;

  @override
  ConsumerState<WishEditScreen> createState() => _WishEditScreenState();
}

class _WishEditScreenState extends ConsumerState<WishEditScreen> {
  final _title = TextEditingController();
  final _note = TextEditingController();
  final _url = TextEditingController();
  final _price = TextEditingController();
  WishCategory _category = WishCategory.date;
  String? _storedPhoto;
  String? _newPhoto;
  bool _removePhoto = false;
  Wish? _existing;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _existing = (ref.read(wishesProvider).value ?? const <Wish>[]).where((w) => w.id == widget.wishId).firstOrNull;
    final e = _existing;
    if (e != null) {
      _title.text = e.title;
      _note.text = e.note;
      _url.text = e.url;
      _price.text = e.price;
      _category = e.category;
      _storedPhoto = e.photoPath;
    } else {
      _category = widget.category ?? WishCategory.date;
    }
    _initial = _snapshot;
  }

  /// What's on the form, to tell whether anything changed since it opened.
  String get _snapshot => [
    _title.text.trim(),
    _note.text.trim(),
    _url.text.trim(),
    _price.text.trim(),
    _category,
    _newPhoto,
    _removePhoto,
  ].join('|');
  late final String _initial;
  bool get _dirty => !_busy && _snapshot != _initial;

  @override
  void dispose() {
    _title.dispose();
    _note.dispose();
    _url.dispose();
    _price.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _busy = true);
    final backend = ref.read(backendProvider);
    final e = _existing;
    final ok = await runAction(context, () async {
      var photo = _removePhoto ? null : _storedPhoto;
      if (_newPhoto != null) photo = await backend.uploadPhoto(_newPhoto!);
      await backend.saveWish(
        Wish(
          id: e?.id ?? '',
          title: _title.text,
          category: _category,
          note: _note.text,
          url: _url.text,
          price: _price.text,
          photoPath: photo,
          ownerUid: e?.ownerUid,
          createdBy: e?.createdBy ?? '',
        ),
      );
    });
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) context.pop();
  }

  Future<void> _delete(Wish e) async {
    final yes = await confirm(
      context,
      title: context.l10n.wishDeleteTitle,
      body: context.l10n.commonRemovedBoth,
      ok: context.l10n.chatDelete,
      destructive: true,
    );
    if (!yes || !mounted) return;
    final ok = await runAction(context, () => ref.read(backendProvider).deleteWish(e.id));
    if (ok && mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(authUidProvider).value;
    final e = _existing;
    // A gift wish belongs to whoever wants it; only they edit it.
    final readOnly = e != null && e.isGift && e.ownerUid != me;
    // Switching a saved wish between gift and shared would change its owner.
    final categories = e == null
        ? WishCategory.values
        : WishCategory.values.where((c) => (c == WishCategory.gift) == e.isGift);
    final gift = _category == WishCategory.gift;

    return DiscardGuard(
      isDirty: () => _dirty,
      what: DiscardWhat.changes,
      child: Scaffold(
        body: Column(
          children: [
            PlainPageHeader(
              title: e == null
                  ? (gift ? context.l10n.wishNewGift : context.l10n.wishNew)
                  : (readOnly ? context.l10n.wishGiftIdea : context.l10n.wishEdit),
              titleSize: 22,
              actions: [
                if (e != null && !readOnly)
                  CircleIconButton(icon: AppIcons.delete, tooltip: context.l10n.chatDelete, onTap: () => _delete(e)),
              ],
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.fromLTRB(20, 8, 20, MediaQuery.paddingOf(context).bottom + 34),
                children: readOnly ? _readOnly(e) : _form(categories, ref.watch(pairModeProvider), gift),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// The partner's gift wish: a photo, the title, price and note, and the
  /// link.
  List<Widget> _readOnly(Wish e) => [
    if (e.photoPath != null) ...[
      _PhotoFrame(
        child: AspectRatio(aspectRatio: 4 / 3, child: StoredImage(e.photoPath)),
      ),
      const SizedBox(height: 16),
    ],
    _WhiteCard(
      radius: 26,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const _EmojiTile(emoji: '🎁', tone: SoftTone.pink),
              const SizedBox(width: 13),
              Expanded(
                child: Text(
                  e.title,
                  textDirection: writtenDirection(e.title),
                  style: context.tt.headlineSmall?.copyWith(fontSize: 21),
                ),
              ),
            ],
          ),
          if (e.price.isNotEmpty) ...[
            const SizedBox(height: 12),
            _MetaChip(icon: AppIcons.sell, label: e.price, tone: SoftTone.yellow),
          ],
          if (e.note.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              e.note,
              textDirection: writtenDirection(e.note),
              style: context.tt.bodyLarge?.copyWith(fontSize: 15, height: 1.5),
            ),
          ],
        ],
      ),
    ),
    if (e.url.isNotEmpty) ...[
      const SizedBox(height: 16),
      PillButton(
        label: context.l10n.commonOpenLink,
        icon: AppIcons.openInNew,
        height: 52,
        glow: false,
        color: SoftTone.violet.fill(context),
        foreground: _isDark(context) ? Colors.white : Brand.royal,
        onPressed: () => _openLink(e.url),
      ),
    ],
  ];

  List<Widget> _form(Iterable<WishCategory> categories, PairMode mode, bool gift) => [
    Text(context.l10n.wishKind, style: context.tt.titleSmall),
    const SizedBox(height: 10),
    Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final c in categories)
          _KindChip(
            emoji: c.emojiFor(mode),
            label: c == WishCategory.gift ? context.l10n.wishGiftForMe : context.l10n.content(c.labelFor(mode)),
            tone: _toneOf(c),
            selected: _category == c,
            onTap: () => setState(() => _category = c),
          ),
      ],
    ),
    if (gift) ...[
      const SizedBox(height: 12),
      _NoteCard(
        emoji: '🤫',
        tone: SoftTone.pink,
        title: context.l10n.wishOnlyYouTitle,
        body: context.l10n.wishCanSay(context.l10n.partnerName(ref.watch(partnerNameProvider))),
      ),
    ],
    const SizedBox(height: 18),
    _SoftField(
      controller: _title,
      hint: switch (_category) {
        WishCategory.gift => context.l10n.wishWhatGift,
        WishCategory.restaurant => context.l10n.wishWhichRestaurant,
        WishCategory.travel => context.l10n.wishWhereTo,
        WishCategory.date => context.l10n.content(_category.labelFor(mode)),
        _ => context.l10n.wishWhatIsIt,
      },
      max: Wish.maxTitle,
      radius: 27,
      onChanged: () => setState(() {}),
    ),
    const SizedBox(height: 8),
    _SoftField(
      controller: _note,
      hint: context.l10n.wishNotes,
      max: Wish.maxNote,
      radius: 22,
      minLines: 2,
      maxLines: 5,
    ),
    const SizedBox(height: 8),
    _SoftField(
      controller: _url,
      hint: context.l10n.wishLink,
      icon: AppIcons.link,
      max: Wish.maxUrl,
      radius: 27,
      keyboard: TextInputType.url,
      capitalize: false,
    ),
    const SizedBox(height: 8),
    _SoftField(controller: _price, hint: context.l10n.wishPrice, icon: AppIcons.sell, max: Wish.maxPrice, radius: 27),
    const SizedBox(height: 10),
    if (_newPhoto != null || _storedPhoto == null || _removePhoto)
      PhotoField(path: _newPhoto, onChanged: (p) => setState(() => _newPhoto = p))
    else
      _PhotoFrame(
        child: Stack(
          children: [
            AspectRatio(aspectRatio: 4 / 3, child: StoredImage(_storedPhoto)),
            PositionedDirectional(
              top: 8,
              end: 8,
              child: CircleIconButton(
                icon: AppIcons.close,
                tooltip: context.l10n.sendRemovePhoto,
                onTap: () => setState(() => _removePhoto = true),
              ),
            ),
          ],
        ),
      ),
    const SizedBox(height: 18),
    PillButton(
      label: _existing == null ? context.l10n.wishAddTo : context.l10n.chatSave,
      icon: _existing == null ? (gift ? AppIcons.cardGiftcard : AppIcons.autoAwesomeFilled) : null,
      color: gift ? _giftPink : Brand.royal,
      loading: _busy,
      onPressed: _title.text.trim().isEmpty ? null : _save,
    ),
  ];
}

/// White frame with radius 26 around a photo.
class _PhotoFrame extends StatelessWidget {
  const _PhotoFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(26),
        boxShadow: _isDark(context) ? null : softCardShadow,
      ),
      child: ClipRRect(borderRadius: BorderRadius.circular(20), child: child),
    );
  }
}

/// Tinted category pill on the form; the chosen one gets a ring in its tone.
class _KindChip extends StatelessWidget {
  const _KindChip({
    required this.emoji,
    required this.label,
    required this.tone,
    required this.selected,
    required this.onTap,
  });

  final String emoji;
  final String label;
  final SoftTone tone;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: tone.fill(context),
        shape: StadiumBorder(side: BorderSide(color: selected ? tone.icon : Colors.transparent, width: 1.8)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 42),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 15, 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 15, height: 1)),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      label,
                      style: context.tt.labelMedium?.copyWith(fontSize: 13, color: context.cs.onSurface),
                    ),
                  ),
                  if (selected) ...[
                    const SizedBox(width: 6),
                    AppIcon(AppIcons.checkCircleFilled, size: 16, color: tone.ink(context)),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// White rounded field with a soft lift and a counter under it (same as
/// the timeline form), with an optional leading icon.
class _SoftField extends StatelessWidget {
  const _SoftField({
    required this.controller,
    required this.hint,
    required this.max,
    required this.radius,
    this.icon,
    this.minLines = 1,
    this.maxLines = 1,
    this.keyboard,
    this.capitalize = true,
    this.onChanged,
  });

  final TextEditingController controller;
  final String hint;
  final int max;
  final double radius;
  final IconData? icon;
  final int minLines;
  final int maxLines;
  final TextInputType? keyboard;
  final bool capitalize;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    final dark = _isDark(context);
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(radius), borderSide: BorderSide.none);
    final muted = dark ? context.cc.muted : Brand.grey700;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            boxShadow: dark ? null : softCardShadow,
          ),
          child: TextField(
            controller: controller,
            maxLength: max,
            minLines: minLines,
            maxLines: maxLines,
            keyboardType: keyboard,
            onChanged: onChanged == null ? null : (_) => onChanged!(),
            textCapitalization: capitalize ? TextCapitalization.sentences : TextCapitalization.none,
            style: context.tt.bodyLarge?.copyWith(fontSize: 15),
            decoration: InputDecoration(
              hintText: hint,
              hintMaxLines: 3,
              hintStyle: context.tt.bodyLarge?.copyWith(fontSize: 15, color: muted),
              prefixIcon: icon == null
                  ? null
                  : Padding(
                      padding: const EdgeInsetsDirectional.only(start: 14, end: 8),
                      child: AppIcon(icon, size: 20, color: dark ? Colors.white70 : Brand.royal),
                    ),
              prefixIconConstraints: const BoxConstraints(minWidth: 40, minHeight: 24),
              filled: true,
              fillColor: context.cc.card,
              counterText: '',
              contentPadding: maxLines == 1
                  ? EdgeInsetsDirectional.fromSTEB(icon == null ? 16 : 0, 16, 16, 16)
                  : const EdgeInsets.fromLTRB(14, 19, 14, 19),
              border: border,
              enabledBorder: border,
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(radius),
                borderSide: BorderSide(color: context.cs.primary, width: 1.6),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(top: 6, end: 7),
          child: ValueListenableBuilder(
            valueListenable: controller,
            builder: (context, value, _) => Text(
              '${context.l10n.digits(value.text.characters.length)}/${context.l10n.digits(max)}',
              textAlign: TextAlign.end,
              style: context.tt.labelSmall?.copyWith(color: muted),
            ),
          ),
        ),
      ],
    );
  }
}
