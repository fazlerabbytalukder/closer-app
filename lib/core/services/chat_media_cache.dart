import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

/// Chat media downloads itself as it arrives, like Messenger: the partner's
/// voice notes and snaps are saved on the phone in the background (photos go
/// into the image cache), so a tap plays or opens at once instead of loading
/// first.
///
/// Copies live in the app's cache folder. A snap's copy is dropped once it
/// can't be opened anymore, and anything no longer in the chat (deleted,
/// disappeared) is cleared out.
///
/// With no connection nothing spins: the chat shows a download button
/// ([waiting]) instead, and everything still missing downloads by itself
/// as soon as the connection is back (and again a little later after a
/// failed try).
abstract final class ChatMediaCache {
  /// How many of the latest messages are looked at for downloads.
  static const recent = 40;

  static Directory? _dir;
  static final _files = <String, File>{};
  static final _inFlight = <String, Future<File?>>{};
  static final _photosWarmed = <String>{};
  static final _photosReady = <String>{};
  static DateTime _lastPrune = DateTime(0);

  /// 0..1 of each download running now.
  static final _progress = <String, double>{};

  /// Ticks whenever a download moves on or ends: the chat redraws its
  /// progress rings from [progressOf] / [isReady].
  static final changes = ValueNotifier<int>(0);

  static void _changed() => changes.value++;

  /// How far [ref] has downloaded (null: not downloading now).
  static double? progressOf(String? ref) => ref == null ? null : _progress[ref];

  /// Downloading now (or waiting its turn).
  static bool isLoading(String? ref) => ref != null && (_inFlight.containsKey(ref) || _progress.containsKey(ref));

  /// On the phone, ready to open at once: a voice note or snap file, or a
  /// photo in the image cache.
  static bool isReady(String? ref) => ref != null && (_photosReady.contains(ref) || cached(ref) != null);

  /// When the last download of each ref failed (no connection, gone).
  static final _failedAt = <String, DateTime>{};

  /// The last try failed and nothing is on its way: the chat offers a retry.
  static bool failed(String? ref) => ref != null && _failedAt.containsKey(ref) && !isLoading(ref);

  /// Not here and not coming right now (no connection, or the last try
  /// failed): the chat shows a download button, not a spinner. It still
  /// downloads by itself once the connection is back.
  static bool waiting(String? ref) => ref != null && !isReady(ref) && !isLoading(ref) && (!online.value || failed(ref));

  /// Whether the phone has a network (Wi-Fi / mobile data). True until
  /// known, and where it can't be told (tests).
  static final online = ValueNotifier<bool>(true);

  /// Everything asked for (ref → is a photo), so it can be fetched again
  /// when the connection comes back.
  static final _wanted = <String, bool>{};
  static CloserBackend? _backend;
  // Watched for the life of the app (the cache is app-wide).
  // ignore: cancel_subscriptions
  static StreamSubscription<List<ConnectivityResult>>? _net;

  /// Failed tries in a row, for the wait before the next automatic one.
  static final _fails = <String, int>{};
  static final _retryTimers = <String, Timer>{};

  static bool _isOnline(List<ConnectivityResult> r) => r.any((c) => c != ConnectivityResult.none);

  /// Starts following the network ([online]); once is enough.
  static void watchNetwork() => _watchNetwork();

  static void _watchNetwork() {
    if (_net != null) return;
    try {
      _net = Connectivity().onConnectivityChanged.listen(_setOnline, onError: (Object _) {});
      unawaited(Connectivity().checkConnectivity().then(_setOnline, onError: (Object _) {}));
    } on Object catch (e) {
      debugPrint('chat media network watch: $e');
    }
  }

  static void _setOnline(List<ConnectivityResult> r) => setOnline(online: _isOnline(r));

  /// The network came or went (from connectivity_plus; tests call it too).
  @visibleForTesting
  static void setOnline({required bool online}) {
    final on = online;
    if (on == ChatMediaCache.online.value) return;
    ChatMediaCache.online.value = on;
    _changed();
    if (on) retryAll();
  }

  /// Back online: everything still missing downloads now.
  static void retryAll() {
    final backend = _backend;
    if (backend == null) return;
    for (final e in [..._wanted.entries]) {
      ensure(backend, e.key, photo: e.value, force: true);
    }
  }

  static void _noteResult(String ref, {required bool ok}) {
    _retryTimers.remove(ref)?.cancel();
    if (ok) {
      _failedAt.remove(ref);
      _fails.remove(ref);
      _wanted.remove(ref);
      return;
    }
    _failedAt[ref] = DateTime.now();
    // Try again by itself after a while (30 s, doubling up to 5 min) while
    // there's a connection; going back online tries at once anyway.
    final n = _fails[ref] = (_fails[ref] ?? 0) + 1;
    final wait = Duration(seconds: (30 * (1 << (n - 1).clamp(0, 4))).clamp(30, 300));
    _retryTimers[ref] = Timer(wait, () {
      _retryTimers.remove(ref);
      final backend = _backend;
      final photo = _wanted[ref];
      if (backend != null && photo != null && online.value) ensure(backend, ref, photo: photo, force: true);
    });
  }

  /// No answer, or no data for this long: the download has stalled.
  static const _stall = Duration(seconds: 20);

  /// Downloads [ref] now if it isn't here or on its way. Photos go to the
  /// image cache. With no connection it doesn't try (it's remembered and
  /// fetched once the connection is back); after a failed try it waits a
  /// little before trying again by itself; [force] (a tap) tries at once.
  static void ensure(CloserBackend backend, String? ref, {required bool photo, bool force = false}) {
    if (ref == null || isReady(ref) || isLoading(ref)) return;
    _backend = backend;
    _wanted[ref] = photo;
    _watchNetwork();
    if (!force && !online.value) return;
    final failedAt = _failedAt[ref];
    if (!force && failedAt != null && DateTime.now().difference(failedAt) < const Duration(seconds: 30)) return;
    unawaited(photo ? _warmPhoto(backend, ref) : fetch(backend, ref));
  }

  static Future<Directory> _folder() async =>
      _dir ??= await Directory('${(await getApplicationCacheDirectory()).path}/chat_media').create(recursive: true);

  static String _fileName(String ref) => ref.replaceAll(RegExp('[^A-Za-z0-9._-]'), '_');

  /// The copy of [ref] on this phone, if it's here already (no waiting).
  static File? cached(String? ref) {
    if (ref == null) return null;
    final f = _files[ref];
    if (f != null && f.existsSync()) return f;
    final dir = _dir;
    if (dir == null) return null;
    final onDisk = File('${dir.path}/${_fileName(ref)}');
    if (onDisk.existsSync() && onDisk.lengthSync() > 0) return _files[ref] = onDisk;
    return null;
  }

  /// The copy of [ref] on this phone, downloading it first if needed. Null
  /// when it can't be had (gone, or no connection).
  static Future<File?> fetch(CloserBackend backend, String ref) {
    final hit = cached(ref);
    if (hit != null) return Future.syncValue(hit);
    return _inFlight.putIfAbsent(ref, () async {
      try {
        final dir = await _folder();
        final file = File('${dir.path}/${_fileName(ref)}');
        if (file.existsSync() && file.lengthSync() > 0) return _files[ref] = file;
        final src = await backend.resolveImage(ref);
        if (src == null) return null;
        if (!src.startsWith('http')) {
          // Already a file on this phone (the offline demo, your own send).
          final local = File(src.startsWith('file://') ? Uri.parse(src).toFilePath() : src);
          return local.existsSync() ? _files[ref] = local : null;
        }
        _progress[ref] = 0;
        _changed();
        final client = http.Client();
        try {
          // A stalled download (Wi-Fi to mobile, a dead connection) fails
          // instead of spinning forever: then it's retried like any failure.
          final res = await client.send(http.Request('GET', Uri.parse(src))).timeout(_stall);
          if (res.statusCode != 200) return null;
          final total = res.contentLength ?? 0;
          // Written aside first, so a half download is never played.
          // Its own name per engine: the chat head and the app can fetch the
          // same file at once, and one mustn't cut the other's short.
          final part = File('${file.path}.$_engineTag.part');
          final sink = part.openWrite();
          var got = 0;
          var shown = 0;
          try {
            await for (final chunk in res.stream.timeout(_stall)) {
              sink.add(chunk);
              got += chunk.length;
              final pct = total > 0 ? (got * 100 ~/ total) : 0;
              if (pct != shown) {
                shown = pct;
                _progress[ref] = got / total;
                _changed();
              }
            }
          } finally {
            await sink.close();
          }
          if (got == 0) {
            await part.delete();
            return null;
          }
          await part.rename(file.path);
          return _files[ref] = file;
        } finally {
          client.close();
        }
      } on Object catch (e) {
        debugPrint('chat media download ($ref): $e');
        return null;
      } finally {
        _progress.remove(ref);
        // Every successful path keeps its copy in _files.
        _noteResult(ref, ok: _files.containsKey(ref));
        unawaited(
          Future<void>(() {
            unawaited(_inFlight.remove(ref));
            _changed();
          }),
        );
      }
    });
  }

  /// Media open on screen right now (a snap playing): never deleted from
  /// under the player. The viewer forgets it itself when it closes.
  static final inUse = <String>{};

  /// Signing out: every downloaded voice note, snap and photo goes, so the
  /// next account on this phone can't find the last one's on disk.
  static Future<void> clearAll() async {
    for (final t in _retryTimers.values) {
      t.cancel();
    }
    _retryTimers.clear();
    _wanted.clear();
    _files.clear();
    _photosWarmed.clear();
    _photosReady.clear();
    _progress.clear();
    try {
      final dir = await _folder();
      if (dir.existsSync()) await dir.delete(recursive: true);
    } on Object catch (e) {
      debugPrint('chat media clear: $e');
    }
    _dir = null;
    try {
      await DefaultCacheManager().emptyCache();
    } on Object catch (e) {
      debugPrint('image cache clear: $e');
    }
    _changed();
  }

  /// Drops this phone's copy of [ref] (a snap used up, a deleted message).
  /// Only copies this cache made are deleted, never a file it was handed.
  static Future<void> forget(String? ref) async {
    if (ref == null) return;
    // Nothing more to fetch for it.
    _wanted.remove(ref);
    _retryTimers.remove(ref)?.cancel();
    if (inUse.contains(ref)) return;
    final f = _files.remove(ref);
    final dir = _dir;
    if (f == null || dir == null || !f.path.startsWith(dir.path)) return;
    try {
      if (f.existsSync()) await f.delete();
    } on Object catch (e) {
      debugPrint('chat media forget ($ref): $e');
    }
  }

  /// Downloads what just came in: the newest voice notes (both of you) and
  /// the partner's snaps and photos. Drops copies of snaps that can't be
  /// opened anymore, and (now and then) anything no longer in the chat.
  static void sync(CloserBackend backend, List<ChatMessage> messages, String me) {
    // Finds copies saved in an earlier run, for [cached].
    if (_dir == null) unawaited(_folder().then((_) => _changed()));
    final now = DateTime.now();
    final start = messages.length > recent ? messages.length - recent : 0;
    for (final m in messages.sublist(start).reversed) {
      final ref = m.mediaPath;
      if (ref == null || m.pending) continue;
      if (m.isDeleted || m.hiddenFor.contains(me) || m.isExpired(now) || (m.isSnap && m.snapUsedUp)) {
        unawaited(forget(ref));
        continue;
      }
      final theirs = m.senderId != me;
      // (A failed one isn't hammered: it's tried again after a pause.)
      if (m.type == MessageType.voice || (m.isSnap && theirs)) {
        ensure(backend, ref, photo: false);
      } else if (m.type == MessageType.photo && theirs) {
        ensure(backend, ref, photo: true);
      }
    }
    if (now.difference(_lastPrune) > const Duration(minutes: 10) && messages.isNotEmpty) {
      _lastPrune = now;
      unawaited(_prune({for (final m in messages) ?m.mediaPath}));
    }
  }

  /// Loads a photo into the image cache the chat draws from, so it shows
  /// without the blurred stand-in.
  static Future<void> _warmPhoto(CloserBackend backend, String ref) async {
    if (!_photosWarmed.add(ref)) return;
    _progress[ref] = 0;
    _changed();
    try {
      final url = await backend.resolveImage(ref);
      if (url == null) {
        _photosWarmed.remove(ref);
        return;
      }
      if (!url.startsWith('http')) {
        // A file on this phone already.
        _photosReady.add(ref);
        return;
      }
      final stream = CachedNetworkImageProvider(url).resolve(ImageConfiguration.empty);
      final done = Completer<void>();
      late final ImageStreamListener listener;
      var shown = -1;
      listener = ImageStreamListener(
        (_, _) {
          stream.removeListener(listener);
          _photosReady.add(ref);
          if (!done.isCompleted) done.complete();
        },
        onChunk: (e) {
          final total = e.expectedTotalBytes ?? 0;
          if (total <= 0) return;
          final pct = e.cumulativeBytesLoaded * 100 ~/ total;
          if (pct == shown) return;
          shown = pct;
          _progress[ref] = e.cumulativeBytesLoaded / total;
          _changed();
        },
        onError: (_, _) {
          stream.removeListener(listener);
          _photosWarmed.remove(ref);
          // Don't leave a broken (e.g. empty, cut-off) copy in the cache.
          CachedNetworkImage.evictFromCache(url).ignore();
          if (!done.isCompleted) done.complete();
        },
      );
      stream.addListener(listener);
      await done.future;
    } on Object catch (e) {
      _photosWarmed.remove(ref);
      debugPrint('chat photo warm-up ($ref): $e');
    } finally {
      _progress.remove(ref);
      _noteResult(ref, ok: _photosReady.contains(ref));
      _changed();
    }
  }

  /// This engine among those sharing the folder (the app, the chat head).
  static final _engineTag = DateTime.now().microsecondsSinceEpoch.toRadixString(36);

  /// Deletes copies of media no longer in the chat.
  static Future<void> _prune(Set<String> keep) async {
    try {
      final dir = await _folder();
      final keepNames = {
        for (final r in {...keep, ...inUse}) _fileName(r),
      };
      await for (final e in dir.list()) {
        if (e is! File) continue;
        final name = e.uri.pathSegments.last;
        if (keepNames.contains(name)) continue;
        // A download going on (maybe the other engine's): left alone unless
        // it's been sitting there long enough to be a leftover.
        if (name.endsWith('.part')) {
          final fresh = DateTime.now().difference(e.lastModifiedSync()) < const Duration(minutes: 10);
          if (fresh) continue;
        }
        _files.removeWhere((_, f) => f.path == e.path);
        await e.delete();
      }
    } on Object catch (e) {
      debugPrint('chat media prune: $e');
    }
  }
}
