import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/call/call_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Opens your partner's profile (from their photo or name anywhere).
void openPartnerProfile(BuildContext context) {
  hapticSoft();
  unawaited(context.push('/partner'));
}

/// Your partner's profile: their photo, name and what you call each other,
/// how they feel, their time of day, your time together, and quick ways to
/// reach them.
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
        appBar: AppBar(title: const Text('Profile')),
        body: pair == null && me != null
            ? const EmptyState(
                emoji: '💞',
                title: 'Not connected',
                body: 'Connect with your person to see their profile.',
              )
            : const SkeletonPage(),
      );
    }
    if (partner == null && partnerAsync.isLoading) {
      return Scaffold(
        appBar: AppBar(title: const Text('Profile')),
        body: const SkeletonPage(),
      );
    }
    final now = DateTime.now();
    final shownName = ref.watch(partnerNameProvider);
    final realName = (partner?.displayName.isNotEmpty ?? false) ? partner!.displayName : '';
    final nick = pair.nicknames[me.uid] ?? '';
    final myLabel = ref.watch(myLabelForPartnerProvider);
    final theirLabel = ref.watch(partnerLabelForMeProvider);
    final mood = Mood.current(partner?.mood, now);
    final status = partner?.status;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final couple = pair.mode == PairMode.couple;
    final days = pair.daysTogether(now);
    final photo = partner?.photoUrl;

    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.only(bottom: Space.xl),
        children: [
          VioletPageHeader(
            title: 'Profile',
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 22, 16, 18),
              decoration: BoxDecoration(
                color: context.cc.card,
                borderRadius: BorderRadius.circular(28),
                boxShadow: dark ? null : softCardShadow,
              ),
              child: Column(
                children: [
                  Semantics(
                    button: photo != null && photo.isNotEmpty,
                    label: 'Profile photo',
                    child: GestureDetector(
                      onTap: photo == null || photo.isEmpty ? null : () => _showPhoto(context, photo),
                      child: Avatar(name: realName.isEmpty ? shownName : realName, photo: photo, size: 112),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(shownName, textAlign: TextAlign.center, style: context.tt.titleLarge?.copyWith(fontSize: 26)),
                  // The nickname is shown above: their own name too.
                  if (nick.isNotEmpty && realName.isNotEmpty && nick != realName)
                    Text(realName, style: context.tt.bodyMedium?.copyWith(color: context.cc.muted)),
                  const SizedBox(height: 10),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      if (myLabel != null) _Chip('${myLabel.emoji} Your ${myLabel.title.toLowerCase()}'),
                      if (theirLabel != null) _Chip('Calls you their ${theirLabel.title.toLowerCase()}'),
                      if (myLabel == null && theirLabel == null) _Chip(couple ? '💞 Couple' : '✨ Best friends'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _Action(
                          icon: Icons.chat_bubble_outline_rounded,
                          label: 'Message',
                          onTap: () => context.push('/chat'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _Action(
                          icon: Icons.call_outlined,
                          label: 'Call',
                          onTap: () {
                            // Already on a call: back to it, never a second one.
                            if (CallScreen.isOpen) return CallScreen.bringBack();
                            hapticSoft();
                            unawaited(context.push('/call'));
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _Action(
                          icon: Icons.favorite_border_rounded,
                          label: 'Send',
                          onTap: () => context.push('/send'),
                        ),
                      ),
                    ],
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
                const PageSectionTitle('How they are'),
                _InfoCard(
                  children: [
                    _InfoRow(
                      leading: Text(mood?.emoji ?? '🙂', style: const TextStyle(fontSize: 22)),
                      title: mood == null ? 'No mood today' : mood.label,
                      subtitle: mood == null
                          ? '$shownName hasn’t set one today'
                          : 'Set ${timeAgo(mood.updatedAt, now)}',
                    ),
                    if (status != null && status.text.isNotEmpty)
                      _InfoRow(
                        leading: const Icon(Icons.format_quote_rounded),
                        title: status.text,
                        subtitle: 'Status · ${timeAgo(status.updatedAt, now)}',
                      ),
                    if (partner != null) _TheirTime(timezone: partner.timezone, name: shownName, now: now),
                  ],
                ),
                const PageSectionTitle('You two'),
                _InfoCard(
                  children: [
                    _InfoRow(
                      leading: const Icon(Icons.favorite_rounded),
                      title: days != null
                          ? '$days day${days == 1 ? '' : 's'} ${couple ? 'together' : 'as friends'}'
                          : 'Connected on Duosy',
                      subtitle: days != null && pair.anniversary != null
                          ? 'Since ${DateFormat('d MMMM yyyy').format(pair.anniversary!)}'
                          : 'Since ${DateFormat('d MMMM yyyy').format(pair.pairedAt)}',
                    ),
                    _InfoRow(
                      leading: const Text('🔥', style: TextStyle(fontSize: 20)),
                      title: '${pair.streak.count} day streak',
                      subtitle: pair.streak.best > pair.streak.count
                          ? 'Best: ${pair.streak.best} days'
                          : 'Your best yet',
                    ),
                    if (pair.lastMetAt case final met?)
                      _InfoRow(
                        leading: const Icon(Icons.people_outline_rounded),
                        title: 'Last together',
                        subtitle: DateFormat('d MMMM yyyy').format(met),
                      ),
                  ],
                ),
                const SizedBox(height: Space.m),
                _InfoCard(
                  children: [
                    _InfoRow(
                      leading: const Icon(Icons.edit_outlined),
                      title: 'Nickname & what you call each other',
                      subtitle: 'In relationship settings',
                      onTap: () => context.push('/relationship'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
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

/// Their local time, and how far it is from yours when it differs.
class _TheirTime extends StatelessWidget {
  const _TheirTime({required this.timezone, required this.name, required this.now});

  final String timezone;
  final String name;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final theirs = wallClockIn(timezone, now);
    final mine = DateTime(now.year, now.month, now.day, now.hour, now.minute, now.second);
    // Rounded to the quarter hour (zones like India's are 30 minutes off).
    final diffMin = (theirs.difference(mine).inMinutes / 15).round() * 15;
    final String subtitle;
    if (diffMin == 0) {
      subtitle = 'Same time as you';
    } else {
      final h = diffMin.abs() ~/ 60;
      final m = diffMin.abs() % 60;
      final span = [if (h > 0) '$h h', if (m > 0) '$m min'].join(' ');
      subtitle = '$span ${diffMin > 0 ? 'ahead of' : 'behind'} you';
    }
    final night = theirs.hour >= 22 || theirs.hour < 7;
    return _InfoRow(
      leading: Icon(night ? Icons.bedtime_outlined : Icons.schedule_rounded),
      title: 'It’s ${DateFormat.jm().format(theirs)} for $name',
      subtitle: subtitle,
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(color: context.cc.accentTint, borderRadius: BorderRadius.circular(999)),
    child: Text(text, style: context.tt.labelMedium?.copyWith(fontWeight: FontWeight.w700)),
  );
}

class _Action extends StatelessWidget {
  const _Action({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: context.cc.accentTint,
    borderRadius: BorderRadius.circular(18),
    child: InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          children: [
            Icon(icon, color: context.cs.primary),
            const SizedBox(height: 4),
            Text(label, style: context.tt.labelMedium?.copyWith(fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    ),
  );
}

/// A white card of info rows, separated by hairlines.
class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(Radii.card),
        boxShadow: dark ? null : softCardShadow,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          children: [
            for (var i = 0; i < children.length; i++) ...[
              children[i],
              if (i < children.length - 1)
                Divider(height: 1, indent: 16, endIndent: 16, color: context.cs.outlineVariant.withValues(alpha: 0.5)),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.leading, required this.title, required this.subtitle, this.onTap});

  final Widget leading;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: context.cc.accentTint, borderRadius: BorderRadius.circular(12)),
            child: IconTheme(
              data: IconThemeData(color: context.cs.primary, size: 20),
              child: leading,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                Text(subtitle, style: context.tt.bodySmall?.copyWith(color: context.cc.muted)),
              ],
            ),
          ),
          if (onTap != null) const Icon(Icons.chevron_right_rounded),
        ],
      ),
    ),
  );
}
