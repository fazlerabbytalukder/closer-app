import 'dart:math' as math;

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/models/streak_rules.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/plant_art.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Streak + shared plant (F8). The rules live in [StreakRules]; this screen
/// explains them and shows where the pair stands today.
class PlantScreen extends ConsumerStatefulWidget {
  const PlantScreen({super.key});

  @override
  ConsumerState<PlantScreen> createState() => _PlantScreenState();
}

class _PlantScreenState extends ConsumerState<PlantScreen> with SingleTickerProviderStateMixin {
  late final _sway = AnimationController(vsync: this, duration: const Duration(seconds: 3));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // No animations asked for (Accessibility): the plant stands still and
    // its clock stops ticking too.
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      _sway.stop();
    } else if (!_sway.isAnimating) {
      _sway.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _sway.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pair = ref.watch(pairProvider).value;
    final me = ref.watch(authUidProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final plus = ref.watch(isPlusProvider);
    if (pair == null) {
      return HeaderPage(title: context.l10n.plantTitle, body: const SkeletonPage());
    }
    final s = pair.streak;
    final plant = pair.plant;
    final wilted = plant.health == PlantHealth.wilted;
    final now = DateTime.now();
    // The server counts streak days in the pair's timezone: the device's own
    // date is a day off for a partner elsewhere part of the day.
    final today = todayKeyIn(pair.timezone, now);
    final active = s.activeOn(today);
    final meActive = active.contains(me);
    final partnerActive = active.any((u) => u != me);
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    final monthly = Streak.monthlyFreezes(plus: plus);

    final dark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: ClockFade(
        child: ListView(
          padding: const EdgeInsets.only(bottom: Space.xl),
          children: [
            PlainPageHeader(title: context.l10n.plantTitle),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Mint hero card: plant, streak and what it takes to grow.
                  Container(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 22),
                    decoration: BoxDecoration(
                      color: SoftTone.mint.fill(context),
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Column(
                      children: [
                        _StagePill(plant: plant, years: s.years),
                        AnimatedBuilder(
                          animation: _sway,
                          builder: (_, _) => PlantArt(
                            stage: plant.stage,
                            health: plant.health,
                            size: 200,
                            sway: reduceMotion || wilted ? 0 : math.sin(_sway.value * math.pi * 2) * 0.6,
                          ),
                        ),
                        Text(
                          context.l10n.plantStreak(context.l10n.digits(s.count)),
                          textAlign: TextAlign.center,
                          style: context.tt.headlineSmall?.copyWith(fontSize: 28),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _goalText(context, s, plant),
                          textAlign: TextAlign.center,
                          style: context.tt.bodyMedium?.copyWith(
                            color: dark ? context.cc.muted : const Color(0xFF2E5E57),
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                        if (!wilted) ...[const SizedBox(height: 16), _GoalBar(streak: s, plant: plant)],
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  for (final b in _banners(
                    context,
                    s,
                    plant,
                    today,
                    now,
                    untilMidnightIn(pair.timezone, now),
                    meActive: meActive,
                    partnerActive: partnerActive,
                    partner: name,
                  ))
                    Padding(padding: const EdgeInsets.only(bottom: 12), child: b),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: _Stat(label: context.l10n.plantBest, value: context.l10n.digits(s.best)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _Stat(
                          label: context.l10n.plantStage,
                          value: '${context.l10n.digits(plant.stage)}/${context.l10n.digits(Plant.maxStage)}',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _Stat(
                          label: context.l10n.plantFreezes,
                          value: '${context.l10n.digits(s.freezesLeft)}/${context.l10n.digits(monthly)}',
                        ),
                      ),
                    ],
                  ),
                  PageSectionTitle(context.l10n.plantToday),
                  _WhiteCard(
                    padding: EdgeInsets.zero,
                    child: Column(
                      children: [
                        _Check(done: meActive, text: context.l10n.plantYou),
                        Divider(height: 1, color: context.cs.outlineVariant.withValues(alpha: 0.5)),
                        _Check(done: partnerActive, text: context.l10n.plantThem(name)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    context.l10n.plantCounts,
                    style: context.tt.bodySmall?.copyWith(color: context.cc.muted, height: 1.4),
                  ),
                  PageSectionTitle(context.l10n.plantFreezesTitle),
                  _WhiteCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            for (var i = 0; i < monthly; i++)
                              Padding(
                                padding: const EdgeInsetsDirectional.only(end: 8),
                                child: Opacity(
                                  opacity: i < s.freezesLeft ? 1 : 0.35,
                                  child: Container(
                                    width: 38,
                                    height: 38,
                                    decoration: BoxDecoration(
                                      color: SoftTone.violet.fill(context),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: AppIcon(
                                      AppIcons.viewInAr,
                                      size: 20,
                                      color: SoftTone.violet.ink(context),
                                      twoTone: true,
                                    ),
                                  ),
                                ),
                              ),
                            Expanded(
                              child: FitText(
                                context.l10n.plantRefills(
                                  context.l10n.date('d MMM').format(DateTime(now.year, now.month + 1)),
                                ),
                                style: context.tt.labelLarge?.copyWith(
                                  color: context.cc.muted,
                                  fontWeight: FontWeight.w700,
                                ),
                                alignment: AlignmentDirectional.centerEnd,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          context.l10n.plantFreezeBody(monthly, plus ? '' : context.l10n.plantWithPlus),
                          style: context.tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600, height: 1.4),
                        ),
                      ],
                    ),
                  ),
                  if (!plus) ...[
                    const SizedBox(height: Space.m),
                    CloserButton(
                      label: context.l10n.plantGetMore,
                      kind: CloserButtonKind.secondary,
                      onPressed: () => context.push('/paywall?from=freezes'),
                    ),
                  ],
                  PageSectionTitle(context.l10n.plantMilestones),
                  Wrap(
                    spacing: 8,
                    runSpacing: 10,
                    children: [
                      for (final m in Plant.milestones)
                        _MilestonePill(
                          label: m == 365 ? context.l10n.commonYear1 : context.l10n.commonDays(m),
                          done: s.best >= m,
                        ),
                      // Bloom years keep going after the plant is fully grown.
                      for (var y = 2; y <= math.max(2, s.best ~/ 365 + 1); y++)
                        _MilestonePill(
                          label: context.l10n.plantYears(context.l10n.digits(y)),
                          done: s.best >= y * 365,
                          bloom: true,
                        ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Center(
                    child: TextButton.icon(
                      onPressed: () => _showGuide(context, plus: plus, partner: name, plant: plant),
                      icon: AppIcon(AppIcons.help, size: 20, color: context.cs.primary),
                      label: Text(
                        context.l10n.plantHow,
                        style: context.tt.titleSmall?.copyWith(color: context.cs.primary, fontWeight: FontWeight.w700),
                      ),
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

/// The line under the streak: what it takes to grow next.
String _goalText(BuildContext context, Streak s, Plant plant) {
  if (plant.health == PlantHealth.wilted) {
    return context.l10n.plantThirsty;
  }
  final next = plant.nextGrowthAt;
  if (next == null) {
    if (s.count < 365) return context.l10n.plantBloomKeep;
    final target = (s.years + 1) * 365;
    final left = target - s.count;
    return context.l10n.plantBloomLeft(left, context.l10n.digits(s.years + 1));
  }
  final left = next - s.count;
  return context.l10n.plantUntil(left, context.l10n.inside(context.l10n.content(Plant.stageNames[plant.stage + 1])));
}

List<Widget> _banners(
  BuildContext context,
  Streak s,
  Plant plant,
  String today,
  DateTime now,
  Duration untilDayEnds, {
  required bool meActive,
  required bool partnerActive,
  required String partner,
}) {
  final out = <Widget>[];
  final yesterday = StreakRules.addDays(today, -1);
  String day(String key) {
    if (key == yesterday) return context.l10n.lowYesterday;
    return context.l10n.date('EEEE').format(DateTime.parse(key));
  }

  bool recent(String? key) => key != null && StreakRules.daysBetween(key, today) <= 2;

  if (plant.health == PlantHealth.wilted && s.lostCount > 0 && recent(s.brokeDate)) {
    out.add(
      _Banner(
        icon: AppIcons.heartBroken,
        tone: _Tone.sad,
        title: context.l10n.plantEnded(context.l10n.digits(s.lostCount), day(s.brokeDate!)),
        body: context.l10n.plantEndedBody,
      ),
    );
  } else if (recent(s.lastFrozeDate) && s.count > 0) {
    out.add(
      _Banner(
        icon: AppIcons.acUnit,
        tone: _Tone.info,
        title: context.l10n.plantCovered(day(s.lastFrozeDate!)),
        body: context.l10n.plantCoveredBody(context.l10n.digits(s.count)),
      ),
    );
  }

  if (s.bothActiveOn(today)) {
    out.add(
      _Banner(
        icon: AppIcons.checkCircle,
        tone: _Tone.good,
        title: context.l10n.plantTodayCounts,
        body: context.l10n.plantComeBack(context.l10n.digits(s.count + 1)),
      ),
    );
  } else {
    final left = untilDayEnds;
    final time = left.inHours > 0
        ? context.l10n.plantHm(context.l10n.digits(left.inHours), context.l10n.digits(left.inMinutes % 60))
        : context.l10n.plantM(context.l10n.digits(left.inMinutes));
    final who = !meActive && !partnerActive
        ? context.l10n.plantBothNeed
        : !meActive
        ? context.l10n.plantTheyIn(partner)
        : context.l10n.plantYouIn(partner);
    if (s.count == 0) {
      out.add(
        _Banner(
          icon: AppIcons.eco,
          tone: _Tone.info,
          title: plant.health == PlantHealth.wilted ? context.l10n.plantRevive : context.l10n.plantStart,
          body: who,
        ),
      );
    } else {
      final risky = s.freezesLeft == 0;
      out.add(
        _Banner(
          icon: AppIcons.hourglassBottom,
          tone: risky ? _Tone.sad : _Tone.info,
          title: context.l10n.clLeft(time),
          body: risky ? context.l10n.plantRisky(who) : context.l10n.plantSafe(who),
        ),
      );
    }
  }
  return out;
}

Future<void> _showGuide(BuildContext context, {required bool plus, required String partner, required Plant plant}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
    builder: (_) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      maxChildSize: 0.95,
      builder: (context, controller) {
        final dark = Theme.of(context).brightness == Brightness.dark;
        final steps = [
          _GuideStep(
            icon: AppIcons.people,
            tone: SoftTone.violet,
            title: context.l10n.plantG1,
            body: context.l10n.plantG1b(partner),
          ),
          _GuideStep(
            icon: AppIcons.localFireDepartment,
            tone: SoftTone.yellow,
            title: context.l10n.plantG2,
            body: context.l10n.plantG2b,
          ),
          _GuideStep(icon: AppIcons.eco, tone: SoftTone.mint, title: context.l10n.plantG3, body: context.l10n.plantG3b),
          _GuideStep(
            icon: AppIcons.notifications,
            tone: SoftTone.pink,
            title: context.l10n.plantG4,
            body: context.l10n.plantG4b,
          ),
          _GuideStep(
            icon: AppIcons.viewInAr,
            tone: SoftTone.blue,
            title: context.l10n.plantG5,
            body: context.l10n.plantG5b(plus ? 'plus' : 'free'),
          ),
          _GuideStep(
            icon: AppIcons.waterDrop,
            tone: SoftTone.violet,
            title: context.l10n.plantG6,
            body: context.l10n.plantG6b,
          ),
          _GuideStep(
            icon: AppIcons.localFlorist,
            tone: SoftTone.pink,
            title: context.l10n.plantG7,
            body: context.l10n.plantG7b,
          ),
        ];
        return Column(
          children: [
            Expanded(
              child: ListView(
                controller: controller,
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                children: [
                  // Mint header card with the plant (Figma "your plant info screen").
                  Container(
                    padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 16, 12),
                    decoration: BoxDecoration(
                      color: SoftTone.mint.fill(context),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        PlantArt(stage: plant.stage, health: plant.health, size: 84),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                context.l10n.plantHowTitle,
                                style: context.tt.headlineSmall?.copyWith(fontSize: 24, height: 1.15),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                context.l10n.plantHowBody,
                                style: context.tt.bodyMedium?.copyWith(
                                  color: dark ? context.cc.muted : const Color(0xFF2E5E57),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  // All steps in one white card, split by hairlines.
                  Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      color: context.cc.card,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: dark ? null : softCardShadow,
                    ),
                    child: Column(
                      children: [
                        for (final (i, step) in steps.indexed) ...[
                          if (i > 0) Divider(height: 1, color: context.cs.outlineVariant.withValues(alpha: 0.5)),
                          step,
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                child: PillButton(label: context.l10n.commonGotIt, onPressed: () => Navigator.pop(context)),
              ),
            ),
          ],
        );
      },
    ),
  );
}

/// One rule in the guide: tinted outline-icon tile, bold title, muted text.
class _GuideStep extends StatelessWidget {
  const _GuideStep({required this.icon, required this.tone, required this.title, required this.body});

  final IconData icon;
  final SoftTone tone;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 16, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconTile(icon: icon, tone: tone, size: 38, filled: true),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Text(body, style: context.tt.bodySmall?.copyWith(color: context.cc.muted, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// White pill at the top of the hero card: stage, thirsty or bloom year.
class _StagePill extends StatelessWidget {
  const _StagePill({required this.plant, required this.years});

  final Plant plant;
  final int years;

  @override
  Widget build(BuildContext context) {
    final label = plant.health == PlantHealth.wilted
        ? context.l10n.plantThirstyStage(context.l10n.inside(context.l10n.content(Plant.stageNames[plant.stage])))
        : years >= 1
        ? context.l10n.plantBloomYear(context.l10n.digits(years + 1))
        : context.l10n.plantStageOf(
            context.l10n.digits(plant.stage),
            context.l10n.content(Plant.stageNames[plant.stage]),
          );
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(color: context.cc.card, borderRadius: BorderRadius.circular(999)),
      child: Text(
        label,
        style: context.tt.labelMedium?.copyWith(fontWeight: FontWeight.w700, color: context.cc.muted),
      ),
    );
  }
}

/// Progress from the last milestone to the next growth (or bloom year).
class _GoalBar extends StatelessWidget {
  const _GoalBar({required this.streak, required this.plant});

  final Streak streak;
  final Plant plant;

  @override
  Widget build(BuildContext context) {
    final count = streak.count;
    final int from;
    final int to;
    final next = plant.nextGrowthAt;
    if (next == null) {
      from = count < 365 ? 0 : streak.years * 365;
      to = count < 365 ? 365 : from + 365;
    } else {
      final prev = plant.stage == 0 ? 0 : Plant.milestones[plant.stage - 1];
      from = count >= prev ? prev : 0;
      to = next;
    }
    final value = ((count - from) / (to - from)).clamp(0.0, 1.0);
    final label = context.tt.labelSmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w700);
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 10,
            backgroundColor: context.cc.card,
            color: Brand.green,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(context.l10n.digits(count), style: label),
            Text(context.l10n.commonDays(to), style: label),
          ],
        ),
      ],
    );
  }
}

enum _Tone { good, info, sad }

/// Status row: white card with a mint icon tile (info), mint card (good) or
/// pink card (sad), bold title and a muted line (Figma "Revive your plant").
class _Banner extends StatelessWidget {
  const _Banner({required this.icon, required this.tone, required this.title, required this.body});

  final IconData icon;
  final _Tone tone;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final fill = switch (tone) {
      _Tone.good => SoftTone.mint.fill(context),
      _Tone.info => null,
      _Tone.sad => SoftTone.pink.fill(context),
    };
    final tile = tone == _Tone.sad ? SoftTone.red : SoftTone.mint;
    return _WhiteCard(
      color: fill,
      child: Row(
        children: [
          IconTile(icon: icon, tone: tile, size: 44, filled: fill == null),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(body, style: context.tt.bodyMedium?.copyWith(color: context.cc.muted, height: 1.35)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Rounded card used across this screen: white with a soft shadow, or a
/// flat tint when [color] is given.
class _WhiteCard extends StatelessWidget {
  const _WhiteCard({required this.child, this.color, this.padding = const EdgeInsets.all(16)});

  final Widget child;
  final Color? color;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: color ?? context.cc.card,
        borderRadius: BorderRadius.circular(24),
        boxShadow: dark || color != null ? null : softCardShadow,
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

/// Number + label tile (Best streak, Stage, Freezes left).
class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return _WhiteCard(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 16),
      child: Column(
        children: [
          Text(value, style: context.tt.headlineSmall?.copyWith(fontSize: 26, height: 1.1)),
          const SizedBox(height: 4),
          FitText(
            label,
            alignment: Alignment.center,
            style: context.tt.labelMedium?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

/// "You interacted" row: lavender ring when open, green check when done.
class _Check extends StatelessWidget {
  const _Check({required this.done, required this.text});

  final bool done;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: done ? Brand.green : null,
              border: done ? null : Border.all(color: const Color(0xFFC9BDF5), width: 1.6),
            ),
            child: done ? const AppIcon(AppIcons.check, size: 13, color: Colors.white) : null,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(text, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

/// Milestone pill: mint with a check when reached (pink for bloom years),
/// lavender with a lock when not yet.
class _MilestonePill extends StatelessWidget {
  const _MilestonePill({required this.label, required this.done, this.bloom = false});

  final String label;
  final bool done;
  final bool bloom;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final tone = bloom ? SoftTone.pink : SoftTone.mint;
    final fg = done ? tone.ink(context) : context.cc.muted;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 14, 8),
      decoration: BoxDecoration(
        color: done ? tone.fill(context) : (dark ? context.cs.surfaceContainerHigh : const Color(0xFFEDE9F7)),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(done ? AppIcons.check : AppIcons.lock, size: 16, color: fg, twoTone: true),
          const SizedBox(width: 5),
          Text(
            label,
            style: context.tt.labelLarge?.copyWith(color: fg, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
