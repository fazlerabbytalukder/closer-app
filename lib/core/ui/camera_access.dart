import 'dart:async';

import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart';

/// The phone said no to the camera (image_picker's "camera_access_denied").
bool isCameraDenied(Object e) => e is PlatformException && e.code == 'camera_access_denied';

/// Explains the camera is off for Duosy and offers to open Settings, where
/// it's turned back on (Android won't ask again once it's been refused).
Future<void> showCameraDenied(BuildContext context) async {
  final open = await showSoftDialog(
    context,
    icon: const AppIcon(AppIcons.noPhotography),
    title: context.l10n.cameraOffTitle,
    body: context.l10n.cameraOffBody,
    ok: context.l10n.commonOpenSettings,
  );
  if (open ?? false) unawaited(Geolocator.openAppSettings());
}
