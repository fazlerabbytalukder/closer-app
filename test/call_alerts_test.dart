import 'package:closer_app/core/services/call_alerts.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final t0 = DateTime(2026, 12, 6, 12);

  Future<SharedPreferences> prefs([Map<String, Object> values = const {}]) async {
    SharedPreferences.setMockInitialValues(values);
    return await SharedPreferences.getInstance();
  }

  test('asks again after a gap, at most three times', () async {
    final p = await prefs();
    expect(CallAlerts.mayAsk(p, t0), isTrue);
    await CallAlerts.markAsked(p, now: t0);
    // Not again the next day...
    expect(CallAlerts.mayAsk(p, t0.add(const Duration(days: 1))), isFalse);
    // ...but two days on.
    var at = t0.add(CallAlerts.askGap);
    expect(CallAlerts.mayAsk(p, at), isTrue);
    await CallAlerts.markAsked(p, now: at);
    at = at.add(CallAlerts.askGap);
    await CallAlerts.markAsked(p, now: at);
    expect(CallAlerts.mayAsk(p, at.add(const Duration(days: 30))), isFalse);
  });

  test('an install asked under the old once-only rule gets two more chances', () async {
    final p = await prefs({'call_alerts_asked': true});
    expect(CallAlerts.mayAsk(p, t0), isTrue);
    await CallAlerts.markAsked(p, now: t0);
    await CallAlerts.markAsked(p, now: t0.add(CallAlerts.askGap));
    expect(CallAlerts.mayAsk(p, t0.add(const Duration(days: 30))), isFalse);
  });

  test('done once they went to the settings', () async {
    final p = await prefs();
    await CallAlerts.markDone(p);
    expect(CallAlerts.mayAsk(p, t0), isFalse);
  });

  test('Transsion phones count as ones that turn pop-ups off', () {
    for (final m in ['tecno', 'infinix', 'itel', 'realme']) {
      final s = CallAlertStatus.fromMap({'manufacturer': m});
      expect(s.bannerSwitchLikelyOff, isTrue, reason: m);
    }
    expect(CallAlertStatus.fromMap(const {'manufacturer': 'samsung'}).bannerSwitchLikelyOff, isFalse);
  });
}
