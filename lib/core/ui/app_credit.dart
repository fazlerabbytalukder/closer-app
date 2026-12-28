import 'package:closer_app/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// The foot of a picture people post outside the app: what Duosy is and where
/// to get it, for someone who has never heard of it.
class AppCredit extends StatelessWidget {
  const AppCredit({required this.line, super.key});

  /// What they could do there too: "A new question to share every day".
  final String line;

  @override
  Widget build(BuildContext context) {
    // Always on a pink card, so the colours are the same in dark mode.
    const plum = Color(0xFF7A1640);
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(11),
          child: Image.asset('assets/branding/logo.png', width: 44, height: 44, cacheWidth: 176),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Duosy · an app for two',
                style: context.tt.labelLarge?.copyWith(color: Brand.ink, fontWeight: FontWeight.w700, height: 1.25),
              ),
              const SizedBox(height: 2),
              Text(
                '$line. Get it on Google Play.',
                style: context.tt.labelMedium?.copyWith(color: plum, fontWeight: FontWeight.w600, height: 1.3),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
