import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Ads facade (plan section 11).
///
/// Production wiring: `google_mobile_ads` RewardedAd + adaptive BannerAd,
/// after Google UMP consent, with server-side verification of rewards. Until
/// AdMob unit ids exist, this shows a simulated rewarded ad and a "house"
/// banner promoting Plus so the flows can be tested end to end.
abstract final class Ads {
  /// Returns true when the user earned the reward.
  static Future<bool> showRewarded(BuildContext context) async {
    final res = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const _SimulatedRewardedAd(),
    );
    return res ?? false;
  }
}

class _SimulatedRewardedAd extends StatefulWidget {
  const _SimulatedRewardedAd();

  @override
  State<_SimulatedRewardedAd> createState() => _SimulatedRewardedAdState();
}

class _SimulatedRewardedAdState extends State<_SimulatedRewardedAd> {
  int _left = 5;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_left <= 1) {
        t.cancel();
        if (mounted) Navigator.pop(context, true);
      } else {
        setState(() => _left--);
      }
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(context.l10n.adSponsored),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🎬', style: TextStyle(fontSize: 56)),
          const SizedBox(height: Space.m),
          Text(context.l10n.adRewardCountdown(context.l10n.digits(_left))),
          const SizedBox(height: Space.m),
          LinearProgressIndicator(value: (5 - _left) / 5),
        ],
      ),
      actions: [TextButton(onPressed: () => Navigator.pop(context, false), child: Text(context.l10n.adSkipNoReward))],
    );
  }
}

/// Banner slot for non-core screens only: a Duosy Plus promo (no ad
/// network). Hidden for Plus pairs.
class AdBanner extends ConsumerWidget {
  const AdBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(isPlusProvider)) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Space.s),
      child: Material(
        color: context.cs.surfaceContainer,
        borderRadius: BorderRadius.circular(Radii.small),
        child: InkWell(
          borderRadius: BorderRadius.circular(Radii.small),
          onTap: () => context.push('/paywall?from=banner'),
          child: SizedBox(
            height: 56,
            child: Row(
              children: [
                const SizedBox(width: Space.m),
                Expanded(child: Text(context.l10n.plusBanner)),
                const AppIcon(AppIcons.chevronRight),
                const SizedBox(width: Space.s),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
