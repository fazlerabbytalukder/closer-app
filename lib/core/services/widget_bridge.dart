import 'dart:async';
import 'dart:io';

import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/usage_metrics.dart';
import 'package:closer_app/core/services/widget_contract.dart';
import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

/// Snapshot of everything the home-screen widgets show.
@immutable
class WidgetSnapshot {
  const WidgetSnapshot({
    required this.paired,
    this.language = 'en',
    this.partnerName = '',
    this.mode = PairMode.couple,
    this.latestImage,
    this.latestHasImage = false,
    this.latestItemId,
    this.latestType,
    this.latestCaption = '',
    this.latestSentAt,
    this.heartUntil,
    this.partnerMood = '',
    this.themeId = WidgetThemes.classic,
    this.trialThemeId = '',
    this.trialUntil,
    this.countdown,
    this.nextCountdown,
    this.streak = 0,
    this.plantStage = 0,
    this.plantHealth = PlantHealth.healthy,
    this.tapEmoji = '',
    this.lastMetAt,
    this.memoryImage,
    this.memoryId,
    this.alwaysMessage = '',
    this.alwaysMessageUntil,
    this.alwaysDailyLine = '',
  });

  final bool paired;

  /// The app's language: the widgets' own words follow it, not the phone's.
  final String language;
  final String partnerName;
  final PairMode mode;

  /// Local path or URL of the partner's latest thumbnail.
  final String? latestImage;

  /// The latest item has a picture, even if [latestImage] couldn't be
  /// resolved right now (offline).
  final bool latestHasImage;
  final String? latestItemId;
  final ItemType? latestType;
  final String latestCaption;
  final DateTime? latestSentAt;
  final DateTime? heartUntil;
  final String partnerMood;
  final String themeId;

  /// A Plus theme tried after an ad, shown instead of [themeId] until
  /// [trialUntil]; the widget checks the time itself, so it goes back
  /// even if the app isn't opened.
  final String trialThemeId;
  final DateTime? trialUntil;
  final Countdown? countdown;

  /// The countdown after [countdown].
  final Countdown? nextCountdown;
  final int streak;
  final int plantStage;
  final PlantHealth plantHealth;
  final String tapEmoji;

  // "Always with me" widget.
  final DateTime? lastMetAt;

  /// Local path or URL of today's memory photo thumbnail.
  final String? memoryImage;
  final String? memoryId;
  final String alwaysMessage;

  /// A tap's message: when it gives way to [alwaysDailyLine].
  final DateTime? alwaysMessageUntil;
  final String alwaysDailyLine;
}

/// Writes widget state for the native Kotlin Glance widgets through
/// `home_widget` and asks them to redraw (plan section 5).
abstract final class WidgetBridge {
  static String? _lastFingerprint;

  static Future<Directory> _widgetDir() async {
    final base = await getApplicationSupportDirectory();
    final dir = Directory('${base.path}/widget');
    await dir.create(recursive: true);
    return dir;
  }

  /// Copies (or downloads) the latest thumbnail to a widget-owned file so the
  /// widget keeps working even if the original is deleted. A file staged
  /// before (by the push handler, or an earlier run) is used as it is, so
  /// [source] may be null offline.
  static Future<String> _stageImage(String? source, String itemId, {String prefix = 'latest_'}) async {
    final dir = await _widgetDir();
    final target = File('${dir.path}/$prefix$itemId.jpg');
    if (!target.existsSync()) {
      if (source == null) throw StateError('no image to stage for $itemId yet');
      if (source.startsWith('http')) {
        final res = await http.get(Uri.parse(source));
        if (res.statusCode != 200) throw HttpException('thumb ${res.statusCode}');
        await target.writeAsBytes(res.bodyBytes);
      } else {
        await File(source).copy(target.path);
      }
      // Remove older thumbnails of the same kind.
      for (final f in dir.listSync().whereType<File>()) {
        if (f.path != target.path && f.uri.pathSegments.last.startsWith(prefix)) {
          try {
            f.deleteSync();
          } on Object {
            // ignore
          }
        }
      }
    }
    return target.path;
  }

  static Future<void> sync(WidgetSnapshot s) async {
    if (!Platform.isAndroid) return;
    final fingerprint = [
      s.paired,
      s.language,
      s.partnerName,
      s.mode,
      s.latestItemId,
      s.latestCaption,
      s.heartUntil?.millisecondsSinceEpoch,
      s.partnerMood,
      s.themeId,
      s.trialThemeId,
      s.trialUntil?.millisecondsSinceEpoch,
      s.countdown?.id,
      s.countdown?.title,
      s.countdown?.nextOccurrence(DateTime.now()),
      s.countdown?.emoji,
      s.nextCountdown?.id,
      s.nextCountdown?.title,
      s.nextCountdown?.nextOccurrence(DateTime.now()),
      s.nextCountdown?.emoji,
      s.streak,
      s.plantStage,
      s.plantHealth,
      s.tapEmoji,
      s.lastMetAt?.millisecondsSinceEpoch,
      s.memoryId,
      s.alwaysMessage,
      s.alwaysMessageUntil?.millisecondsSinceEpoch,
      s.alwaysDailyLine,
    ].join('|');
    if (fingerprint == _lastFingerprint) return;
    _lastFingerprint = fingerprint;
    final elapsed = Stopwatch()..start();

    // A photo that couldn't be fetched (offline) is tried again on the next
    // sync, even when nothing else changed.
    var retry = false;
    try {
      var latestPath = '';
      if (s.latestItemId != null && (s.latestHasImage || s.latestImage != null)) {
        try {
          latestPath = await _stageImage(s.latestImage, s.latestItemId!);
        } on Object catch (e) {
          retry = true;
          debugPrint('Widget image staging failed: $e');
        }
      }
      var memoryPath = '';
      if (s.memoryId != null) {
        try {
          memoryPath = await _stageImage(s.memoryImage, s.memoryId!, prefix: 'memory_');
        } on Object catch (e) {
          retry = true;
          debugPrint('Widget memory staging failed: $e');
        }
      }
      final cd = s.countdown;
      final next = s.nextCountdown;
      final data = <String, Object>{
        WidgetKeys.partnerName: s.partnerName,
        WidgetKeys.mode: s.mode.name,
        WidgetKeys.latestPath: latestPath,
        WidgetKeys.latestType: s.latestType?.name ?? '',
        WidgetKeys.latestCaption: s.latestCaption,
        WidgetKeys.latestSentAt: s.latestSentAt?.millisecondsSinceEpoch.toString() ?? '',
        WidgetKeys.heartUntil: s.heartUntil?.millisecondsSinceEpoch.toString() ?? '',
        WidgetKeys.partnerMood: s.partnerMood,
        WidgetKeys.language: s.language,
        WidgetKeys.themeId: s.themeId,
        WidgetKeys.trialThemeId: s.trialThemeId,
        WidgetKeys.trialThemeUntil: s.trialUntil?.millisecondsSinceEpoch.toString() ?? '',
        WidgetKeys.countdownTitle: cd?.title ?? '',
        WidgetKeys.countdownEmoji: cd?.emoji ?? '',
        WidgetKeys.countdownDate: cd == null ? '' : dayKey(cd.nextOccurrence(DateTime.now())),
        WidgetKeys.countdownNextTitle: next?.title ?? '',
        WidgetKeys.countdownNextEmoji: next?.emoji ?? '',
        WidgetKeys.countdownNextDate: next == null ? '' : dayKey(next.nextOccurrence(DateTime.now())),
        WidgetKeys.streakCount: s.streak.toString(),
        WidgetKeys.plantStage: s.plantStage.toString(),
        WidgetKeys.plantHealth: s.plantHealth.name,
        WidgetKeys.tapEmoji: s.tapEmoji,
        WidgetKeys.lastMetAt: s.lastMetAt?.millisecondsSinceEpoch.toString() ?? '',
        WidgetKeys.alwaysPhotoPath: memoryPath,
        WidgetKeys.alwaysMessage: s.alwaysMessage,
        WidgetKeys.alwaysMessageUntil: s.alwaysMessageUntil?.millisecondsSinceEpoch.toString() ?? '',
        WidgetKeys.alwaysDailyLine: s.alwaysDailyLine,
      };
      await HomeWidget.saveWidgetData<bool>(WidgetKeys.paired, s.paired);
      for (final e in data.entries) {
        await HomeWidget.saveWidgetData<String>(e.key, e.value as String);
      }
      await recordDataUpdate();
      final refreshed = await updateAll();
      if (s.paired && s.latestType == ItemType.photo && latestPath.isNotEmpty) {
        unawaited(UsageMetrics.instance.photoReady(s.latestSentAt));
      }
      unawaited(
        UsageMetrics.instance.timing(
          MeasuredWork.widgetUpdate,
          retry || !refreshed ? WorkOutcome.partial : WorkOutcome.success,
          elapsed.elapsed,
        ),
      );
      if (retry) _lastFingerprint = null;
    } on Object catch (e) {
      unawaited(UsageMetrics.instance.timing(MeasuredWork.widgetUpdate, WorkOutcome.error, elapsed.elapsed));
      _lastFingerprint = null;
      debugPrint('Widget sync failed: $e');
    }
  }

  /// Record data writes only: a redraw of cached data isn't a fresh sync.
  static Future<void> recordDataUpdate() async {
    try {
      await HomeWidget.saveWidgetData<String>(
        WidgetKeys.lastDataUpdateAt,
        DateTime.now().millisecondsSinceEpoch.toString(),
      );
    } on Object catch (error) {
      // Diagnostics must not stop widget redraws or a push notification.
      debugPrint('Widget update timestamp unavailable (${error.runtimeType})');
    }
  }

  static Future<bool> updateAll() async {
    var success = true;
    for (final r in WidgetReceivers.all) {
      try {
        if (await HomeWidget.updateWidget(qualifiedAndroidName: r) == false) success = false;
      } on Object catch (e) {
        success = false;
        debugPrint('updateWidget($r) failed: $e');
      }
    }
    return success;
  }

  /// Clears widget data on sign-out / unpair (plan section 12).
  static Future<void> clear() async {
    if (!Platform.isAndroid) return;
    _lastFingerprint = null;
    await sync(const WidgetSnapshot(paired: false));
    try {
      final dir = await _widgetDir();
      if (dir.existsSync()) await dir.delete(recursive: true);
    } on Object {
      // ignore
    }
  }

  static Future<bool> canPin() async {
    if (!Platform.isAndroid) return false;
    try {
      return await HomeWidget.isRequestPinWidgetSupported() ?? false;
    } on Object {
      return false;
    }
  }

  static Future<void> requestPin(String receiver) => HomeWidget.requestPinWidget(qualifiedAndroidName: receiver);

  static Future<int> installedCount() async {
    if (!Platform.isAndroid) return 0;
    try {
      final count = (await HomeWidget.getInstalledWidgets()).length;
      if (count > 0) unawaited(UsageMetrics.instance.milestone(UsageMilestone.widgetInstalled));
      return count;
    } on Object {
      return 0;
    }
  }

  /// Which of [WidgetReceivers.all] are on the home screen.
  static Future<Set<String>> installedReceivers() async {
    if (!Platform.isAndroid) return const {};
    try {
      final names = [for (final w in await HomeWidget.getInstalledWidgets()) w.androidClassName ?? ''];
      final installed = {
        for (final r in WidgetReceivers.all)
          // Android names it without the package: ".widgets.PlantWidgetReceiver".
          if (names.any((n) => n.endsWith(r.substring(r.lastIndexOf('.'))))) r,
      };
      if (installed.isNotEmpty) unawaited(UsageMetrics.instance.milestone(UsageMilestone.widgetInstalled));
      return installed;
    } on Object {
      return const {};
    }
  }

  /// Whether the widget of this [receiver] is on the home screen.
  static Future<bool> isInstalled(String receiver) async => (await installedReceivers()).contains(receiver);

  static Future<Uri?> initialLaunchUri() async {
    try {
      return await HomeWidget.initiallyLaunchedFromHomeWidget();
    } on Object {
      return null;
    }
  }

  static Stream<Uri?> get clicks => HomeWidget.widgetClicked;
}
