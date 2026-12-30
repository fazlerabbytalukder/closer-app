import 'dart:async';
import 'dart:io';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/app_lock.dart';
import 'package:closer_app/core/services/chat_media_cache.dart';
import 'package:closer_app/core/services/notifications.dart';
import 'package:closer_app/core/services/widget_bridge.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/loader.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/call/call_alerts_help.dart';
import 'package:closer_app/features/chat/chat_heads.dart';
import 'package:closer_bubbles/closer_bubbles.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Notifications per type, quiet hours, appearance (F13).
/// Same look as the Me tab: white pill header, a pink relationship card,
/// white groups of rows with tinted icon tiles, and a theme picker.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(meProvider).value;
    final themeMode = ref.watch(themeModeProvider);
    final prefs = me?.notificationPrefs ?? const NotificationPrefs();
    final backend = ref.read(backendProvider);
    void update(NotificationPrefs p) => runAction(context, () => backend.updateNotificationPrefs(p));
    final quiet = prefs.quietStart != null;

    String hour(int h) => '${h.toString().padLeft(2, '0')}:00';

    Future<int?> pickHour(int initial) async {
      final t = await showTimePicker(
        context: context,
        initialTime: TimeOfDay(hour: initial, minute: 0),
      );
      return t?.hour;
    }

    void setQuiet(bool v) => update(prefs.copyWith(quietStart: () => v ? 22 : null, quietEnd: () => v ? 8 : null));

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const PlainPageHeader(title: 'Settings', boxed: true),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
              children: [
                const _SettingsTitle('Relationship'),
                _TintCardRow(
                  icon: AppIcons.favorite,
                  tone: SoftTone.pink,
                  title: 'Relationship type, labels & anniversary',
                  subtitle: [
                    if (ref.watch(myLabelForPartnerProvider) case final l?)
                      '${l.emoji} ${l.title}'
                    else if (ref.watch(pairModeProvider) == PairMode.couple)
                      '💑 Couple'
                    else
                      '👯 Best friends',
                    if (ref.watch(pairModeProvider) == PairMode.friends)
                      'Nickname, friends since'
                    else
                      'Nickname, together since',
                  ].join(' · '),
                  onTap: () => context.push('/relationship'),
                ),
                const _SettingsTitle('Notifications'),
                _SettingsGroup(
                  children: [
                    _SettingsRow(
                      icon: AppIcons.touchApp,
                      tone: SoftTone.pink,
                      title: 'Thinking-of-you taps',
                      trailing: SoftSwitch(
                        value: prefs.taps,
                        onChanged: (v) => update(prefs.copyWith(taps: v)),
                      ),
                      onTap: () => update(prefs.copyWith(taps: !prefs.taps)),
                    ),
                    _SettingsRow(
                      icon: AppIcons.help,
                      tone: SoftTone.yellow,
                      title: 'Daily question',
                      trailing: SoftSwitch(
                        value: prefs.questions,
                        onChanged: (v) => update(prefs.copyWith(questions: v)),
                      ),
                      onTap: () => update(prefs.copyWith(questions: !prefs.questions)),
                    ),
                    _SettingsRow(
                      icon: AppIcons.chatBubble,
                      tone: SoftTone.violet,
                      title: 'Chat & goodnights',
                      trailing: SoftSwitch(
                        value: prefs.chat,
                        onChanged: (v) => update(prefs.copyWith(chat: v)),
                      ),
                      onTap: () => update(prefs.copyWith(chat: !prefs.chat)),
                    ),
                    if (Platform.isAndroid) const _ChatHeadsTile(),
                    _SettingsRow(
                      icon: AppIcons.eco,
                      tone: SoftTone.mint,
                      title: 'Plant & calendar reminders',
                      trailing: SoftSwitch(
                        value: prefs.reminders,
                        onChanged: (v) => update(prefs.copyWith(reminders: v)),
                      ),
                      onTap: () => update(prefs.copyWith(reminders: !prefs.reminders)),
                    ),
                    const _SettingsRow(
                      icon: AppIcons.photo,
                      tone: SoftTone.blue,
                      title: 'Photos, notes & doodles',
                      subtitle: 'Always delivered to your widget. Change the sound in Android settings.',
                      aside: _SmallTag('Always on'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _SettingsGroup(
                  children: [
                    _SettingsRow(
                      icon: AppIcons.bedtime,
                      tone: SoftTone.violet,
                      title: 'Quiet hours',
                      subtitle: quiet
                          ? '${hour(prefs.quietStart!)} – ${hour(prefs.quietEnd!)} · widget still updates silently'
                          : 'Pause notifications at night',
                      trailing: SoftSwitch(value: quiet, onChanged: setQuiet),
                      onTap: () => setQuiet(!quiet),
                    ),
                    if (quiet)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                        child: Row(
                          children: [
                            Expanded(
                              child: _HourButton(
                                label: 'From',
                                value: hour(prefs.quietStart!),
                                onTap: () async {
                                  final h = await pickHour(prefs.quietStart!);
                                  if (h == null || !context.mounted) return;
                                  // The same hour both ends would silence nothing.
                                  if (h == prefs.quietEnd) {
                                    return showHint(context, 'Pick a start different from the end');
                                  }
                                  update(prefs.copyWith(quietStart: () => h));
                                },
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _HourButton(
                                label: 'To',
                                value: hour(prefs.quietEnd!),
                                onTap: () async {
                                  final h = await pickHour(prefs.quietEnd!);
                                  if (h == null || !context.mounted) return;
                                  if (h == prefs.quietStart) {
                                    return showHint(context, 'Pick an end different from the start');
                                  }
                                  update(prefs.copyWith(quietEnd: () => h));
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                _SettingsGroup(
                  children: [
                    _SettingsRow(
                      icon: AppIcons.notificationsActive,
                      tone: SoftTone.blue,
                      title: 'Allow notifications',
                      subtitle: 'Android permission',
                      trailing: const _OpenIcon(),
                      onTap: () async {
                        final asked = Stopwatch()..start();
                        final granted = await NotificationService.instance.requestPermission();
                        if (!context.mounted) return;
                        if (granted) {
                          // Turned on here after "Not now": send the push token now,
                          // not only at the next start.
                          unawaited(
                            ref.read(backendProvider).registerDevice(askPermission: false).catchError((Object e) {
                              debugPrint('registerDevice: $e');
                            }),
                          );
                          showToast(context, 'Notifications are on');
                          return;
                        }
                        // An answer this fast means Android didn't show the dialog at
                        // all (it stops asking after two "Don't allow"s, or they were
                        // turned off in settings): open the settings page instead.
                        // A slower "no" was the user's own answer in the dialog.
                        if (asked.elapsedMilliseconds > 700) {
                          showHint(context, 'Notifications are off. You can turn them on here any time.');
                          return;
                        }
                        final opened = await ChatBubbles.openNotificationSettings();
                        if (context.mounted) {
                          showHint(
                            context,
                            opened
                                ? 'Turn on “Allow notifications” for Duosy'
                                : 'Enable notifications in Android settings',
                          );
                        }
                      },
                    ),
                    if (Platform.isAndroid && AppConfig.callsEnabled)
                      _SettingsRow(
                        icon: AppIcons.call,
                        tone: SoftTone.mint,
                        title: 'Incoming call pop-up',
                        subtitle: 'Let calls show on top of the screen',
                        trailing: const _OpenIcon(),
                        onTap: () => showCallAlertsHelp(context),
                      ),
                  ],
                ),
                const _SettingsTitle('Appearance'),
                _SettingsGroup(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          for (final (i, (mode, label, icon)) in const [
                            (ThemeMode.system, 'System', AppIcons.brightnessAuto),
                            (ThemeMode.light, 'Light', AppIcons.lightMode),
                            (ThemeMode.dark, 'Dark', AppIcons.darkMode),
                          ].indexed) ...[
                            if (i > 0) const SizedBox(width: 8),
                            Expanded(
                              child: _ThemeChoice(
                                label: label,
                                icon: icon,
                                selected: themeMode == mode,
                                onTap: () => ref.read(themeModeProvider.notifier).set(mode),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(6, 12, 6, 0),
                  child: Text(
                    'Text size follows your Android font size setting.',
                    style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Asks, then signs out: widgets go blank and onboarding starts over. Used
/// by the Me screen and Privacy & data.
Future<void> confirmSignOut(BuildContext context, WidgetRef ref) async {
  final yes = await confirm(
    context,
    title: 'Sign out?',
    body: 'Your widgets will show “Open Duosy to connect” until you sign in again.',
    ok: 'Sign out',
  );
  if (!yes || !context.mounted) return;
  await signOutOfPhone(ref);
}

/// Signs out and takes what this account had on the phone with it, the app
/// lock too (its "Forgot PIN?" ends here).
Future<void> signOutOfPhone(WidgetRef ref) async {
  final backend = ref.read(backendProvider);
  final flags = ref.read(onboardingFlagsProvider.notifier);
  final lock = ref.read(appLockProvider.notifier);
  await WidgetBridge.clear();
  // Before signing out, while the account is known: its steps are kept
  // for when it signs in again.
  await flags.signedOut();
  await backend.signOut();
  await lock.turnOff();
  await _clearPhone();
}

/// What the last account left on this phone: downloaded media and
/// notifications still in the shade.
Future<void> _clearPhone() async {
  await ChatMediaCache.clearAll();
  await NotificationService.instance.cancelAll();
}

/// Asks, then deletes the account. Used by Privacy & data and, for people
/// who aren't paired, the pairing screen.
Future<void> confirmDeleteAccount(BuildContext context, WidgetRef ref) async {
  final yes = await confirm(
    context,
    title: 'Delete your account?',
    body: 'This permanently deletes your profile, everything you sent and your pairing. This cannot be undone.',
    ok: 'Delete forever',
    destructive: true,
  );
  if (!yes || !context.mounted) return;
  // Read these now: once the account is gone the router leaves this screen.
  final backend = ref.read(backendProvider);
  final flags = ref.read(onboardingFlagsProvider.notifier);
  final lock = ref.read(appLockProvider.notifier);
  final deleting = ref.read(accountDeletingProvider.notifier);
  final nav = Navigator.of(context, rootNavigator: true);
  // It can take minutes: a progress the user can't dismiss, and the router
  // holds still meanwhile, so a failure is still shown here.
  deleting.value = true;
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => const PopScope(
      canPop: false,
      child: AlertDialog(
        content: Row(
          children: [
            AppLoader(),
            SizedBox(width: 16),
            Expanded(child: Text('Deleting your account… This can take a few minutes.')),
          ],
        ),
      ),
    ),
  );
  bool ok;
  try {
    // The widgets and onboarding are reset only once it worked: resetting
    // them first moved a paired user off this screen and the delete never ran.
    ok = context.mounted && await runAction(context, backend.deleteAccount);
  } finally {
    nav.pop();
  }
  if (ok) {
    await WidgetBridge.clear();
    await flags.clear();
    await lock.turnOff();
    await _clearPhone();
  }
  deleting.value = false;
}

/// Exports the memories (of [pairId], or the current pair) and opens the
/// download link or the share sheet. Also used after unpairing (pairing_screens).
Future<void> exportAndShareMemories(BuildContext context, CloserBackend backend, {String? pairId}) async {
  // It takes minutes on the server: one at a time, and say it's under way.
  if (_exporting) {
    showToast(context, 'Your export is still being made. It opens when it’s ready.', icon: AppIcons.hourglassTop);
    return;
  }
  _exporting = true;
  showToast(
    context,
    'Making your export… This can take a few minutes. It opens when it’s ready.',
    icon: AppIcons.hourglassTop,
  );
  String? path;
  bool ok;
  try {
    ok = await runAction(context, () async => path = await backend.exportMemories(pairId: pairId));
  } finally {
    _exporting = false;
  }
  if (!ok || path == null) return;
  if (path!.startsWith('http')) {
    // Opens even if you've moved to another screen meanwhile.
    await launchUrl(Uri.parse(path!), mode: LaunchMode.externalApplication);
    return;
  }
  if (!context.mounted) return;
  final dir = Directory(path!);
  final files = dir.existsSync() ? dir.listSync().whereType<File>().map((f) => XFile(f.path)).toList() : <XFile>[];
  if (files.isEmpty) {
    showHint(context, 'Nothing to export yet');
    return;
  }
  await SharePlus.instance.share(ShareParams(files: files, text: 'Duosy memories export'));
}

bool _exporting = false;

/// Privacy & data: export, unpair, delete account, sign out (F13, plan 12).
class PrivacyScreen extends ConsumerWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final backend = ref.read(backendProvider);
    final name = ref.watch(partnerNameProvider);
    final paired = ref.watch(pairProvider).value != null;

    Future<void> export() => exportAndShareMemories(context, backend);

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const PlainPageHeader(title: 'Privacy & data', boxed: true),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
              children: [
                _PrivacyPromise(partner: name),
                const _SettingsTitle('On this phone'),
                _SettingsGroup(
                  children: [
                    _SettingsRow(
                      icon: AppIcons.lock,
                      tone: SoftTone.mint,
                      title: 'App lock',
                      subtitle: ref.watch(appLockProvider).on ? 'On' : 'Ask for a PIN to open Duosy',
                      trailing: const _Chevron(),
                      onTap: () => context.push('/app-lock'),
                    ),
                  ],
                ),
                if (paired) ...[
                  const _SettingsTitle('Your memories'),
                  _SettingsGroup(
                    children: [
                      _SettingsRow(
                        icon: AppIcons.download,
                        tone: SoftTone.mint,
                        title: 'Export our memories',
                        subtitle: 'Photos + a JSON file',
                        trailing: const _Chevron(),
                        onTap: export,
                      ),
                      _SettingsRow(
                        icon: AppIcons.linkOff,
                        tone: SoftTone.yellow,
                        title: 'Unpair from $name',
                        subtitle: 'Shared memories are deleted after 7 days',
                        trailing: const _Chevron(),
                        onTap: () async {
                          final yes = await confirm(
                            context,
                            title: 'Unpair from $name?',
                            body:
                                'Your shared memories, questions, countdowns and plant are deleted after 7 days. Until then you can both still export them, or pair again with each other to keep everything. $name will be notified.',
                            ok: 'Unpair',
                            destructive: true,
                          );
                          if (!yes || !context.mounted) return;
                          final ok = await runAction(context, backend.unpair);
                          if (ok) await WidgetBridge.clear();
                        },
                      ),
                    ],
                  ),
                ],
                const _SettingsTitle('Account'),
                _SettingsGroup(
                  children: [
                    _SettingsRow(
                      icon: AppIcons.logout,
                      tone: SoftTone.violet,
                      title: 'Sign out',
                      trailing: const _Chevron(),
                      onTap: () => confirmSignOut(context, ref),
                    ),
                    _SettingsRow(
                      icon: AppIcons.delete,
                      tone: SoftTone.red,
                      title: 'Delete my account',
                      subtitle: 'Permanently, with everything you sent',
                      titleColor: context.cs.error,
                      trailing: const _Chevron(),
                      onTap: () => confirmDeleteAccount(context, ref),
                    ),
                  ],
                ),
                const _SettingsTitle('Legal'),
                _SettingsGroup(
                  children: [
                    _SettingsRow(
                      icon: AppIcons.policy,
                      tone: SoftTone.blue,
                      title: 'Privacy policy',
                      trailing: const _OpenIcon(),
                      onTap: () => launchUrl(AppConfig.privacyUrl),
                    ),
                    _SettingsRow(
                      icon: AppIcons.description,
                      tone: SoftTone.violet,
                      title: 'Terms of use',
                      trailing: const _OpenIcon(),
                      onTap: () => launchUrl(AppConfig.termsUrl),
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
}

/// Lavender-to-pink card: the privacy promise with a shield and short facts.
class _PrivacyPromise extends StatelessWidget {
  const _PrivacyPromise({required this.partner});

  final String partner;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final ink = dark ? Colors.white : Brand.ink;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: dark
            ? null
            : const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFEFE9FF), Color(0xFFFFE3F0)],
              ),
        color: dark ? SoftTone.violet.fill(context) : null,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: dark ? Colors.white12 : Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: AppIcon(AppIcons.shield, size: 23, color: dark ? Colors.white : Brand.royal),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Text('Private by design', style: context.tt.titleMedium?.copyWith(fontSize: 19, color: ink)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'No public profiles, no search, no strangers. Only you and $partner can see what you share. '
            'Photo location data is removed. Data is encrypted in transit and at rest (not end-to-end).',
            style: context.tt.bodyMedium?.copyWith(
              height: 1.5,
              fontWeight: FontWeight.w600,
              color: ink.withValues(alpha: 0.78),
            ),
          ),
          const SizedBox(height: 12),
          const Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              _FactPill(icon: AppIcons.personOff, label: 'No strangers'),
              _FactPill(icon: AppIcons.locationOff, label: 'No photo location'),
              _FactPill(icon: AppIcons.lock, label: 'Encrypted'),
            ],
          ),
        ],
      ),
    );
  }
}

class _FactPill extends StatelessWidget {
  const _FactPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      height: 28,
      padding: const EdgeInsets.fromLTRB(9, 0, 12, 0),
      decoration: ShapeDecoration(color: dark ? Colors.white12 : Colors.white, shape: const StadiumBorder()),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(icon, size: 14, color: dark ? Colors.white : Brand.royal),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontFamily: AppTheme.fontFamily,
              fontWeight: FontWeight.w700,
              fontSize: 12,
              color: dark ? Colors.white : Brand.ink,
            ),
          ),
        ],
      ),
    );
  }
}

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const PlainPageHeader(title: 'Help & feedback', boxed: true),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
              children: [
                const _HelpHero(),
                const _SettingsTitle('Common questions'),
                const _Faq(
                  q: 'How fast do photos arrive?',
                  a: 'Usually within a few seconds. Some phones delay background work to save battery — see “Widget not updating?”.',
                  tone: SoftTone.blue,
                  icon: AppIcons.bolt,
                ),
                if (AppConfig.monetizationEnabled)
                  const _Faq(
                    q: 'Is Duosy Plus shared?',
                    a: 'Yes. One subscription covers both of you. If you unpair, Plus stays with whoever bought it.',
                    tone: SoftTone.yellow,
                    icon: AppIcons.workspacePremium,
                  ),
                const _Faq(
                  q: 'How do we connect?',
                  a: 'One of you taps “Invite your person” and sends the 6-character code (or link). The other taps “I have a code” and enters it. You’re connected as soon as the code is accepted, as a couple or as best friends, whichever the inviter chose. You can change the relationship type later in Settings → Relationship.',
                  tone: SoftTone.violet,
                  icon: AppIcons.link,
                ),
                const _Faq(
                  q: 'What counts for the streak?',
                  a: 'Sending something, a heart tap, or answering the daily question. A day counts when you both do something.',
                  tone: SoftTone.pink,
                  icon: AppIcons.localFireDepartment,
                ),
                const _Faq(
                  q: 'Can I change my person?',
                  a: 'Unpair in Privacy & data, then invite someone new.',
                  tone: SoftTone.mint,
                  icon: AppIcons.swapHoriz,
                ),
                const _SettingsTitle('Get in touch'),
                _SettingsGroup(
                  children: [
                    _SettingsRow(
                      icon: AppIcons.flag,
                      tone: SoftTone.red,
                      title: 'Report a problem',
                      subtitle: 'Tell us what went wrong',
                      trailing: const _OpenIcon(),
                      onTap: () => launchUrl(Uri.parse('https://duosy-f5bc2.web.app/#contact')),
                    ),
                    _SettingsRow(
                      icon: AppIcons.star,
                      tone: SoftTone.yellow,
                      title: 'Rate Duosy',
                      subtitle: 'It really helps us grow',
                      trailing: const _OpenIcon(),
                      onTap: () => launchUrl(
                        Uri.parse('https://play.google.com/store/apps/details?id=com.duosy.app'),
                        mode: LaunchMode.externalApplication,
                      ),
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
}

/// Pink card with the mascot at the top of Help & feedback.
class _HelpHero extends StatelessWidget {
  const _HelpHero();

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x80FF5C9E), blurRadius: 30, offset: Offset(0, 16), spreadRadius: -14)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: ColoredBox(
          color: const Color(0xFFFF9CCB),
          child: Stack(
            children: [
              Positioned(
                right: -6,
                bottom: -30,
                child: IgnorePointer(
                  child: Image.asset('assets/together/streak_mascot.png', width: 100, height: 110)
                      .animate(onPlay: loopUnlessStill(context, reverse: true))
                      .moveY(begin: 0, end: -4, duration: 1800.ms, curve: Curves.easeInOut),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 104, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('How can we help?', style: context.tt.titleMedium?.copyWith(fontSize: 21, color: Brand.ink)),
                    const SizedBox(height: 6),
                    Text(
                      'Quick answers below, or write to us. We read every message.',
                      style: context.tt.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 1.45,
                        color: Brand.ink.withValues(alpha: 0.75),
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

/// White question card; tap to open the answer.
class _Faq extends StatefulWidget {
  const _Faq({required this.q, required this.a, required this.tone, required this.icon});

  final String q;
  final String a;
  final SoftTone tone;
  final IconData icon;

  @override
  State<_Faq> createState() => _FaqState();
}

class _FaqState extends State<_Faq> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DecoratedBox(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), boxShadow: dark ? null : _settingsGlow),
        child: Material(
          color: context.cc.card,
          borderRadius: BorderRadius.circular(24),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => setState(() => _open = !_open),
            child: AnimatedSize(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        IconTile(icon: widget.icon, tone: widget.tone, size: 40, filled: true),
                        const SizedBox(width: 13),
                        Expanded(
                          child: Text(
                            widget.q,
                            style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700, fontSize: 14),
                          ),
                        ),
                        AnimatedRotation(
                          turns: _open ? 0.5 : 0,
                          duration: const Duration(milliseconds: 240),
                          child: AppIcon(AppIcons.keyboardArrowDown, color: context.cs.onSurface),
                        ),
                      ],
                    ),
                    if (_open)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(53, 10, 8, 4),
                        child: Text(
                          widget.a,
                          style: context.tt.bodyMedium?.copyWith(height: 1.5, color: context.cc.muted),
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

/// "Widget not updating?" with device-specific battery steps (plan 5.4).
/// Figma "widget not updating screen": pink note with the mascot, a violet
/// refresh button and one tinted card per phone brand that opens its steps.
class WidgetHelpScreen extends StatelessWidget {
  const WidgetHelpScreen({super.key});

  static const _oems = <(String, List<String>, SoftTone)>[
    (
      'Samsung (One UI)',
      [
        'Settings → Apps → Duosy → Battery → Unrestricted',
        'Settings → Battery → Background usage limits → remove Duosy from “Sleeping apps”',
      ],
      SoftTone.violet,
    ),
    (
      'Xiaomi / Redmi / POCO (HyperOS, MIUI)',
      [
        'Settings → Apps → Manage apps → Duosy → Autostart: On',
        'Battery saver → No restrictions',
        'In Recents, long-press Duosy → lock it',
      ],
      SoftTone.pink,
    ),
    (
      'Oppo / Realme / OnePlus (ColorOS)',
      ['Settings → Battery → Duosy → Allow background activity', 'Settings → Apps → Duosy → Auto launch: On'],
      SoftTone.mint,
    ),
    (
      'Vivo (Funtouch / OriginOS)',
      [
        'Settings → Battery → Background power consumption → Duosy: Allow',
        'i Manager → App manager → Autostart → Duosy: On',
      ],
      SoftTone.yellow,
    ),
    (
      'Huawei / Honor (EMUI, MagicOS)',
      ['Settings → Battery → App launch → Duosy → Manage manually, enable all three'],
      SoftTone.blue,
    ),
    ('Google Pixel & others', ['Settings → Apps → Duosy → App battery usage → Unrestricted'], SoftTone.violet),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const PlainPageHeader(title: 'Widget not updating?', boxed: true),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              children: [
                const _WidgetHelpNote().animate().fadeIn(duration: 400.ms).slideY(begin: 0.06, end: 0),
                const SizedBox(height: 12),
                PillButton(
                  label: 'Refresh my widgets now',
                  icon: AppIcons.refresh,
                  height: 54,
                  onPressed: () async {
                    await WidgetBridge.updateAll();
                    if (context.mounted) showToast(context, 'Widgets refreshed');
                  },
                ).animate().fadeIn(delay: 80.ms, duration: 400.ms),
                const SizedBox(height: 12),
                for (final (i, (name, steps, tone)) in _oems.indexed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _OemCard(
                      name: name,
                      steps: steps,
                      tone: tone,
                    ).animate().fadeIn(delay: (120 + i * 50).ms, duration: 400.ms).slideY(begin: 0.08, end: 0),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 6, 4, 0),
                  child: Text(
                    'Still stuck? Remove the widget and add it again, or restart your phone. Opening Duosy always refreshes the widget.',
                    style: context.tt.bodySmall?.copyWith(fontSize: 13, height: 1.5, color: context.cc.muted),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Pink explainer card with the mascot peeking up from the corner.
class _WidgetHelpNote extends StatelessWidget {
  const _WidgetHelpNote();

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        boxShadow: dark
            ? null
            : const [BoxShadow(color: Color(0x80FF5C9E), blurRadius: 30, offset: Offset(0, 16), spreadRadius: -14)],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(26),
        child: ColoredBox(
          color: const Color(0xFFFF9CCB),
          child: Stack(
            children: [
              Positioned(
                right: -8,
                bottom: -34,
                child: IgnorePointer(
                  child: Image.asset('assets/together/streak_mascot.png', width: 96, height: 105)
                      .animate(onPlay: loopUnlessStill(context, reverse: true))
                      .moveY(begin: 0, end: -4, duration: 1800.ms, curve: Curves.easeInOut),
                ),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(19, 20, 92, 20),
                child: Text(
                  'Some phones pause apps in the background to save battery, which can delay your widget. '
                  'These steps fix it on most devices:',
                  style: TextStyle(
                    fontFamily: AppTheme.fontFamily,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    height: 1.6,
                    color: Brand.ink,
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

/// Tinted card for one phone brand; tap to show its battery steps.
class _OemCard extends StatefulWidget {
  const _OemCard({required this.name, required this.steps, required this.tone});

  final String name;
  final List<String> steps;
  final SoftTone tone;

  @override
  State<_OemCard> createState() => _OemCardState();
}

class _OemCardState extends State<_OemCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final ink = dark ? Colors.white : Brand.ink;
    return Material(
      color: widget.tone.fill(context),
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => setState(() => _open = !_open),
        child: AnimatedSize(
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 38),
                  child: Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: dark ? Colors.white12 : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: AppIcon(AppIcons.smartphoneFilled, size: 19, color: dark ? Colors.white : Brand.royal),
                      ),
                      const SizedBox(width: 13),
                      Expanded(
                        child: Text(
                          widget.name,
                          style: TextStyle(
                            fontFamily: AppTheme.fontFamily,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.35,
                            color: ink,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      AnimatedRotation(
                        turns: _open ? 0.5 : 0,
                        duration: const Duration(milliseconds: 240),
                        child: AppIcon(AppIcons.keyboardArrowDown, size: 22, color: ink),
                      ),
                    ],
                  ),
                ),
                if (_open) ...[
                  const SizedBox(height: 10),
                  for (final (i, s) in widget.steps.indexed)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 22,
                            height: 22,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: dark ? Colors.white12 : Colors.white,
                            ),
                            child: Text(
                              '${i + 1}',
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontWeight: FontWeight.w700,
                                fontSize: 11,
                                color: dark ? Colors.white : widget.tone.icon,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              s,
                              style: TextStyle(
                                fontFamily: AppTheme.fontFamily,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                                height: 1.5,
                                color: ink.withValues(alpha: 0.82),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// "Chat heads": the partner's messages float over other apps as a bubble
/// (Android 11+). Hidden where bubbles aren't supported.
class _ChatHeadsTile extends ConsumerStatefulWidget {
  const _ChatHeadsTile();

  @override
  ConsumerState<_ChatHeadsTile> createState() => _ChatHeadsTileState();
}

class _ChatHeadsTileState extends ConsumerState<_ChatHeadsTile> with WidgetsBindingObserver {
  bool _supported = false;
  bool _allowed = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_refresh());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Back from the system bubble settings.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(_refresh());
  }

  Future<void> _refresh() async {
    final supported = await ChatBubbles.isSupported();
    final allowed = await ChatBubbles.areAllowed();
    if (!mounted) return;
    setState(() {
      _supported = supported;
      _allowed = allowed;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_supported) return const SizedBox.shrink();
    final prefs = ref.watch(prefsProvider);
    final on = ChatHeads.enabled(prefs);
    // Draws its own hairline: it's hidden on phones without bubbles.
    final dark = Theme.of(context).brightness == Brightness.dark;
    Future<void> set(bool v) async {
      await prefs.setBool(ChatHeads.prefKey, v);
      if (!v) await ChatBubbles.dismiss();
      setState(() {});
      if (v && !_allowed) await ChatBubbles.openSettings();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Divider(height: 1, color: dark ? Colors.white10 : const Color(0xFFEEE9F8)),
        _SettingsRow(
          icon: AppIcons.bubbleChart,
          tone: SoftTone.blue,
          title: 'Chat heads',
          subtitle: !on
              ? 'Messages float over other apps, like Messenger'
              : _allowed
              ? 'Messages float over other apps · tap to chat'
              : 'Bubbles are off for Duosy · tap “Allow”',
          aside: on && !_allowed
              ? Material(
                  color: SoftTone.violet.fill(context),
                  shape: const StadiumBorder(),
                  child: InkWell(
                    customBorder: const StadiumBorder(),
                    onTap: ChatBubbles.openSettings,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                      child: Text(
                        'Allow',
                        style: context.tt.labelMedium?.copyWith(fontWeight: FontWeight.w700, color: context.cs.primary),
                      ),
                    ),
                  ),
                )
              : null,
          trailing: SoftSwitch(value: on, onChanged: set),
          onTap: () => set(!on),
        ),
      ],
    );
  }
}

const _settingsGlow = [BoxShadow(color: Color(0x476A3DF0), blurRadius: 30, offset: Offset(0, 14), spreadRadius: -14)];

class _SettingsTitle extends StatelessWidget {
  const _SettingsTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 24, 4, 12),
    child: Text(text, style: context.tt.titleMedium?.copyWith(fontSize: 19)),
  );
}

/// White card (radius 30, violet glow) with hairlines between its rows.
class _SettingsGroup extends StatelessWidget {
  const _SettingsGroup({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: context.cc.card,
        borderRadius: BorderRadius.circular(30),
        boxShadow: dark ? null : _settingsGlow,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < children.length; i++) ...[
              // Hairlines between rows only, not above the quiet-hours pickers.
              if (i > 0 && children[i] is! Padding && children[i] is! _ChatHeadsTile)
                Divider(height: 1, color: dark ? Colors.white10 : const Color(0xFFEEE9F8)),
              children[i],
            ],
          ],
        ),
      ),
    );
  }
}

/// One row: tinted icon tile, title (and a muted line), trailing control.
class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.tone,
    required this.title,
    this.subtitle,
    this.aside,
    this.trailing,
    this.onTap,
    this.titleColor,
  });

  final IconData icon;
  final SoftTone tone;
  final String title;
  final String? subtitle;

  /// A tag or small button beside the text; under it when the text is big,
  /// so the text isn't squeezed into a thin column.
  final Widget? aside;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? titleColor;

  @override
  Widget build(BuildContext context) {
    final under = context.textGrowth > 1.15;
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 68),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          child: Row(
            children: [
              IconTile(icon: icon, tone: tone, size: 42, filled: true),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: context.tt.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: titleColor,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 1),
                      Text(subtitle!, style: context.tt.bodySmall?.copyWith(color: context.cc.muted, height: 1.35)),
                    ],
                    if (under && aside != null) ...[const SizedBox(height: 8), aside!],
                  ],
                ),
              ),
              if (!under && aside != null) ...[const SizedBox(width: 10), aside!],
              if (trailing != null) ...[const SizedBox(width: 10), trailing!],
            ],
          ),
        ),
      ),
    );
  }
}

/// Tinted card row with a white tile and a chevron (the Me tab's settings).
class _TintCardRow extends StatelessWidget {
  const _TintCardRow({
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
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 12, 14),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: dark ? Colors.white12 : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: AppIcon(icon, size: 21, color: dark ? Colors.white : tone.icon, twoTone: true),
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
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: context.tt.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: ink.withValues(alpha: 0.62),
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

class _Chevron extends StatelessWidget {
  const _Chevron();

  @override
  Widget build(BuildContext context) => AppIcon(AppIcons.chevronRight, color: context.cc.muted);
}

class _OpenIcon extends StatelessWidget {
  const _OpenIcon();

  @override
  Widget build(BuildContext context) => AppIcon(AppIcons.openInNew, size: 18, color: context.cc.muted);
}

/// Small mint tag ("Always on").
class _SmallTag extends StatelessWidget {
  const _SmallTag(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: ShapeDecoration(color: SoftTone.mint.fill(context), shape: const StadiumBorder()),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: AppTheme.fontFamily,
          fontWeight: FontWeight.w700,
          fontSize: 11,
          color: dark ? Colors.white : SoftTone.mint.icon,
        ),
      ),
    );
  }
}

/// Lavender pill for a quiet-hours bound ("From 22:00").
class _HourButton extends StatelessWidget {
  const _HourButton({required this.label, required this.value, required this.onTap});

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: SoftTone.violet.fill(context),
      shape: const StadiumBorder(),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: SizedBox(
          height: 44,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('$label ', style: context.tt.bodyMedium?.copyWith(color: context.cc.muted)),
              Text(
                value,
                style: context.tt.titleSmall?.copyWith(fontWeight: FontWeight.w700, color: context.cs.primary),
              ),
              const SizedBox(width: 4),
              AppIcon(AppIcons.expandMore, size: 18, color: context.cs.primary),
            ],
          ),
        ),
      ),
    );
  }
}

/// One of System / Light / Dark: violet when chosen, lavender otherwise.
class _ThemeChoice extends StatelessWidget {
  const _ThemeChoice({required this.label, required this.icon, required this.selected, required this.onTap});

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? Colors.white : context.cs.primary;
    return Semantics(
      selected: selected,
      button: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: selected ? Brand.royal : SoftTone.violet.fill(context),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Column(
                children: [
                  AppIcon(icon, size: 22, color: fg),
                  const SizedBox(height: 6),
                  Text(
                    label,
                    style: TextStyle(
                      fontFamily: AppTheme.fontFamily,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: fg,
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
