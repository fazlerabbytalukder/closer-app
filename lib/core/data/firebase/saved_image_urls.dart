import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Download addresses of stored photos, kept on the phone. The image cache
/// files a photo under its address, so without it a photo already on the
/// phone couldn't be shown offline after a restart (looking the address up
/// needs the network). An address stays valid for as long as the file is
/// there.
class SavedImageUrls {
  SavedImageUrls({Future<SharedPreferences>? prefs}) : _prefs = prefs ?? SharedPreferences.getInstance();

  static const _key = 'image_urls_v1';

  /// The newest this many are kept.
  static const max = 3000;

  final Future<SharedPreferences> _prefs;
  Map<String, String>? _urls;
  Timer? _save;

  Future<Map<String, String>> _load() async {
    final have = _urls;
    if (have != null) return have;
    final urls = <String, String>{};
    try {
      final raw = (await _prefs).getString(_key);
      if (raw != null) {
        final m = jsonDecode(raw);
        if (m is Map) {
          for (final e in m.entries) {
            if (e.key is String && e.value is String) urls[e.key as String] = e.value as String;
          }
        }
      }
    } on Object catch (e) {
      debugPrint('saved image urls: $e');
    }
    return _urls ??= urls;
  }

  Future<String?> get(String path) async => (await _load())[path];

  Future<void> put(String path, String url) async {
    final urls = await _load();
    if (urls[path] == url) return;
    urls
      ..remove(path)
      ..[path] = url; // newest last
    while (urls.length > max) {
      urls.remove(urls.keys.first);
    }
    // Many photos resolve at once (a grid): one write for all of them.
    _save?.cancel();
    _save = Timer(const Duration(seconds: 2), () => unawaited(_write(urls)));
  }

  Future<void> forget(String path) async {
    final urls = await _load();
    if (urls.remove(path) != null) await _write(urls);
  }

  Future<void> clear() async {
    _save?.cancel();
    _urls = {};
    try {
      await (await _prefs).remove(_key);
    } on Object catch (_) {}
  }

  Future<void> _write(Map<String, String> urls) async {
    try {
      await (await _prefs).setString(_key, jsonEncode(urls));
    } on Object catch (e) {
      debugPrint('saved image urls: $e');
    }
  }
}
