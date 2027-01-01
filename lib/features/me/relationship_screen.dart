import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/widget_bridge.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Settings → Relationship: type (couple / best friends), what you call
/// each other, a nickname, and the "together since" date.
class RelationshipScreen extends ConsumerStatefulWidget {
  const RelationshipScreen({super.key});

  @override
  ConsumerState<RelationshipScreen> createState() => _RelationshipScreenState();
}

class _RelationshipScreenState extends ConsumerState<RelationshipScreen> {
  final _nick = TextEditingController();
  bool _nickLoaded = false;

  @override
  void dispose() {
    _nick.dispose();
    super.dispose();
  }

  Future<void> _update({
    PairMode? mode,
    DateTime? anniversary,
    bool clearAnniversary = false,
    String? label,
    String? nickname,
    String? done,
  }) async {
    final ok = await runAction(
      context,
      () => ref
          .read(backendProvider)
          .updateRelationship(
            mode: mode,
            anniversary: anniversary,
            clearAnniversary: clearAnniversary,
            label: label,
            nickname: nickname,
          ),
    );
    if (ok && done != null && mounted) {
      hapticSoft();
      showToast(context, done);
    }
  }

  Future<void> _changeMode(Pair pair, PairMode mode, String partnerName) async {
    if (mode == pair.mode) return;
    final toCouple = mode == PairMode.couple;
    final l10n = context.l10n;
    final yes = await confirm(
      context,
      title: toCouple ? context.l10n.relToCouple : context.l10n.relToFriends,
      body: context.l10n.relSwitchBody(partnerName),
      ok: context.l10n.relSwitch,
    );
    if (!yes) return;
    await _update(mode: mode, done: toCouple ? l10n.relNowCouple : l10n.relNowFriends);
  }

  Future<void> _pickDate(Pair pair) async {
    final l10n = context.l10n;
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: pair.anniversary ?? pair.pairedAt,
      firstDate: DateTime(1950),
      lastDate: now,
      helpText: pair.mode == PairMode.couple ? context.l10n.relTogetherSince : context.l10n.relFriendsSince,
    );
    if (d != null) await _update(anniversary: d, done: l10n.relDateSaved);
  }

  Future<void> _addAnniversaryCountdown(Pair pair) async {
    final a = pair.anniversary;
    if (a == null) return;
    final couple = pair.mode == PairMode.couple;
    final ok = await runAction(
      context,
      () => ref
          .read(backendProvider)
          .saveCountdown(
            Countdown(
              id: '',
              title: couple ? context.l10n.relAnniversary : context.l10n.relFriendiversary,
              date: a,
              emoji: couple ? '💑' : '👯',
              repeatsYearly: true,
              createdBy: '',
            ),
          ),
    );
    if (ok && mounted) showToast(context, context.l10n.relAdded);
  }

  @override
  Widget build(BuildContext context) {
    final pair = ref.watch(pairProvider).value;
    final me = ref.watch(meProvider).value;
    final partner = ref.watch(partnerProvider).value;
    final myLabel = ref.watch(myLabelForPartnerProvider);
    final theirLabel = ref.watch(partnerLabelForMeProvider);
    if (pair == null || me == null) {
      return HeaderPage(title: context.l10n.relTitle, body: const SkeletonPage());
    }
    final realName = (partner?.displayName.isNotEmpty ?? false) ? partner!.displayName : context.l10n.unknownPartner;
    final nick = pair.nicknames[me.uid] ?? '';
    if (!_nickLoaded) {
      _nick.text = nick;
      _nickLoaded = true;
    }
    final couple = pair.mode == PairMode.couple;
    final days = pair.daysTogether(DateTime.now());
    final countdowns = ref.watch(countdownsProvider).value ?? const <Countdown>[];
    final hasAnnivCountdown = countdowns.any(
      (c) =>
          c.repeatsYearly &&
          pair.anniversary != null &&
          c.date.month == pair.anniversary!.month &&
          c.date.day == pair.anniversary!.day,
    );

    final shownName = nick.isNotEmpty ? nick : realName;
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: ClockFade(
        child: ListView(
          padding: const EdgeInsets.only(bottom: Space.xl),
          children: [
            // ------------------------------------------------------ header
            VioletPageHeader(
              title: context.l10n.relTitle,
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 18),
                decoration: BoxDecoration(
                  color: context.cc.card,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: dark ? null : softCardShadow,
                ),
                child: Column(
                  children: [
                    AvatarPair(
                      me: me.displayName,
                      partner: realName,
                      mePhoto: me.photoUrl,
                      partnerPhoto: partner?.photoUrl,
                      size: 56,
                      ring: context.cc.card,
                    ),
                    const SizedBox(height: 12),
                    Text(context.l10n.relYouAnd(shownName), style: context.tt.titleLarge?.copyWith(fontSize: 24)),
                    const SizedBox(height: 4),
                    // The icon is part of the line: it stays by the first word when
                    // the line wraps.
                    Text.rich(
                      TextSpan(
                        children: [
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Padding(
                              padding: const EdgeInsetsDirectional.only(end: 4),
                              child: AppIcon(
                                couple ? AppIcons.favorite : AppIcons.people,
                                size: 14,
                                color: context.cc.muted,
                              ),
                            ),
                          ),
                          TextSpan(
                            text: [
                              if (myLabel != null)
                                myLabel.titleIn(context.l10n)
                              else if (couple)
                                context.l10n.relCouple
                              else
                                context.l10n.relBestFriends,
                              if (days == 0)
                                context.l10n.relSinceToday(couple ? 'couple' : 'friends')
                              else if (days != null)
                                context.l10n.relForDays(couple ? 'couple' : 'friends', days)
                              else
                                context.l10n.relConnected(context.l10n.date('d MMM yyyy').format(pair.pairedAt)),
                            ].join(' · '),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                      style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ------------------------------------------------- type
                  PageSectionTitle(context.l10n.relType),
                  Row(
                    children: [
                      Expanded(
                        child: _TypeTile(
                          icon: AppIcons.favorite,
                          tone: SoftTone.violet,
                          title: context.l10n.relCouple,
                          selected: couple,
                          onTap: () => _changeMode(pair, PairMode.couple, realName),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _TypeTile(
                          icon: AppIcons.people,
                          tone: SoftTone.mint,
                          title: context.l10n.relBestFriends,
                          selected: !couple,
                          onTap: () => _changeMode(pair, PairMode.friends, realName),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: Space.s),
                  _Hint(context.l10n.relShared(realName)),

                  // ------------------------------------------------- labels
                  PageSectionTitle(context.l10n.relIsMy(realName)),
                  _LabelChips(
                    mode: pair.mode,
                    selected: myLabel?.id,
                    onSelected: (id) {
                      if (id != myLabel?.id) unawaited(_update(label: id, done: context.l10n.chatSaved));
                    },
                  ),
                  const SizedBox(height: Space.s),
                  _Hint(
                    theirLabel == null
                        ? context.l10n.relNotPicked(realName)
                        : context.l10n.relCallsYou(
                            realName,
                            context.l10n.inside(theirLabel.titleIn(context.l10n)),
                            theirLabel.emoji,
                          ),
                  ),

                  // ----------------------------------------------- nickname
                  PageSectionTitle(context.l10n.relNickname),
                  TextField(
                    controller: _nick,
                    maxLength: 24,
                    textCapitalization: TextCapitalization.words,
                    decoration: softFieldDecoration(
                      context,
                      hint: context.l10n.relTheirNick,
                      max: 24,
                      length: _nick.text.length,
                      clear: nick.isEmpty
                          ? null
                          : IconButton(
                              tooltip: context.l10n.relRemoveNick,
                              icon: const AppIcon(AppIcons.close),
                              onPressed: () {
                                _nick.clear();
                                unawaited(_update(nickname: '', done: context.l10n.relNickRemoved));
                              },
                            ),
                    ),
                    onChanged: (_) => setState(() {}),
                    onSubmitted: (v) => _update(nickname: v, done: context.l10n.relNickSaved),
                  ),
                  if (_nick.text.trim() != nick)
                    Padding(
                      padding: const EdgeInsets.only(top: Space.s),
                      child: Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: FilledButton(
                          onPressed: () {
                            FocusScope.of(context).unfocus();
                            unawaited(_update(nickname: _nick.text, done: context.l10n.relNickSaved));
                          },
                          child: Text(context.l10n.relSaveNick),
                        ),
                      ),
                    ),
                  const SizedBox(height: Space.s),
                  _Hint(context.l10n.relOnlyYou),

                  // ------------------------------------------- anniversary
                  PageSectionTitle(couple ? context.l10n.relTogetherSince : context.l10n.relFriendsSince),
                  _ToneCard(
                    tone: SoftTone.mint,
                    onTap: () => _pickDate(pair),
                    child: Row(
                      children: [
                        const IconTile(icon: AppIcons.favorite, tone: SoftTone.mint),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            pair.anniversary == null
                                ? context.l10n.relAddDate
                                : context.l10n.date('EEEE d MMMM yyyy').format(pair.anniversary!),
                            style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                        if (pair.anniversary != null)
                          IconButton(
                            tooltip: context.l10n.relRemoveDate,
                            icon: const AppIcon(AppIcons.close),
                            onPressed: () => _update(clearAnniversary: true, done: context.l10n.relDateRemoved),
                          )
                        else
                          const Padding(
                            padding: EdgeInsetsDirectional.only(end: 4),
                            child: AppIcon(AppIcons.calendarToday, size: 20),
                          ),
                      ],
                    ),
                  ),
                  if (pair.anniversary != null && !hasAnnivCountdown) ...[
                    const SizedBox(height: Space.s),
                    CloserButton(
                      label: couple ? context.l10n.relCountAnn : context.l10n.relCountFr,
                      icon: AppIcons.eventRepeat,
                      kind: CloserButtonKind.secondary,
                      onPressed: () => _addAnniversaryCountdown(pair),
                    ),
                  ],
                  const SizedBox(height: Space.s),
                  _Hint(context.l10n.relConnectedOn(context.l10n.date('d MMMM yyyy').format(pair.pairedAt))),

                  // ---------------------------------------------- unpair
                  PageSectionTitle(context.l10n.relConnection),
                  _ToneCard(
                    tone: SoftTone.red,
                    onTap: () async {
                      final yes = await confirm(
                        context,
                        title: context.l10n.relUnpairQ(realName),
                        body: context.l10n.relUnpairBody(realName),
                        ok: context.l10n.relUnpair,
                        destructive: true,
                      );
                      if (!yes || !context.mounted) return;
                      final ok = await runAction(context, ref.read(backendProvider).unpair);
                      if (ok) await WidgetBridge.clear();
                    },
                    child: Row(
                      children: [
                        const IconTile(icon: AppIcons.linkOff, tone: SoftTone.red),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.l10n.relUnpairFrom(realName),
                                style: context.tt.titleSmall?.copyWith(
                                  color: SoftTone.red.icon,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                context.l10n.relUnpairWhat,
                                style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Muted helper line under a section.
class _Hint extends StatelessWidget {
  const _Hint(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(text, style: context.tt.bodySmall?.copyWith(color: context.cc.muted));
  }
}

/// Tinted rounded card (Figma: mint "Together since", pink "Unpair").
class _ToneCard extends StatelessWidget {
  const _ToneCard({required this.tone, required this.child, this.onTap});

  final SoftTone tone;
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: tone.fill(context),
      borderRadius: BorderRadius.circular(Radii.card),
      child: InkWell(
        borderRadius: BorderRadius.circular(Radii.card),
        onTap: onTap,
        child: Padding(padding: const EdgeInsets.all(14), child: child),
      ),
    );
  }
}

/// "Sam is my…" labels as tinted pills, one colour per label.
class _LabelChips extends StatelessWidget {
  const _LabelChips({required this.mode, required this.selected, required this.onSelected});

  final PairMode mode;
  final String? selected;
  final ValueChanged<String> onSelected;

  static const _tones = [SoftTone.pink, SoftTone.blue, SoftTone.pink, SoftTone.yellow, SoftTone.mint, SoftTone.violet];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final (i, l) in RelationLabel.forMode(mode).indexed)
          _LabelPill(
            label: '${l.emoji} ${l.titleIn(context.l10n)}',
            tone: _tones[i % _tones.length],
            selected: selected == l.id,
            onTap: () => onSelected(l.id),
          ),
      ],
    );
  }
}

class _LabelPill extends StatelessWidget {
  const _LabelPill({required this.label, required this.tone, required this.selected, required this.onTap});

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
        shape: StadiumBorder(side: BorderSide(color: selected ? tone.icon : Colors.transparent, width: 1.6)),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (selected) ...[
                  AppIcon(AppIcons.check, size: 16, color: tone.ink(context)),
                  const SizedBox(width: 4),
                ],
                Text(label, style: context.tt.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Couple / Best friends choice: white card with an icon badge; the chosen
/// one is violet-tinted with a check in the corner.
class _TypeTile extends StatelessWidget {
  const _TypeTile({
    required this.icon,
    required this.tone,
    required this.title,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final SoftTone tone;
  final String title;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final accent = context.cs.primary;
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            color: selected ? SoftTone.violet.fill(context) : context.cc.card,
            borderRadius: BorderRadius.circular(Radii.card),
            border: Border.all(color: selected ? accent : Colors.transparent, width: 2),
            boxShadow: dark || selected ? null : softCardShadow,
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: selected ? context.cc.card : tone.fill(context),
                        shape: BoxShape.circle,
                      ),
                      child: AppIcon(icon, size: 22, color: selected ? accent : tone.ink(context)),
                    ),
                    const SizedBox(height: 8),
                    Text(title, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
              if (selected)
                PositionedDirectional(
                  top: -8,
                  end: 10,
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
                    child: const AppIcon(AppIcons.check, size: 15, color: Colors.white),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
