import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/services/usage_metrics.dart';
import 'package:closer_app/core/services/widget_bridge.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

final usageMetricsServiceProvider = Provider<UsageMetrics>((ref) => UsageMetrics.instance);

/// Available before pairing as well as in Privacy; opting in is never needed
/// to continue onboarding or use any feature.
class UsageMetricsSetting extends ConsumerStatefulWidget {
  const UsageMetricsSetting({super.key, this.pairing = false});
  final bool pairing;

  @override
  ConsumerState<UsageMetricsSetting> createState() => _UsageMetricsSettingState();
}

class _UsageMetricsSettingState extends ConsumerState<UsageMetricsSetting> {
  bool _busy = false;

  Future<void> _set(bool enabled) async {
    if (_busy) return;
    setState(() => _busy = true);
    final metrics = ref.read(usageMetricsServiceProvider);
    final saved = await metrics.setConsent(enabled);
    if (saved && enabled) {
      unawaited(
        metrics.startSession().then((_) async {
          if (widget.pairing) await metrics.milestone(UsageMilestone.pairingStarted);
          await WidgetBridge.installedCount();
        }),
      );
    }
    if (!mounted) return;
    setState(() => _busy = false);
    if (!saved) showToast(context, context.l10n.metricsSaveFailed);
  }

  @override
  Widget build(BuildContext context) {
    final on = ref.watch(prefsProvider).getBool(UsageMetrics.consentKey) ?? false;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(context.l10n.metricsTitle, style: context.tt.titleSmall)),
              const SizedBox(width: 12),
              Semantics(
                label: context.l10n.metricsTitle,
                child: Switch(value: on, onChanged: _busy ? null : _set),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(context.l10n.metricsBody, style: context.tt.bodySmall?.copyWith(color: context.cc.muted)),
        ],
      ),
    );
  }
}
