import 'dart:async';

import 'package:closer_app/app/app.dart';
import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/backend_factory.dart';
import 'package:closer_app/core/services/calls.dart';
import 'package:closer_app/core/services/emoji_support.dart';
import 'package:closer_app/core/services/notifications.dart';
import 'package:closer_app/features/chat/chat_heads.dart';
import 'package:closer_app/features/lock/app_lock_gate.dart';
import 'package:closer_app/features/onboarding/intro_screens.dart';
import 'package:flutter/services.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Backend selection:
///   flutter run                                      → real Firebase (default)
///   flutter run --dart-define=CLOSER_BACKEND=local   → on-device demo
///
/// `main(['bubble'])` is the chat head (Android bubble, see
/// ChatBubbleActivity): it shows only the chat.
Future<void> main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  final bubble = args.contains('bubble');
  if (bubble) {
    await _start(bubble: true);
    return;
  }
  // Paint the branded splash on the very first frame, then do the slow
  // startup work (backend, prefs, notifications) behind it.
  runApp(const _BootSplash());
  // Count the splash's minimum time from when it is actually on screen.
  WidgetsBinding.instance.addPostFrameCallback((_) => SplashGate.started = DateTime.now());
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await _start(bubble: false);
}

Future<void> _start({required bool bubble}) async {
  final prefs = await SharedPreferences.getInstance();
  // Before anything is read: which emoji to swap, and the server is told
  // (with the push token) for its notifications.
  await EmojiSupport.load(prefs: prefs);
  // Must be registered before runApp (plan 5.3) when Firebase is used.
  final backend = await createBackend();
  if (!bubble) await NotificationService.instance.init();
  if (!bubble && !backend.isSimulated) {
    // Declining a call while the app is closed.
    unawaited(FlutterCallkitIncoming.onBackgroundMessage(callkitBackgroundHandler).catchError((Object e) {
      debugPrint('callkit background: $e');
    }));
  }

  runApp(
    ProviderScope(
      overrides: [backendProvider.overrideWithValue(backend), prefsProvider.overrideWithValue(prefs)],
      child: AppLockWatch(child: bubble ? const BubbleChatApp() : const CloserApp()),
    ),
  );
}

/// The splash on its own, shown while [_start] runs. The real app then
/// opens on `/splash` too, so the hand-over is seamless.
class _BootSplash extends StatelessWidget {
  const _BootSplash();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}
