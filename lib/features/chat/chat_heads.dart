import 'dart:io';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/services/notification_preview.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/offline_bar.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/features/chat/chat_screen.dart';
import 'package:closer_app/features/lock/app_lock_gate.dart';
import 'package:closer_bubbles/closer_bubbles.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Messenger-style chat heads: the partner's chat notification carries an
/// Android bubble (Android 11+), and tapping the bubble opens the chat in a
/// small window over any app ([BubbleChatApp]).
abstract final class ChatHeads {
  /// User setting (Settings → Notifications), on by default.
  static const prefKey = 'chat_heads';

  static bool enabled(SharedPreferences prefs) => prefs.getBool(prefKey) ?? true;

  /// Shows the partner's message as a chat head. Returns false when chat
  /// heads don't apply (off, iOS, Android 10 and older), so the caller
  /// shows a plain notification instead.
  static Future<bool> notify(
    SharedPreferences prefs, {
    required String name,
    String? photo,
    String? message,
    String? messageId,
    bool expand = false,
  }) async {
    if (kIsWeb || !Platform.isAndroid || !enabled(prefs)) return false;
    if (await NotificationPreviews.load() != NotificationPreview.full) return false;
    if (!await ChatBubbles.isSupported()) return false;
    final l10n = backgroundL10n(prefs);
    return await ChatBubbles.show(
      name: name,
      avatarPath: await _avatarFile(photo),
      message: message,
      messageId: messageId,
      expand: expand,
      you: l10n.chatYou,
      tapToChat: l10n.content('Tap to chat 💬'),
      channelName: l10n.content('Chat & goodnights'),
    );
  }

  /// A local copy of the partner's photo for the bubble icon.
  static Future<String?> _avatarFile(String? photo) async {
    if (photo == null || photo.isEmpty) return null;
    if (!photo.startsWith('http')) return File(photo).existsSync() ? photo : null;
    try {
      final file = File('${(await getTemporaryDirectory()).path}/bubble_avatar_${photo.hashCode.toUnsigned(32)}.jpg');
      if (file.existsSync()) return file.path;
      final client = HttpClient()..connectionTimeout = const Duration(seconds: 10);
      try {
        final res = await (await client.getUrl(Uri.parse(photo))).close().timeout(const Duration(seconds: 15));
        if (res.statusCode != HttpStatus.ok) return null;
        await res.pipe(file.openWrite());
        return file.path;
      } finally {
        client.close();
      }
    } on Object catch (e) {
      debugPrint('Chat head avatar: $e');
      return null;
    }
  }
}

/// The app that runs inside the chat head (`main(['bubble'])`): just the
/// chat, no tabs or onboarding.
class BubbleChatApp extends ConsumerWidget {
  const BubbleChatApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(pairModeProvider);
    final me = ref.watch(meProvider);
    final paired = me.value?.pairId != null;
    AppTheme.useHeadingFontFor(languageOnScreen(ref.watch(appLanguageProvider)).name);
    return MaterialApp(
      title: 'Duosy',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(Brightness.light, mode),
      darkTheme: AppTheme.build(Brightness.dark, mode),
      themeMode: ref.watch(themeModeProvider),
      localizationsDelegates: const [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
      locale: ref.watch(appLanguageProvider)?.locale,
      // Only languages whose text is all translated (AppLanguage.ready):
      // otherwise a German phone gets German pickers around English screens.
      supportedLocales: [for (final l in AppLanguage.available) l.locale],
      // An empty chat here reads as "no internet", not "they sent nothing".
      builder: (context, child) => StatusBarIcons(
        child: AppLockGate(child: OfflineBar(child: child ?? const SizedBox.shrink())),
      ),
      home: paired
          ? const ChatScreen(inBubble: true)
          : me.isLoading
          ? const Scaffold(body: SafeArea(child: ChatSkeleton()))
          : Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(context.l10n.bubbleNotPaired, textAlign: TextAlign.center),
                ),
              ),
            ),
    );
  }
}
