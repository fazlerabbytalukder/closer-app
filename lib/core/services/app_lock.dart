import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:closer_app/app/providers.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Android's fingerprint / face prompt (AppLockChannel.java). Everything is
/// false where there is none: the PIN always works.
abstract final class Biometrics {
  static const _channel = MethodChannel('app.closer/app_lock');

  static Future<bool> available() => _ask('canUseBiometrics');

  /// True once Android recognised them. [usePin] is the button that goes
  /// back to the PIN.
  static Future<bool> confirm(String title, {required String usePin}) =>
      _ask('authenticate', {'title': title, 'usePin': usePin});

  /// Keeps the app's picture out of the recent apps (Android 13+).
  static Future<void> hideInRecents({required bool hide}) => _ask('hideInRecents', hide);

  static Future<bool> _ask(String method, [Object? arg]) async {
    try {
      return await _channel.invokeMethod<Object?>(method, arg) == true;
    } on Object catch (e) {
      debugPrint('app lock $method: $e');
      return false;
    }
  }
}

@immutable
class AppLockState {
  const AppLockState({this.on = false, this.locked = false, this.biometrics = false, this.after = Duration.zero});

  /// A PIN is set.
  final bool on;

  /// The PIN page is up.
  final bool locked;

  /// Offer the fingerprint / face first.
  final bool biometrics;

  /// How long the app can be away before it asks again.
  final Duration after;
}

/// The lock on this phone's Duosy: a 4-digit PIN, kept only here and only as
/// a salted hash. It is about someone else picking up an unlocked phone, not
/// about encrypting anything.
class AppLock extends Notifier<AppLockState> {
  static const pinLength = 4;
  static const _hashKey = 'app_lock_hash';
  static const _saltKey = 'app_lock_salt';
  static const _biometricsKey = 'app_lock_biometrics';
  static const _afterKey = 'app_lock_after_s';
  static const _failsKey = 'app_lock_fails';
  static const _waitKey = 'app_lock_wait_until';
  static const _keys = [_hashKey, _saltKey, _biometricsKey, _afterKey, _failsKey, _waitKey];

  /// Offered on the App lock page.
  static const delays = [Duration.zero, Duration(minutes: 1), Duration(minutes: 5)];

  /// The time now (tests move it).
  @visibleForTesting
  static DateTime Function() clock = DateTime.now;

  DateTime? _leftAt;

  SharedPreferences get _prefs => ref.read(prefsProvider);

  @override
  AppLockState build() {
    ref.watch(prefsProvider);
    // Just started: locked, if there is a PIN.
    return _read(locked: true);
  }

  AppLockState _read({required bool locked}) {
    final on = _prefs.getString(_hashKey) != null;
    return AppLockState(
      on: on,
      locked: on && locked,
      biometrics: _prefs.getBool(_biometricsKey) ?? false,
      after: Duration(seconds: _prefs.getInt(_afterKey) ?? 60),
    );
  }

  static String _hash(String pin, String salt) {
    var bytes = utf8.encode('$salt:$pin');
    for (var i = 0; i < 5000; i++) {
      bytes = Uint8List.fromList(sha256.convert(bytes).bytes);
    }
    return base64.encode(bytes);
  }

  /// Turns the lock on, or changes its PIN. Not locked now: they just typed it.
  Future<void> setPin(String pin) async {
    final random = Random.secure();
    final salt = base64.encode([for (var i = 0; i < 16; i++) random.nextInt(256)]);
    await _prefs.setString(_saltKey, salt);
    await _prefs.setString(_hashKey, _hash(pin, salt));
    await _forgetFails();
    state = _read(locked: false);
  }

  Future<void> turnOff() async {
    for (final k in _keys) {
      await _prefs.remove(k);
    }
    state = _read(locked: false);
  }

  Future<void> setBiometrics({required bool on}) async {
    await _prefs.setBool(_biometricsKey, on);
    state = _read(locked: state.locked);
  }

  Future<void> setAfter(Duration d) async {
    await _prefs.setInt(_afterKey, d.inSeconds);
    state = _read(locked: state.locked);
  }

  /// How long until another PIN can be tried: a pause after every five
  /// wrong ones, longer each time. Kept over a restart.
  Duration get wait {
    final until = _prefs.getInt(_waitKey);
    if (until == null) return Duration.zero;
    final left = DateTime.fromMillisecondsSinceEpoch(until).difference(clock());
    return left.isNegative ? Duration.zero : left;
  }

  /// Whether [pin] is right. Wrong ones count towards [wait].
  Future<bool> check(String pin) async {
    final (hash, salt) = (_prefs.getString(_hashKey), _prefs.getString(_saltKey));
    if (hash == null || salt == null) return true;
    if (wait > Duration.zero) return false;
    if (_hash(pin, salt) == hash) {
      await _forgetFails();
      return true;
    }
    final fails = (_prefs.getInt(_failsKey) ?? 0) + 1;
    await _prefs.setInt(_failsKey, fails);
    if (fails % 5 == 0) {
      final seconds = min(30 * pow(2, min(fails ~/ 5 - 1, 5)).toInt(), 900);
      await _prefs.setInt(_waitKey, clock().add(Duration(seconds: seconds)).millisecondsSinceEpoch);
    }
    return false;
  }

  Future<void> _forgetFails() async {
    await _prefs.remove(_failsKey);
    await _prefs.remove(_waitKey);
  }

  void unlock() {
    _leftAt = null;
    state = _read(locked: false);
  }

  /// The app went out of sight.
  void left() => _leftAt ??= clock();

  /// It's coming back: locked if it was away for long enough (or the phone's
  /// clock was turned back meanwhile).
  void back() {
    final at = _leftAt;
    if (at == null) return;
    _leftAt = null;
    if (!state.on || state.locked) return;
    final away = clock().difference(at);
    if (away >= state.after || away.isNegative) state = _read(locked: true);
  }

  /// Reads the settings again: the app and the chat head each keep their own
  /// copy, and the PIN may have been set or removed in the other.
  Future<void> reload() async {
    await _prefs.reload();
    if (!ref.mounted) return;
    final on = _prefs.getString(_hashKey) != null;
    state = _read(locked: state.locked || (on && !state.on));
  }
}

final appLockProvider = NotifierProvider<AppLock, AppLockState>(AppLock.new);
