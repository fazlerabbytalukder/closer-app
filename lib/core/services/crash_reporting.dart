import 'dart:async';

import 'package:closer_app/core/data/firebase/firebase_setup.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// Sends crashes to Firebase Crashlytics. Call once after Firebase is set up.
///
/// Only release/profile builds on the real project report, so debug runs
/// and emulator testing don't fill the dashboard (and debug builds keep
/// Flutter's normal red-screen and console errors). Native crashes are
/// caught by the Crashlytics SDK itself.
///
/// Never stops the app from starting: if Crashlytics itself fails (seen on
/// the first launch after an update, when its plugin wasn't ready yet), the
/// app runs without crash reports this time.
Future<void> initCrashReporting() async {
  final FirebaseCrashlytics crashlytics;
  const enabled = !kDebugMode && !useFirebaseEmulator;
  try {
    crashlytics = FirebaseCrashlytics.instance;
    await crashlytics.setCrashlyticsCollectionEnabled(enabled);
  } on Object catch (e) {
    debugPrint('Crashlytics unavailable: $e');
    return;
  }
  if (!enabled) return;

  // Errors inside Flutter (build, layout, gestures).
  FlutterError.onError = crashlytics.recordFlutterFatalError;
  // Everything else that escapes: async errors, platform channels.
  PlatformDispatcher.instance.onError = (error, stack) {
    unawaited(crashlytics.recordError(error, stack, fatal: true));
    return true;
  };
  // The uid (not name or email) lets a report be matched to a support
  // request; it changes on sign-in and is cleared on sign-out.
  FirebaseAuth.instance.authStateChanges().listen((user) {
    unawaited(crashlytics.setUserIdentifier(user?.uid ?? ''));
  });
}
