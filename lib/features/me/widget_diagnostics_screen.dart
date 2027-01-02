import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/services/widget_diagnostics.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/chat/chat_outbox.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final widgetDeviceStatusProvider = FutureProvider.autoDispose<WidgetDeviceStatus>(
  retry: (_, _) => null,
  (ref) => WidgetDiagnostics.readStatus(),
);
final widgetLastUpdateProvider = FutureProvider.autoDispose<DateTime?>(
  retry: (_, _) => null,
  (ref) => WidgetDiagnostics.lastUpdate(),
);

typedef SavedSendStatus = ({int waiting, int failed});

/// The queue count already includes waiting chat sends: don't count them twice.
final savedSendStatusProvider = Provider.autoDispose<AsyncValue<SavedSendStatus>>((ref) {
  final waiting = ref.watch(queuedSendsProvider);
  final failed = ref.watch(failedSendsProvider);
  final chat = ref.watch(queuedChatProvider);
  for (final state in <AsyncValue<Object?>>[waiting, failed, chat]) {
    if (state.hasError) return AsyncError(state.error!, state.stackTrace ?? StackTrace.current);
  }
  if (!waiting.hasValue || !failed.hasValue || !chat.hasValue) return const AsyncLoading();
  return AsyncData((
    waiting: waiting.value!,
    failed: failed.value!.length + chat.value!.where((q) => q.error != null).length,
  ));
});

class WidgetDiagnosticsScreen extends ConsumerStatefulWidget {
  const WidgetDiagnosticsScreen({super.key});

  @override
  ConsumerState<WidgetDiagnosticsScreen> createState() => _WidgetDiagnosticsScreenState();
}

class _WidgetDiagnosticsScreenState extends ConsumerState<WidgetDiagnosticsScreen> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _refresh);
  }

  void _refresh() {
    ref
      ..invalidate(widgetDeviceStatusProvider)
      ..invalidate(widgetLastUpdateProvider);
    // Live queue streams keep updating; retry them if a previous read failed.
    if (ref.read(queuedSendsProvider).hasError) ref.invalidate(queuedSendsProvider);
    if (ref.read(failedSendsProvider).hasError) ref.invalidate(failedSendsProvider);
    if (ref.read(queuedChatProvider).hasError) ref.invalidate(queuedChatProvider);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  Future<void> _settings({required bool battery}) async {
    final opened = await WidgetDiagnostics.openSettings(battery: battery);
    if (!opened && mounted) showToast(context, context.l10n.diagSettingsFailed);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final device = ref.watch(widgetDeviceStatusProvider);
    final lastUpdate = ref.watch(widgetLastUpdateProvider);
    final sends = ref.watch(savedSendStatusProvider);
    final status = device.value;
    Widget link(String label, VoidCallback onTap) => TextButton(
      style: TextButton.styleFrom(textStyle: context.tt.labelLarge),
      onPressed: onTap,
      child: Text(label),
    );
    String state(AsyncValue<Object?> value, String ready) => value.isLoading
        ? l10n.diagChecking
        : value.hasError
        ? l10n.diagUnknown
        : ready;
    final battery = switch (status) {
      WidgetDeviceStatus(backgroundRestricted: true) => l10n.diagBatteryRestricted,
      WidgetDeviceStatus(powerSave: true) => l10n.diagBatterySaver,
      WidgetDeviceStatus(batteryExempt: true) => l10n.diagBatteryExempt,
      WidgetDeviceStatus(batteryExempt: false) => l10n.diagBatteryOptimized,
      _ => l10n.diagUnknown,
    };
    return Scaffold(
      body: Column(
        children: [
          PlainPageHeader(title: l10n.diagTitle),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              children: [
                Text(l10n.diagIntro, style: context.tt.bodyLarge),
                const SizedBox(height: 16),
                _StatusCard(
                  title: l10n.diagLastUpdate,
                  value: state(
                    lastUpdate,
                    lastUpdate.value == null
                        ? l10n.diagNever
                        : dateAndTime('d MMM yyyy', lastUpdate.value!.toLocal(), l10n: l10n),
                  ),
                  hint: l10n.diagSyncHint,
                ),
                _StatusCard(
                  title: l10n.diagPending,
                  value: state(
                    sends,
                    sends.value == null
                        ? l10n.diagUnknown
                        : l10n.diagPendingCount(l10n.digits(sends.value!.waiting), l10n.digits(sends.value!.failed)),
                  ),
                  hint: l10n.diagQueueHint,
                  action: link(l10n.homeChat, () => context.push('/chat')),
                ),
                _StatusCard(
                  title: l10n.diagNotifications,
                  value: state(device, switch (status?.notifications) {
                    true => l10n.diagAllowed,
                    false => l10n.diagBlocked,
                    null => l10n.diagUnknown,
                  }),
                  action: link(l10n.commonOpenSettings, () => _settings(battery: false)),
                ),
                _StatusCard(
                  title: l10n.diagBattery,
                  value: state(device, battery),
                  hint: l10n.diagBatteryHint,
                  action: link(l10n.commonOpenSettings, () => _settings(battery: true)),
                ),
                PillButton(
                  label: l10n.diagRefresh,
                  icon: AppIcons.refresh,
                  onPressed: device.isLoading || lastUpdate.isLoading ? null : _refresh,
                ),
                const SizedBox(height: 8),
                link(l10n.wdHelp, () => context.push('/widget-help')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.title, required this.value, this.hint, this.action});

  final String title;
  final String value;
  final String? hint;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: CloserCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: context.tt.titleMedium),
          const SizedBox(height: 8),
          Semantics(
            liveRegion: true,
            child: Text(
              value,
              style: context.tt.bodyLarge?.copyWith(fontWeight: FontWeight.w700, color: context.cs.primary),
            ),
          ),
          if (hint != null) ...[
            const SizedBox(height: 8),
            Text(hint!, style: context.tt.bodyMedium?.copyWith(color: context.cc.muted)),
          ],
          if (action != null) ...[const SizedBox(height: 8), action!],
        ],
      ),
    ),
  );
}
