import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/services/notification_preview.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class NotificationPreviewScreen extends ConsumerStatefulWidget {
  const NotificationPreviewScreen({super.key});

  @override
  ConsumerState<NotificationPreviewScreen> createState() => _NotificationPreviewScreenState();
}

class _NotificationPreviewScreenState extends ConsumerState<NotificationPreviewScreen> {
  late NotificationPreview _mode = NotificationPreviews.read(ref.read(prefsProvider));
  bool _saving = false;

  Future<void> _save(NotificationPreview mode) async {
    if (_saving || mode == _mode) return;
    setState(() => _saving = true);
    final prefs = ref.read(prefsProvider);
    final l10n = context.l10n;
    try {
      // The server must acknowledge the per-token policy before success is
      // shown: a queued offline Firestore write can't protect OS-rendered FCM.
      await ref.read(backendProvider).updateNotificationPreview(mode).timeout(const Duration(seconds: 12));
      await NotificationPreviews.save(prefs, mode, l10n);
      if (mounted) setState(() => _mode = mode);
    } on Object {
      if (mounted) showToast(context, l10n.previewSaveFailed);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: Column(
        children: [
          PlainPageHeader(title: l10n.previewTitle),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              children: [
                Text(l10n.previewHint, style: context.tt.bodyMedium),
                const SizedBox(height: 16),
                for (final mode in NotificationPreview.values)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Semantics(
                      selected: _mode == mode,
                      inMutuallyExclusiveGroup: true,
                      child: CloserCard(
                        onTap: _saving ? null : () => _save(mode),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(switch (mode) {
                                    NotificationPreview.full => l10n.previewFull,
                                    NotificationPreview.name => l10n.previewName,
                                    NotificationPreview.generic => l10n.previewGeneric,
                                  }, style: context.tt.titleMedium),
                                  const SizedBox(height: 6),
                                  Text(switch (mode) {
                                    NotificationPreview.full => l10n.previewFullHint,
                                    NotificationPreview.name => l10n.previewNameHint,
                                    NotificationPreview.generic => l10n.previewGenericHint,
                                  }, style: context.tt.bodyMedium?.copyWith(color: context.cc.muted)),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 26,
                              height: 26,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: context.cs.primary, width: 2),
                                color: _mode == mode ? context.cs.primary : null,
                              ),
                              child: _mode == mode
                                  ? const AppIcon(AppIcons.check, color: Colors.white, size: 18)
                                  : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                if (_saving) Semantics(liveRegion: true, child: Text(l10n.previewSaving)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
