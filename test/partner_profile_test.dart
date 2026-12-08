import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/features/me/partner_profile_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  final now = DateTime.now();
  final me = AppUser.fromJson('me', const {'displayName': 'Istiak', 'pairId': 'p'});
  final partner = AppUser.fromJson('them', {
    'displayName': 'Sagor Khan',
    'timezone': 'Asia/Dhaka',
    'mood': {'emoji': '😴', 'label': 'Sleepy', 'updatedAt': now.millisecondsSinceEpoch},
    'status': {'text': 'At the gym', 'updatedAt': now.millisecondsSinceEpoch},
  });
  Pair pair({Map<String, String> nicknames = const {}}) => Pair.fromJson('p', {
    'memberIds': const ['me', 'them'],
    'mode': 'couple',
    'status': 'active',
    'pairedAt': now.subtract(const Duration(days: 40)).millisecondsSinceEpoch,
    'relationLabels': const {'me': 'boyfriend', 'them': 'girlfriend'},
    'nicknames': nicknames,
    'streak': const {'count': 5, 'best': 9},
  });

  Future<void> pump(WidgetTester tester, Pair p) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authUidProvider.overrideWith((_) => Stream.value('me')),
          meProvider.overrideWith((_) => Stream.value(me)),
          pairProvider.overrideWith((_) => Stream.value(p)),
          partnerProvider.overrideWith((_) => Stream.value(partner)),
        ],
        child: MaterialApp(
          theme: AppTheme.build(Brightness.light, PairMode.couple),
          home: const PartnerProfileScreen(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 100));
  }

  testWidgets('shows the partner: name, labels, mood, status, their time, streak', (tester) async {
    await pump(tester, pair());
    expect(find.text('Sagor Khan'), findsOneWidget);
    expect(find.textContaining('Your boyfriend'), findsOneWidget);
    expect(find.text('Calls you their girlfriend'), findsOneWidget);
    expect(find.text('Sleepy'), findsOneWidget);
    expect(find.text('“At the gym”'), findsOneWidget);
    expect(find.textContaining(' there'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('5 day streak · best 9'), 200);
    expect(find.text('5 day streak · best 9'), findsOneWidget);
  });

  testWidgets('a nickname leads, with their own name under it', (tester) async {
    await pump(tester, pair(nicknames: {'me': 'Jaan'}));
    expect(find.text('Jaan'), findsOneWidget);
    expect(find.text('Sagor Khan'), findsOneWidget);
  });
}
