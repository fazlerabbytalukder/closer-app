import 'dart:async';
import 'dart:io';

import 'package:closer_app/core/models/models.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Which newer emoji this phone can draw. Older Android phones show an empty
/// box for emoji added after their system font: only those are swapped for a
/// look-alike (drawableEmoji), and the server does the same in its
/// notifications to this phone (registerFcmToken).
abstract final class EmojiSupport {
  static const _channel = MethodChannel('app.closer/emoji');
  static const _key = 'undrawable_emoji';

  /// The emoji this phone can't draw, written together ('' when it draws
  /// them all, null while unknown).
  static String? missing;

  /// Last answer first (background isolates can't ask the phone), then the
  /// phone itself, which may have been updated since.
  static Future<void> load({SharedPreferences? prefs}) async {
    if (!Platform.isAndroid) return;
    SharedPreferences? p;
    try {
      p = prefs ?? await SharedPreferences.getInstance();
      final saved = p.getString(_key);
      if (saved != null) _use(saved);
    } on Object catch (e) {
      debugPrint('EmojiSupport prefs: $e');
    }
    try {
      final list = await _channel
          .invokeListMethod<String>('missing', newerEmoji.toList())
          .timeout(const Duration(seconds: 2));
      if (list == null) return;
      final found = list.join();
      _use(found);
      await p?.setString(_key, found);
    } on MissingPluginException {
      // A background isolate: the saved answer stands.
    } on Object catch (e) {
      debugPrint('EmojiSupport: $e');
    }
  }

  /// Newer emoji the bundled Noto Color Emoji (AppTheme.emojiFallback) has
  /// no picture for: the app can't draw them on any phone, so they are
  /// always swapped (in this phone's notifications too, which is harmless).
  static const _notInBundledFont = {0x1fac9};

  static void _use(String chars) {
    missing = chars;
    setUndrawableEmoji({...chars.runes.where(newerEmojiSwaps.containsKey), ..._notInBundledFont});
  }
}
