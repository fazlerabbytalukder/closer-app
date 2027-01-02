import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/me/partner_profile_screen.dart';
import 'package:closer_app/features/me/settings_screens.dart';
import 'package:closer_app/features/onboarding/onboarding_screens.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Me tab (Figma "me screen"): a violet header holding your profile, a
/// white "Set your mood" pill on its edge, a white Widgets card and each
/// setting on its own tinted card with a white icon tile.
class MeScreen extends ConsumerWidget {
  const MeScreen({super.key});

  void _editProfile(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => const ProfileScreen(editing: true)));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(meProvider).value;
    final pair = ref.watch(pairProvider).value;
    final l10n = context.l10n;
    final language = ref.watch(appLanguageProvider);
    final name = l10n.partnerName(ref.watch(partnerNameProvider));
    final plus = ref.watch(isPlusProvider);
    final label = ref.watch(myLabelForPartnerProvider);
    final backend = ref.watch(backendProvider);
    if (me == null) {
      return const Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(child: SkeletonPage()),
      );
    }
    final top = MediaQuery.paddingOf(context).top;
    final subtitle = pair == null
        ? context.l10n.meNotConnected
        : [
            if (label != null)
              '${label.emoji} ${l10n.meIsYour(name, label.titleIn(l10n).toLowerCase())}'
            else if (pair.mode == PairMode.couple)
              l10n.meCoupleWith(name)
            else
              l10n.meFriendsWith(name),
            if (pair.daysTogether(DateTime.now()) case final d?)
              if (d == 0) l10n.meSinceToday else l10n.commonDays(d)
            else
              l10n.meSinceDate(l10n.date('d MMM yyyy').format(pair.pairedAt)),
          ].join(' · ');

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ClockFade(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 120),
          children: [
            // Figma: the violet header is 245 tall (status bar included) and
            // the mood pill overlaps its rounded bottom edge by 28.
            Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(left: 0, right: 0, top: 0, height: top + 201, child: const HeroBackdrop(radius: 32)),
                Padding(
                  padding: EdgeInsets.fromLTRB(20, top + 18, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        context.l10n.navMe,
                        style: context.tt.headlineLarge?.copyWith(color: Colors.white, fontSize: 40, height: 1.1),
                      ),
                      const SizedBox(height: 14),
                      _ProfileRow(
                        name: me.displayName,
                        photo: me.photoUrl,
                        subtitle: subtitle,
                        onEdit: () => _editProfile(context),
                      ),
                      const SizedBox(height: 33),
                      _MoodCard(
                        emoji: me.mood?.emoji,
                        title: switch (me.mood?.label) {
                          final m? => l10n.mood(m),
                          null => l10n.meSetMood,
                        },
                        subtitle: me.status?.text.isNotEmpty ?? false
                            ? l10n.content(me.status!.text)
                            : l10n.meAddStatus(name),
                        onTap: () => context.push('/mood'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (AppConfig.monetizationEnabled) ...[const SizedBox(height: 16), _PlusCard(plus: plus, name: name)],
                  _SectionTitle(context.l10n.meWidgets),
                  _WhiteGroup(
                    children: [
                      _GroupRow(
                        icon: AppIcons.dashboardCustomize,
                        tone: SoftTone.violet,
                        title: context.l10n.meWidgetsThemes,
                        onTap: () => context.push('/widgets'),
                      ),
                      _GroupRow(
                        icon: AppIcons.build,
                        tone: SoftTone.yellow,
                        title: context.l10n.widgetHelpTitle,
                        onTap: () => context.push('/widget-help'),
                      ),
                    ],
                  ),
                  _SectionTitle(context.l10n.settingsTitle),
                  if (AppLanguage.available.length > 1)
                    _TintRow(
                      icon: AppIcons.chatBubble,
                      tone: SoftTone.mint,
                      title: l10n.settingsLanguage,
                      subtitle: language?.nativeName ?? l10n.settingsLanguagePhone,
                      onTap: () => showAppLanguagePicker(context, ref),
                    ),
                  if (pair != null)
                    _TintRow(
                      icon: AppIcons.person,
                      tone: SoftTone.violet,
                      title: l10n.mePartnerProfile(name),
                      onTap: () => openPartnerProfile(context),
                    ),
                  _TintRow(
                    icon: AppIcons.favorite,
                    tone: SoftTone.pink,
                    title: context.l10n.settingsRelationship,
                    onTap: () => context.push('/relationship'),
                  ),
                  _TintRow(
                    icon: AppIcons.showChart,
                    tone: SoftTone.mint,
                    title: context.l10n.meInsights,
                    onTap: () => context.push('/insights'),
                  ),
                  _TintRow(
                    icon: AppIcons.tune,
                    tone: SoftTone.blue,
                    title: context.l10n.meNotificationsAppearance,
                    onTap: () => context.push('/settings'),
                  ),
                  _TintRow(
                    icon: AppIcons.shield,
                    tone: SoftTone.violet,
                    title: context.l10n.privacyTitle,
                    onTap: () => context.push('/privacy'),
                  ),
                  _TintRow(
                    icon: AppIcons.help,
                    tone: SoftTone.yellow,
                    title: context.l10n.helpTitle,
                    onTap: () => context.push('/help'),
                  ),
                  const SizedBox(height: 12),
                  // Away from the settings: a white card with a red tile.
                  _WhiteGroup(
                    children: [
                      _GroupRow(
                        icon: AppIcons.logout,
                        tone: SoftTone.red,
                        title: context.l10n.signOut,
                        chevron: false,
                        onTap: () => confirmSignOut(context, ref),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  Center(
                    child: FutureBuilder<PackageInfo>(
                      future: _packageInfo,
                      builder: (context, snap) {
                        final version = snap.data?.version;
                        return Text(
                          [
                            if (version == null) 'Duosy' else 'Duosy $version',
                            if (backend.isSimulated) context.l10n.meDemoMode,
                          ].join(' · '),
                          style: context.tt.bodySmall?.copyWith(fontSize: 13, color: context.cc.muted),
                        );
                      },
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

bool _isDark(BuildContext context) => Theme.of(context).brightness == Brightness.dark;

/// Violet glow under the white cards (Figma: #6A3DF0 at 28%, blur 30).
const _glow = [BoxShadow(color: Color(0x476A3DF0), blurRadius: 30, offset: Offset(0, 14), spreadRadius: -14)];

/// Your avatar (64, white ring), name and pair line in white on the header,
/// with the frosted pencil on the right (Figma).
class _ProfileRow extends StatelessWidget {
  const _ProfileRow({required this.name, required this.photo, required this.subtitle, required this.onEdit});

  final String name;
  final String? photo;
  final String subtitle;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: context.l10n.meEditProfile,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onEdit,
        child: Row(
          children: [
            Avatar(name: name, photo: photo, size: 64, ring: Colors.white),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.tt.headlineSmall?.copyWith(color: Colors.white, fontSize: 24, height: 1.15),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.tt.bodyMedium?.copyWith(
                      fontSize: 13.5,
                      height: 1.35,
                      color: Colors.white.withValues(alpha: 0.88),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            _HeaderButton(icon: AppIcons.edit, tooltip: context.l10n.meEditProfile, onTap: onEdit),
          ],
        ),
      ),
    );
  }
}

/// Frosted round button on the violet header (Figma: 44, white 18% with a
/// 40% white ring).
class _HeaderButton extends StatelessWidget {
  const _HeaderButton({required this.icon, required this.tooltip, required this.onTap});

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.white.withValues(alpha: 0.18),
        shape: CircleBorder(side: BorderSide(color: Colors.white.withValues(alpha: 0.4))),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(width: 44, height: 44, child: AppIcon(icon, color: Colors.white, size: 20)),
        ),
      ),
    );
  }
}

/// White "Set your mood" pill (Figma: 350 × 74, radius 37, yellow 46 tile).
class _MoodCard extends StatelessWidget {
  const _MoodCard({required this.emoji, required this.title, required this.subtitle, required this.onTap});

  final String? emoji;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    const tone = SoftTone.yellow;
    return DecoratedBox(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(37), boxShadow: _isDark(context) ? null : _glow),
      child: Material(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(37),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 74),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 18, 12),
              child: Row(
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(15)),
                    alignment: Alignment.center,
                    child: emoji == null
                        ? AppIcon(
                            AppIcons.sentimentSatisfiedAlt,
                            color: _isDark(context) ? Colors.white : tone.icon,
                            size: 24,
                            twoTone: true,
                          )
                        : Text(emoji!, style: const TextStyle(fontSize: 23)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: context.tt.titleSmall?.copyWith(fontSize: 16)),
                        const SizedBox(height: 1),
                        Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.tt.bodyMedium?.copyWith(fontSize: 13.5, color: context.cc.muted),
                        ),
                      ],
                    ),
                  ),
                  AppIcon(AppIcons.chevronRight, color: context.cs.onSurface),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Duosy Plus: a violet-to-pink card to try it, or a soft one when it's on.
class _PlusCard extends StatelessWidget {
  const _PlusCard({required this.plus, required this.name});

  final bool plus;
  final String name;

  @override
  Widget build(BuildContext context) {
    final fg = plus ? context.cs.onSurface : Colors.white;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: plus || _isDark(context)
            ? null
            : const [BoxShadow(color: Color(0x596A3DF0), blurRadius: 30, offset: Offset(0, 16), spreadRadius: -12)],
      ),
      child: Material(
        borderRadius: BorderRadius.circular(24),
        clipBehavior: Clip.antiAlias,
        color: plus ? SoftTone.yellow.fill(context) : null,
        child: Ink(
          decoration: plus
              ? null
              : const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Brand.heroStart, Color(0xFFE45CB0)],
                  ),
                ),
          child: InkWell(
            onTap: () => context.push('/paywall?from=me'),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: plus ? context.cc.card : Colors.white.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: AppIcon(
                      AppIcons.workspacePremiumFilled,
                      size: 22,
                      color: plus ? SoftTone.yellow.icon : Colors.white,
                      twoTone: true,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          plus ? context.l10n.mePlusActive : context.l10n.mePlusGet,
                          style: context.tt.titleSmall?.copyWith(fontSize: 16, color: fg),
                        ),
                        Text(
                          plus ? context.l10n.mePlusShared(name) : context.l10n.mePlusPitch,
                          style: context.tt.bodySmall?.copyWith(
                            fontSize: 13,
                            color: plus ? context.cc.muted : Colors.white.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                  AppIcon(AppIcons.chevronRight, color: fg),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 26, bottom: 12),
      child: Text(title, style: context.tt.titleLarge?.copyWith(fontSize: 20)),
    );
  }
}

/// White card (radius 30, violet glow) holding rows split by hairlines.
class _WhiteGroup extends StatelessWidget {
  const _WhiteGroup({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(30), boxShadow: _isDark(context) ? null : _glow),
      child: Material(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(30),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            for (var i = 0; i < children.length; i++) ...[
              children[i],
              if (i < children.length - 1)
                Divider(height: 1, thickness: 1, color: _isDark(context) ? Colors.white12 : const Color(0xFFEEE9F8)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Row in a white group: tinted 42 tile, bold label, chevron (68 tall).
class _GroupRow extends StatelessWidget {
  const _GroupRow({
    required this.icon,
    required this.tone,
    required this.title,
    required this.onTap,
    this.chevron = true,
  });

  final IconData icon;
  final SoftTone tone;
  final String title;
  final VoidCallback onTap;

  /// Off for actions (Sign out) that don't open a page.
  final bool chevron;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 68),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 18, 12),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(color: tone.fill(context), borderRadius: BorderRadius.circular(15)),
                child: AppIcon(icon, size: 21, color: _isDark(context) ? Colors.white : tone.icon, twoTone: true),
              ),
              const SizedBox(width: 14),
              Expanded(child: Text(title, style: context.tt.titleSmall?.copyWith(fontSize: 15.5))),
              if (chevron) AppIcon(AppIcons.chevronRight, color: context.cs.onSurface),
            ],
          ),
        ),
      ),
    );
  }
}

/// A setting on its own tinted card (Figma: 350 × 64, radius 22, white 42
/// tile with the icon in the card's tone), 12 apart.
class _TintRow extends StatelessWidget {
  const _TintRow({required this.icon, required this.tone, required this.title, required this.onTap, this.subtitle});

  final IconData icon;
  final SoftTone tone;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dark = _isDark(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: tone.fill(context),
        borderRadius: BorderRadius.circular(22),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 64),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(14, 11, 18, 11),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: dark ? Colors.white12 : Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: AppIcon(icon, size: 21, color: dark ? Colors.white : tone.icon, twoTone: true),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: context.tt.titleSmall?.copyWith(fontSize: 15.5)),
                        if (subtitle != null) ...[
                          const SizedBox(height: 3),
                          Text(subtitle!, style: context.tt.bodySmall?.copyWith(color: context.cc.muted)),
                        ],
                      ],
                    ),
                  ),
                  AppIcon(AppIcons.chevronRight, color: context.cs.onSurface),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The installed app's version (pubspec `version:`), read once.
final Future<PackageInfo> _packageInfo = PackageInfo.fromPlatform();
