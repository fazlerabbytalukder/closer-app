import 'package:closer_app/app/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<ProviderContainer> signedInAs(SharedPreferences prefs, String? uid) async {
    final c = ProviderContainer(
      overrides: [
        prefsProvider.overrideWithValue(prefs),
        authUidProvider.overrideWith((_) => Stream.value(uid)),
      ],
    );
    addTearDown(c.dispose);
    c.listen(onboardingFlagsProvider, (_, _) {});
    await c.read(authUidProvider.future);
    return c;
  }

  test('signing out and back in keeps the steps done; another account starts fresh', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final first = await signedInAs(prefs, 'u1');
    await first.read(onboardingFlagsProvider.notifier).mark(OnboardingFlags.widgetTutorial);
    await first.read(onboardingFlagsProvider.notifier).mark(OnboardingFlags.notifications);
    await first.read(onboardingFlagsProvider.notifier).signedOut();

    final again = await signedInAs(prefs, 'u1');
    expect(again.read(onboardingFlagsProvider), {OnboardingFlags.widgetTutorial, OnboardingFlags.notifications});

    final other = await signedInAs(prefs, 'u2');
    expect(other.read(onboardingFlagsProvider), isEmpty);
  });

  test('steps saved before flags were per account still count', () async {
    SharedPreferences.setMockInitialValues({
      'onboarding_flags': [OnboardingFlags.widgetTutorial],
    });
    final prefs = await SharedPreferences.getInstance();
    final c = await signedInAs(prefs, 'u1');
    expect(c.read(onboardingFlagsProvider), {OnboardingFlags.widgetTutorial});
  });
}
