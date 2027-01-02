import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/ads.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final language in AppLanguage.values) {
    testWidgets('rewarded ad translates its countdown and skip action (${language.name})', (tester) async {
      final words = lookupAppLocalizations(language.locale);
      late BuildContext page;
      await tester.pumpWidget(
        MaterialApp(
          locale: language.locale,
          supportedLocales: [for (final l in AppLanguage.values) l.locale],
          localizationsDelegates: const [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
          theme: AppTheme.build(Brightness.light, PairMode.couple),
          home: Builder(
            builder: (context) {
              page = context;
              return const Scaffold();
            },
          ),
        ),
      );
      final reward = Ads.showRewarded(page);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text(words.adSponsored), findsOneWidget);
      expect(find.text(words.adRewardCountdown(words.digits(5))), findsOneWidget);
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(words.adRewardCountdown(words.digits(4))), findsOneWidget);
      await tester.tap(find.text(words.adSkipNoReward));
      await tester.pumpAndSettle();
      expect(await reward, isFalse);
      expect(find.byType(AlertDialog), findsNothing);
    });
  }
}
