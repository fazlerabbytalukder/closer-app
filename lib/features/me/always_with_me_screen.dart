import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/always_with_me.dart';
import 'package:closer_app/core/services/widget_bridge.dart';
import 'package:closer_app/core/services/widget_contract.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/me/widget_previews.dart';
import 'package:closer_app/features/me/widget_size_previews.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Settings + preview for the "Always with me" home-screen widget: a memory
/// photo of the day, a romantic line, and the time since you last met.
class AlwaysWithMeScreen extends ConsumerWidget {
  const AlwaysWithMeScreen({super.key});

  Future<void> _pickLastMet(BuildContext context, WidgetRef ref, DateTime? current) async {
    final now = DateTime.now();
    final initial = current ?? now;
    final day = await showDatePicker(
      context: context,
      initialDate: initial.isAfter(now) ? now : initial,
      firstDate: DateTime(now.year - 10),
      lastDate: now,
      helpText: 'When did you last see each other?',
    );
    if (day == null || !context.mounted) return;
    final time = await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(initial));
    if (!context.mounted) return;
    var when = DateTime(day.year, day.month, day.day, time?.hour ?? 12, time?.minute ?? 0);
    if (when.isAfter(now)) when = now;
    final ok = await runAction(context, () => ref.read(backendProvider).setLastMet(when));
    if (ok && context.mounted) showToast(context, 'Saved ${ref.read(pairModeProvider).emoji}');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pair = ref.watch(pairProvider).value;
    final name = ref.watch(partnerNameProvider);
    final lastMet = pair?.lastMetAt;
    final mode = ref.watch(pairModeProvider);
    final now = DateTime.now();

    final dark = Theme.of(context).brightness == Brightness.dark;
    final muted = dark ? context.cc.muted : Brand.grey700;
    // Figma "always with me screen": the live widget preview in a lavender
    // frame with a white ring, a "when did you last meet" card with a pink
    // and a lavender pill, a "what it shows" card and a violet pill.
    return Scaffold(
      body: Column(
        children: [
          const PlainPageHeader(title: 'Always with me', titleSize: 22),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(20, 8, 20, MediaQuery.paddingOf(context).bottom + 30),
              children: [
                _PreviewFrame(child: AlwaysWidgetPreview(themeId: ref.watch(myWidgetThemeProvider))),
                const SizedBox(height: 14),
                _WhiteCard(
                  padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
                  children: [
                    Text(
                      AlwaysWithMe.sinceLabel(lastMet, now, mode: mode),
                      style: context.tt.headlineSmall?.copyWith(fontSize: 21),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      lastMet == null
                          ? 'Tell Duosy when you last saw $name and the widget counts the time for you.'
                          : 'Last met ${dateAndTime('EEEE d MMMM', lastMet)}',
                      style: context.tt.bodySmall?.copyWith(fontSize: 13, height: 1.35, color: muted),
                    ),
                    const SizedBox(height: 14),
                    PillButton(
                      label: 'We’re together right now ${mode == PairMode.friends ? mode.emoji : '💗'}',
                      height: 54,
                      color: _togetherPink,
                      onPressed: () async {
                        hapticMedium();
                        final ok = await runAction(context, () => ref.read(backendProvider).setLastMet(DateTime.now()));
                        if (ok && context.mounted) showToast(context, 'Enjoy every minute ${mode.emoji}');
                      },
                    ),
                    const SizedBox(height: 12),
                    PillButton(
                      label: 'Pick when we last met',
                      icon: AppIcons.calendarToday,
                      height: 52,
                      glow: false,
                      color: SoftTone.violet.fill(context),
                      foreground: dark ? Colors.white : Brand.royal,
                      onPressed: () => _pickLastMet(context, ref, lastMet),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                _WhiteCard(
                  padding: const EdgeInsets.fromLTRB(18, 20, 18, 4),
                  children: [
                    Text('What it shows', style: context.tt.titleMedium?.copyWith(fontSize: 18)),
                    const SizedBox(height: 14),
                    const _Bullet(
                      AppIcons.photoCamera,
                      SoftTone.pink,
                      'A different memory photo every day, from what you two saved',
                    ),
                    _Bullet(
                      AppIcons.mail,
                      SoftTone.violet,
                      'A sweet line of the day, or $name’s latest one-tap message',
                    ),
                    const _Bullet(AppIcons.timer, SoftTone.mint, 'How long since you last saw each other'),
                  ],
                ),
                const SizedBox(height: 15),
                PillButton(
                  label: 'Add to home screen',
                  icon: AppIcons.smartphoneFilled,
                  onPressed: () async {
                    if (await WidgetBridge.canPin()) {
                      await WidgetBridge.requestPin(WidgetReceivers.alwaysWithMe);
                    } else if (context.mounted) {
                      showToast(context, 'Long-press your home screen → Widgets → Duosy → Always with me');
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

const _togetherPink = Color(0xFFD6246E);

/// Lavender-to-pink frame with a white ring around the widget preview
/// (Figma: 350 × 184, radius 34, 17px inset, violet glow).
class _PreviewFrame extends StatelessWidget {
  const _PreviewFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(34),
        border: Border.all(color: dark ? Colors.white24 : Colors.white, width: 3),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: dark
              ? [const Color(0xFF2A2659), const Color(0xFF3A2250)]
              : [const Color(0xFFD9CCFF), const Color(0xFFF3C6E6)],
        ),
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x4D6A3DF0), blurRadius: 34, offset: Offset(0, 18), spreadRadius: -16)],
      ),
      child: child,
    );
  }
}

/// White card with radius 30 and the soft violet lift.
class _WhiteCard extends StatelessWidget {
  const _WhiteCard({required this.padding, required this.children});

  final EdgeInsets padding;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(30),
        boxShadow: dark ? null : softCardShadow,
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
    );
  }
}

/// "What it shows" row: tinted 38px icon tile and a bold line.
class _Bullet extends StatelessWidget {
  const _Bullet(this.icon, this.tone, this.text);

  final IconData icon;
  final SoftTone tone;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(13)),
            child: AppIcon(icon, size: 18, color: tone.ink(context), twoTone: true),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: context.tt.labelMedium?.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                height: 1.35,
                color: context.cs.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Flutter preview of the medium "Always with me" widget (same content and
/// layout rules as AlwaysWithMeWidget.kt).
class AlwaysWidgetPreview extends ConsumerStatefulWidget {
  const AlwaysWidgetPreview({required this.themeId, super.key, this.size = WidgetSize.medium});

  final String themeId;
  final WidgetSize size;

  @override
  ConsumerState<AlwaysWidgetPreview> createState() => _AlwaysWidgetPreviewState();
}

class _AlwaysWidgetPreviewState extends ConsumerState<AlwaysWidgetPreview> {
  // Keeps "x h ago" fresh while the screen is open.
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(const Duration(minutes: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = paletteFor(widget.themeId, WidgetTile.always);
    final me = ref.watch(authUidProvider).value;
    final pair = ref.watch(pairProvider).value;
    final name = ref.watch(partnerNameProvider);
    ref.watch(deepItemsProvider);
    final items = ref.watch(itemsProvider).value ?? const <Item>[];
    final tap = ref.watch(latestTapProvider).value;
    final now = DateTime.now();
    final partnerUid = me == null ? '' : pair?.partnerOf(me) ?? '';
    final memory = AlwaysWithMe.memoryOfTheDay(items, partnerUid: partnerUid, now: now);
    final image = ref.watch(imageUrlProvider(memory?.thumbPath)).value;
    final mode = pair?.mode ?? PairMode.couple;
    final message = AlwaysWithMe.message(
      mode: mode,
      now: now,
      partnerName: name,
      partnerTap: tap != null && tap.senderId == partnerUid ? tap : null,
    );

    final since = AlwaysWithMe.sinceLabel(pair?.lastMetAt, now, mode: mode);
    if (widget.size == WidgetSize.small) return _small(p, mode, image, since);
    if (widget.size == WidgetSize.large) return _large(p, mode, image, since, message);
    return WidgetPreviewBox(
      size: WidgetPreviewBox.medium,
      child: WidgetFrame(
        palette: p,
        padding: 9,
        child: Row(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: WidgetPhoto(palette: p, url: memory == null ? null : image, placeholder: mode.emoji, radius: 18),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(0, 4, 4, 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WidgetChip('${mode.emoji} Always with me', palette: p),
                    const SizedBox(height: 6),
                    Expanded(
                      child: Text(
                        '“$message”',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(color: p.text, fontWeight: FontWeight.w700, fontSize: 16, height: 1.2),
                      ),
                    ),
                    WidgetSinceText(since, strong: p.text, soft: p.muted, fontSize: 12, maxLines: 1),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// "Saw each other 3 h ago" over the memory.
  Widget _onPhoto(String? image, WidgetPalette p, String since, {required double size, Widget? chip}) => Stack(
    fit: StackFit.expand,
    children: [
      WidgetPhoto(palette: p, url: image),
      Positioned(
        left: 0,
        right: 0,
        bottom: 0,
        child: Container(
          padding: const EdgeInsets.fromLTRB(12, 24, 12, 11),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0x00000000), Color(0x8C000000), Color(0xCC000000)],
            ),
          ),
          child: WidgetSinceText(
            since,
            strong: Colors.white,
            soft: const Color(0xD9FFFFFF),
            fontSize: size,
            maxLines: 2,
          ),
        ),
      ),
      if (chip != null) Positioned(left: 8, top: 8, child: chip),
    ],
  );

  Widget _small(WidgetPalette p, PairMode mode, String? image, String since) => WidgetPreviewBox(
    child: WidgetFrame(
      palette: p,
      padding: image == null ? 11 : 0,
      child: image != null
          ? _onPhoto(image, p, since, size: 13)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetBadge(mode.emoji, palette: p),
                const Spacer(),
                WidgetSinceText(since, strong: p.text, soft: p.muted, fontSize: 17),
              ],
            ),
    ),
  );

  Widget _large(WidgetPalette p, PairMode mode, String? image, String since, String message) {
    final chip = WidgetChip('${mode.emoji} Always with me', palette: p);
    return WidgetPreviewBox(
      size: WidgetPreviewBox.large,
      child: WidgetFrame(
        palette: p,
        padding: 9,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: image != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: _onPhoto(image, p, since, size: 15, chip: chip),
                    )
                  : Stack(
                      children: [
                        Center(child: WidgetBadge(mode.emoji, palette: p, size: 84)),
                        Positioned(left: 8, top: 8, child: chip),
                      ],
                    ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                '“$message”',
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: p.text, fontWeight: FontWeight.w700, fontSize: 17, height: 1.2),
              ),
            ),
            if (image == null) ...[
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: WidgetSinceText(since, strong: p.text, soft: p.muted, fontSize: 13, maxLines: 1),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
