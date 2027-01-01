import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/call/call_screen.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Opens your partner's profile (from their photo or name anywhere).
void openPartnerProfile(BuildContext context) {
  hapticSoft();
  unawaited(context.push('/partner'));
}

const _glow = [BoxShadow(color: Color(0x476A3DF0), blurRadius: 30, offset: Offset(0, 14), spreadRadius: -14)];

/// Your partner's profile: their photo, name and what you call each other,
/// how they feel, their time of day, your time together, and quick ways to
/// reach them. Same look as the Me tab: violet header with their photo, a
/// white action card over its edge, tinted tiles and the pink "you two" card.
class PartnerProfileScreen extends ConsumerWidget {
  const PartnerProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(meProvider).value;
    final pair = ref.watch(pairProvider).value;
    final partnerAsync = ref.watch(partnerProvider);
    final partner = partnerAsync.value;
    if (me == null || pair == null) {
      return Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PlainPageHeader(title: context.l10n.ppProfile, boxed: true),
            Expanded(
              child: pair == null && me != null
                  ? EmptyState(emoji: '💞', title: context.l10n.ppNot, body: context.l10n.ppNotBody)
                  : const SkeletonPage(),
            ),
          ],
        ),
      );
    }
    if (partner == null && partnerAsync.isLoading) {
      return Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PlainPageHeader(title: context.l10n.ppProfile, boxed: true),
            const Expanded(child: SkeletonPage()),
          ],
        ),
      );
    }
    final now = DateTime.now();
    final shownName = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final realName = (partner?.displayName.isNotEmpty ?? false) ? partner!.displayName : '';
    final nick = pair.nicknames[me.uid] ?? '';
    final myLabel = ref.watch(myLabelForPartnerProvider);
    final theirLabel = ref.watch(partnerLabelForMeProvider);
    final mood = Mood.current(partner?.mood, now);
    final status = partner?.status;
    final couple = pair.mode == PairMode.couple;
    final days = pair.daysTogether(now);
    final tally = days == null ? null : DayTally(days, couple ? context.l10n.tallyTogether : context.l10n.tallyFriends);
    final photo = partner?.photoUrl;
    final top = MediaQuery.paddingOf(context).top;
    final since = days != null && pair.anniversary != null ? pair.anniversary! : pair.pairedAt;

    return Scaffold(
      body: ClockFade(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 40),
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                // The violet header ends halfway down the action card.
                const Positioned(left: 0, right: 0, top: 0, bottom: 50, child: HeroBackdrop(radius: 32)),
                Padding(
                  padding: EdgeInsets.fromLTRB(20, top + 12, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Transform.translate(
                            offset: Offset(context.isRtl ? 8 : -8, 0),
                            child: HeaderIconButton(
                              icon: AppIcons.arrowBack,
                              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                              onTap: () => Navigator.of(context).maybePop(),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            context.l10n.ppProfile,
                            style: context.tt.headlineSmall?.copyWith(color: Colors.white, fontSize: 24),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Center(
                        child: Semantics(
                          button: photo != null && photo.isNotEmpty,
                          label: context.l10n.ppPhoto,
                          child: GestureDetector(
                            onTap: photo == null || photo.isEmpty ? null : () => _showPhoto(context, photo),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                                boxShadow: [BoxShadow(color: Color(0x40311A8C), blurRadius: 22, offset: Offset(0, 10))],
                              ),
                              child: Avatar(name: realName.isEmpty ? shownName : realName, photo: photo, size: 104),
                            ),
                          ),
                        ).animate().scale(duration: 550.ms, curve: Curves.easeOutBack),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        shownName,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.tt.headlineSmall?.copyWith(color: Colors.white, fontSize: 26, height: 1.15),
                      ),
                      // The nickname is shown above: their own name too.
                      if (nick.isNotEmpty && realName.isNotEmpty && nick != realName)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            realName,
                            textAlign: TextAlign.center,
                            style: context.tt.bodyMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      const SizedBox(height: 10),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (myLabel != null)
                            _GlassChip(
                              context.l10n.ppYour(myLabel.emoji, context.l10n.inside(myLabel.titleIn(context.l10n))),
                            ),
                          if (theirLabel != null)
                            _GlassChip(context.l10n.ppCallsYou(context.l10n.inside(theirLabel.titleIn(context.l10n)))),
                          if (myLabel == null && theirLabel == null)
                            _GlassChip(couple ? context.l10n.ppCoupleChip : context.l10n.ppFriendsChip),
                        ],
                      ),
                      const SizedBox(height: 22),
                      _ActionCard(
                        children: [
                          _Action(
                            icon: AppIcons.chatBubble,
                            label: context.l10n.ppMessage,
                            tone: SoftTone.violet,
                            onTap: () => context.push('/chat'),
                          ),
                          if (AppConfig.callsEnabled)
                            _Action(
                              icon: AppIcons.call,
                              label: context.l10n.ppCall,
                              tone: SoftTone.mint,
                              onTap: () => CallScreen.start(context, ref),
                            ),
                          _Action(
                            icon: AppIcons.favorite,
                            label: ref.watch(pairModeProvider) == PairMode.friends
                                ? context.l10n.ppSnap
                                : context.l10n.ppLove,
                            tone: SoftTone.pink,
                            onTap: () => context.go('/compose'),
                          ),
                        ],
                      ).animate().fadeIn(delay: 120.ms, duration: 450.ms).slideY(begin: 0.12, end: 0),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _SectionTitle(context.l10n.ppHow(shownName)),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: _InfoTile(
                            tone: SoftTone.yellow,
                            leading: mood == null
                                ? const AppIcon(AppIcons.sentimentSatisfiedAltFilled)
                                : Text(mood.emoji, style: const TextStyle(fontSize: 22)),
                            title: mood == null ? context.l10n.ppNoMood : context.l10n.mood(mood.label),
                            subtitle: mood == null
                                ? context.l10n.ppNotSet
                                : context.l10n.ppSet(timeAgo(mood.updatedAt, now: now, l10n: context.l10n)),
                          ),
                        ),
                        if (partner != null) ...[
                          const SizedBox(width: 12),
                          Expanded(
                            child: _TheirTime(timezone: partner.timezone, now: now),
                          ),
                        ],
                      ],
                    ),
                  ).animate().fadeIn(delay: 180.ms, duration: 450.ms),
                  if (status != null && status.text.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    _StatusCard(
                      text: context.l10n.content(status.text),
                      when: timeAgo(status.updatedAt, now: now, l10n: context.l10n),
                    ),
                  ],
                  _SectionTitle(context.l10n.ppYouTwo),
                  _TogetherCard(
                    big: tally?.bigIn(context.l10n),
                    title: tally?.wordsIn(context.l10n) ?? context.l10n.inConnected,
                    since: context.l10n.ppSince(context.l10n.date('d MMMM yyyy').format(since)),
                    pills: [
                      (
                        AppIcons.localFireDepartment,
                        pair.streak.best > pair.streak.count
                            ? context.l10n.ppStreakBest(
                                context.l10n.digits(pair.streak.count),
                                context.l10n.digits(pair.streak.best),
                              )
                            : context.l10n.ppStreakYet(context.l10n.digits(pair.streak.count)),
                      ),
                      if (pair.lastMetAt case final met?)
                        (AppIcons.people, context.l10n.ppLast(context.l10n.date('d MMM yyyy').format(met))),
                    ],
                  ).animate().fadeIn(delay: 240.ms, duration: 450.ms).slideY(begin: 0.06, end: 0),
                  const SizedBox(height: 16),
                  _TintRow(
                    icon: AppIcons.edit,
                    tone: SoftTone.violet,
                    title: context.l10n.ppNick,
                    subtitle: context.l10n.ppInSettings,
                    onTap: () => context.push('/relationship'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Their photo, big, to zoom into.
  static void _showPhoto(BuildContext context, String photo) {
    final remote = photo.startsWith('http');
    final file = photo.startsWith('file://') ? Uri.parse(photo).toFilePath() : photo;
    showDialog<void>(
      context: context,
      barrierColor: Colors.black87,
      builder: (context) => GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: InteractiveViewer(
          child: Center(
            child: remote
                ? CachedNetworkImage(imageUrl: photo, fit: BoxFit.contain)
                : Image.file(File(file), fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 26, 4, 12),
    child: Text(
      text,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: context.tt.titleMedium?.copyWith(fontSize: 19),
    ),
  );
}

/// Frosted white pill on the violet header ("💞 Couple").
class _GlassChip extends StatelessWidget {
  const _GlassChip(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
    decoration: ShapeDecoration(
      color: Colors.white.withValues(alpha: 0.2),
      shape: StadiumBorder(side: BorderSide(color: Colors.white.withValues(alpha: 0.4))),
    ),
    child: Text(
      text,
      style: const TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontWeight: FontWeight.w700,
        fontSize: 13,
        color: Colors.white,
      ),
    ),
  );
}

/// White card over the header's edge holding the quick actions.
class _ActionCard extends StatelessWidget {
  const _ActionCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(30),
        boxShadow: dark ? null : _glow,
      ),
      child: Row(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(child: children[i]),
          ],
        ],
      ),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({required this.icon, required this.label, required this.tone, required this.onTap});

  final IconData icon;
  final String label;
  final SoftTone tone;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: tone.fill(context),
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(6, 12, 6, 10),
          child: Column(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: dark ? Colors.white12 : Colors.white,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: AppIcon(icon, size: 20, color: dark ? Colors.white : tone.icon),
              ),
              const SizedBox(height: 7),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: AppTheme.fontFamily,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: dark ? Colors.white : Brand.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tinted square-ish tile: white icon tile on top, title and a muted line.
class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.tone, required this.leading, required this.title, required this.subtitle});

  final SoftTone tone;
  final Widget leading;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      constraints: const BoxConstraints(minHeight: 128),
      padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 14, 16),
      decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: dark ? Colors.white12 : Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: IconTheme(
              data: IconThemeData(color: dark ? Colors.white : tone.icon, size: 21),
              child: leading,
            ),
          ),
          const Spacer(),
          const SizedBox(height: 12),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.tt.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              height: 1.25,
              color: dark ? Colors.white : Brand.ink,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            maxLines: 2,
            style: context.tt.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: dark ? Colors.white70 : Brand.ink.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}

/// Their local time, and how far it is from yours when it differs.
class _TheirTime extends StatelessWidget {
  const _TheirTime({required this.timezone, required this.now});

  final String timezone;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final theirs = wallClockIn(timezone, now);
    final mine = DateTime(now.year, now.month, now.day, now.hour, now.minute, now.second);
    // Rounded to the quarter hour (zones like India's are 30 minutes off).
    final diffMin = (theirs.difference(mine).inMinutes / 15).round() * 15;
    final String subtitle;
    if (diffMin == 0) {
      subtitle = context.l10n.ppSameTime;
    } else {
      final h = diffMin.abs() ~/ 60;
      final m = diffMin.abs() % 60;
      final span = [
        if (h > 0) context.l10n.ppH(context.l10n.digits(h)),
        if (m > 0) context.l10n.ppMin(context.l10n.digits(m)),
      ].join(' ');
      subtitle = diffMin > 0 ? context.l10n.ppAhead(span) : context.l10n.ppBehind(span);
    }
    final night = theirs.hour >= 22 || theirs.hour < 7;
    return _InfoTile(
      tone: night ? SoftTone.violet : SoftTone.blue,
      leading: AppIcon(night ? AppIcons.bedtime : AppIcons.schedule),
      title: context.l10n.ppIts(clockTime(theirs, context.l10n)),
      subtitle: subtitle,
    );
  }
}

/// Their status line as a white quote card.
class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.text, required this.when});

  final String text;
  final String when;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 16, 14),
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(24),
        boxShadow: dark ? null : _glow,
      ),
      child: Row(
        children: [
          const IconTile(icon: AppIcons.formatQuote, tone: SoftTone.pink, size: 42, filled: true),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '“$text”',
                  textDirection: writtenDirection(text),
                  style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700, height: 1.3),
                ),
                const SizedBox(height: 2),
                Text(context.l10n.ppStatus(when), style: context.tt.bodySmall?.copyWith(color: context.cc.muted)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Pink card with the mascot: days together (or since when) and white pills
/// for the streak and the last time you met.
class _TogetherCard extends StatelessWidget {
  const _TogetherCard({required this.big, required this.title, required this.since, required this.pills});

  final String? big;
  final String title;
  final String since;
  final List<(IconData, String)> pills;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x80FF5C9E), blurRadius: 30, offset: Offset(0, 16), spreadRadius: -14)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: ColoredBox(
          color: const Color(0xFFFF9CCB),
          child: Stack(
            children: [
              PositionedDirectional(
                end: -8,
                bottom: -22,
                child: IgnorePointer(
                  child: Image.asset('assets/together/streak_mascot.png', width: 104, height: 114)
                      .animate(onPlay: loopUnlessStill(context, reverse: true))
                      .moveY(begin: 0, end: -4, duration: 1800.ms, curve: Curves.easeInOut),
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 20, 96, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (big != null)
                      Text(big!, style: context.tt.displayMedium?.copyWith(fontSize: 48, height: 1, color: Brand.ink)),
                    if (big != null) const SizedBox(height: 4),
                    Text(title, style: context.tt.titleSmall?.copyWith(fontSize: 20, height: 1.2, color: Brand.ink)),
                    const SizedBox(height: 2),
                    Text(
                      since,
                      style: context.tt.bodySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Brand.ink.withValues(alpha: 0.7),
                      ),
                    ),
                    const SizedBox(height: 12),
                    for (final (icon, label) in pills)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Container(
                          height: 28,
                          padding: const EdgeInsetsDirectional.fromSTEB(10, 0, 13, 0),
                          decoration: const ShapeDecoration(color: Colors.white, shape: StadiumBorder()),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AppIcon(icon, size: 15, color: const Color(0xFFC2185B)),
                              const SizedBox(width: 6),
                              Flexible(
                                child: FitText(
                                  label,
                                  style: context.tt.labelMedium?.copyWith(fontSize: 13, color: Brand.ink),
                                ),
                              ),
                            ],
                          ),
                        ),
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

/// Tinted settings-style row with a white icon tile and a chevron.
class _TintRow extends StatelessWidget {
  const _TintRow({
    required this.icon,
    required this.tone,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final SoftTone tone;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final ink = dark ? Colors.white : Brand.ink;
    return Material(
      color: tone.fill(context),
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 12, 12),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: dark ? Colors.white12 : Colors.white,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: AppIcon(icon, size: 20, color: dark ? Colors.white : tone.icon),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700, fontSize: 14, color: ink),
                    ),
                    Text(
                      subtitle,
                      style: context.tt.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: ink.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
              AppIcon(AppIcons.chevronRight, color: ink),
            ],
          ),
        ),
      ),
    );
  }
}
