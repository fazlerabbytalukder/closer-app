import 'package:closer_app/core/services/widget_contract.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:home_widget/home_widget.dart';

@immutable
class WidgetDeviceStatus {
  const WidgetDeviceStatus({this.notifications, this.batteryExempt, this.backgroundRestricted, this.powerSave});

  factory WidgetDeviceStatus.fromMap(Map<Object?, Object?> data) => WidgetDeviceStatus(
    notifications: data['notifications'] as bool?,
    batteryExempt: data['batteryExempt'] as bool?,
    backgroundRestricted: data['backgroundRestricted'] as bool?,
    powerSave: data['powerSave'] as bool?,
  );

  final bool? notifications;
  final bool? batteryExempt;
  final bool? backgroundRestricted;
  final bool? powerSave;
}

abstract final class WidgetDiagnostics {
  static const channel = MethodChannel('app.closer/widget_diagnostics');
  static const _deadline = Duration(seconds: 5);

  static Future<WidgetDeviceStatus> readStatus() async {
    final data = await channel.invokeMapMethod<Object?, Object?>('status').timeout(_deadline);
    if (data == null) throw StateError('Widget diagnostics unavailable');
    return WidgetDeviceStatus.fromMap(data);
  }

  static Future<DateTime?> lastUpdate() async {
    final value = await HomeWidget.getWidgetData<String>(WidgetKeys.lastDataUpdateAt).timeout(_deadline);
    if (value == null || value.isEmpty) return null;
    return DateTime.fromMillisecondsSinceEpoch(int.parse(value));
  }

  static Future<bool> openSettings({required bool battery}) async {
    try {
      return await channel
              .invokeMethod<bool>(battery ? 'openBatterySettings' : 'openNotificationSettings')
              .timeout(_deadline) ??
          false;
    } on Object {
      return false;
    }
  }
}
