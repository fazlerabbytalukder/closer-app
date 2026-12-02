import 'dart:async';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';

/// A trail of what a call did, for Crashlytics. Steps are breadcrumbs that
/// come with the next report; problems are non-fatal reports of their own,
/// so a call that failed on someone's phone can be looked at afterwards.
/// Only call ids, phases and error codes: no names, numbers or audio.
/// (Crashlytics only sends from release builds, see crash_reporting.dart.)
abstract final class CallLog {
  static void step(String what) {
    debugPrint('call: $what');
    try {
      unawaited(FirebaseCrashlytics.instance.log('call: $what'));
    } on Object catch (_) {
      // Firebase not set up (tests, the offline demo).
    }
  }

  static void problem(String what, Object error, [StackTrace? stack]) {
    step('$what: $error');
    try {
      unawaited(
        FirebaseCrashlytics.instance.recordError(
          error,
          stack ?? StackTrace.current,
          reason: 'call: $what',
        ),
      );
    } on Object catch (_) {}
  }
}

/// A call problem that isn't an exception of its own (audio never came,
/// Agora reported an error code).
class CallProblem implements Exception {
  const CallProblem(this.message);

  final String message;

  @override
  String toString() => 'CallProblem: $message';
}
