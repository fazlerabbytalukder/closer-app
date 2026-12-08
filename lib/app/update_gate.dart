import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

/// Where to update when the server gives no link.
const playStoreUrl = 'https://play.google.com/store/apps/details?id=com.duosy.app';

/// Shows [child], or, once this build is too old for the server
/// ([updateNeededProvider]), a page asking to update instead: an old build
/// could quietly lose things the newer one saves (like reminder times).
class UpdateGate extends ConsumerWidget {
  const UpdateGate({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final update = ref.watch(updateNeededProvider).value;
    if (update == null || !update.needed) return child;
    return UpdatePage(url: update.url ?? playStoreUrl);
  }
}

class UpdatePage extends StatelessWidget {
  const UpdatePage({required this.url, super.key});

  final String url;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    // Shown over whatever page set the status bar (often white icons).
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: dark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 24, 28, 24),
            child: Column(
              children: [
                const Spacer(),
                Image.asset('assets/together/streak_mascot.png', width: 120, height: 132),
                const SizedBox(height: 24),
                Text(
                  'Time for an update',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 10),
                Text(
                  'This version of Duosy is too old to keep in step with your partner. '
                  'Update to carry on — everything you’ve shared is safe.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const Spacer(),
                PillButton(
                  label: 'Update Duosy',
                  icon: AppIcons.systemUpdate,
                  onPressed: () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication).ignore(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
