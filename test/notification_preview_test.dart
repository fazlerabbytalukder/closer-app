import 'dart:async';
import 'dart:convert';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/data/firebase/fcm_background.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/notification_preview.dart';
import 'package:closer_app/core/services/push_types.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/features/me/notification_preview_screen.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Backend extends Fake implements CloserBackend {
  _Backend({this.save});
  final Future<void> Function()? save;
  final calls = <NotificationPreview>[];

  @override
  Future<void> updateNotificationPreview(NotificationPreview preview) async {
    calls.add(preview);
    await save?.call();
  }
}

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  const localNotifications = MethodChannel('dexterous.com/flutter/local_notifications');
  final shown = <Map<Object?, Object?>>[];
  late SharedPreferences prefs;
  var cleared = 0;

  setUp(() async {
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    shown.clear();
    cleared = 0;
    binding.defaultBinaryMessenger
      ..setMockMethodCallHandler(localNotifications, (call) async {
        if (call.method == 'show') shown.add((call.arguments as Map).cast<Object?, Object?>());
        return true;
      })
      ..setMockMethodCallHandler(NotificationPreviews.channel, (call) async {
        expect(call.method, 'clear');
        cleared++;
        return null;
      });
  });

  tearDown(() {
    binding.defaultBinaryMessenger
      ..setMockMethodCallHandler(localNotifications, null)
      ..setMockMethodCallHandler(NotificationPreviews.channel, null);
  });

  test('legacy defaults stay full while invalid values fail closed', () async {
    expect(NotificationPreviews.read(prefs), NotificationPreview.full);
    await prefs.setString(NotificationPreviews.key, 'broken');
    expect(await NotificationPreviews.load(), NotificationPreview.generic);
    await prefs.setBool(NotificationPreviews.key, true);
    expect(await NotificationPreviews.load(), NotificationPreview.generic);
  });

  test('generic mode has no sender, private title or private body', () {
    final result = NotificationPreviews.text(
      mode: NotificationPreview.generic,
      title: 'Private dinner',
      body: 'Secret',
      senderName: 'Alice',
      l10n: englishL10n,
    );
    expect(result, (title: 'Duosy', body: englishL10n.ntPrivatePreview));
  });

  test('name-only uses an explicit sender and never treats an event title as a name', () {
    final result = NotificationPreviews.text(
      mode: NotificationPreview.name,
      title: 'Private dinner',
      body: 'Secret',
      senderName: 'Alice',
      l10n: englishL10n,
    );
    expect(result, (title: 'Alice', body: englishL10n.ntPrivatePreview));
    expect(
      NotificationPreviews.text(
        mode: NotificationPreview.name,
        title: 'Private dinner',
        body: 'Secret',
        l10n: englishL10n,
      ).title,
      'Duosy',
    );
  });

  test('a stale incoming push cannot weaken this phone’s newer preference', () {
    expect(
      NotificationPreviews.stricter(NotificationPreview.generic, NotificationPreview.full),
      NotificationPreview.generic,
    );
    expect(
      NotificationPreviews.stricter(NotificationPreview.full, NotificationPreview.generic),
      NotificationPreview.generic,
    );
    expect(NotificationPreviews.stricter(NotificationPreview.name, NotificationPreview.full), NotificationPreview.name);
  });

  test('saving clears old notification history and posted previews', () async {
    await prefs.setStringList(plainChatLinesKey, ['id\tprivate history']);
    await NotificationPreviews.save(prefs, NotificationPreview.generic, lookupAppLocalizations(const Locale('bn')));
    expect(NotificationPreviews.read(prefs), NotificationPreview.generic);
    expect(prefs.getString(NotificationPreviews.textKey), lookupAppLocalizations(const Locale('bn')).ntPrivatePreview);
    expect(prefs.getStringList(plainChatLinesKey), isNull);
    expect(cleared, 1);
  });

  const expectedPolicies = [
    [NotificationPreview.full, NotificationPreview.name, NotificationPreview.generic],
    [NotificationPreview.name, NotificationPreview.name, NotificationPreview.generic],
    [NotificationPreview.generic, NotificationPreview.generic, NotificationPreview.generic],
  ];
  for (final mode in NotificationPreview.values) {
    for (final remote in NotificationPreview.values) {
      test('background notification payload: $mode / $remote', () async {
        await prefs.setString(NotificationPreviews.key, mode.name);
        final effective = expectedPolicies[mode.index][remote.index];
        await handleCloserMessage(
          RemoteMessage(
            data: {
              'type': 'chat',
              'messageId': '${mode.name}-${remote.name}',
              'pairId': 'p',
              'title': 'Alice',
              'body': 'private message',
              'senderPhoto': 'https://private/avatar',
              'notificationPreview': remote.name,
            },
          ),
        );
        expect(shown, hasLength(1));
        expect(shown.single['title'], effective == NotificationPreview.generic ? 'Duosy' : 'Alice');
        expect(
          shown.single['body'],
          effective == NotificationPreview.full ? 'private message' : englishL10n.ntPrivatePreview,
        );
        expect(shown.single['payload'], '/chat');
        if (effective != NotificationPreview.full) {
          expect(jsonEncode(shown.single), isNot(contains('private message')));
          expect(jsonEncode(shown.single), isNot(contains('https://private/avatar')));
          final android = shown.single['platformSpecifics']! as Map;
          expect(android['actions'], isNull);
          expect(android['styleInformation'], {'htmlFormatContent': false, 'htmlFormatTitle': false});
        }
      });
    }
  }

  for (final mode in NotificationPreview.values) {
    test('missed-call notification respects $mode and removes private-mode actions', () async {
      await prefs.setString(NotificationPreviews.key, mode.name);
      await showMissedCallNotification('Alice', remotePreview: NotificationPreview.full);
      expect(shown, hasLength(1));
      expect(shown.single['title'], mode == NotificationPreview.generic ? 'Duosy' : 'Alice');
      expect(
        shown.single['body'],
        mode == NotificationPreview.full ? englishL10n.ntMissedCall : englishL10n.ntPrivatePreview,
      );
      final android = shown.single['platformSpecifics']! as Map;
      if (mode == NotificationPreview.full) {
        expect(android['actions'], hasLength(1));
      } else {
        expect(android['actions'], isNull);
      }
    });
  }

  test('private mode does not accumulate raw inbox history', () async {
    await prefs.setString(NotificationPreviews.key, 'name');
    await prefs.setStringList(plainChatLinesKey, ['old\tSecret old message']);
    expect(await addPlainChatLine(prefs, 'new', 'Secret new message'), isEmpty);
    expect(prefs.getStringList(plainChatLinesKey), isNull);
  });

  Future<void> open(WidgetTester tester, _Backend backend) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [prefsProvider.overrideWithValue(prefs), backendProvider.overrideWithValue(backend)],
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: AppTheme.build(Brightness.light, PairMode.couple),
          home: const NotificationPreviewScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('save waits for the server; repeated taps start only one write', (tester) async {
    final pending = Completer<void>();
    final backend = _Backend(save: () => pending.future);
    await open(tester, backend);
    await tester.scrollUntilVisible(find.text(englishL10n.previewGeneric), 150);
    await tester.tap(find.text(englishL10n.previewGeneric));
    await tester.pump();
    expect(prefs.containsKey(NotificationPreviews.key), false);
    expect(find.text(englishL10n.previewSaving), findsOneWidget);
    await tester.tap(find.text(englishL10n.previewGeneric));
    expect(backend.calls, [NotificationPreview.generic]);
    pending.complete();
    await tester.pumpAndSettle();
    expect(NotificationPreviews.read(prefs), NotificationPreview.generic);
    expect(find.text(englishL10n.previewSaving), findsNothing);
  });

  testWidgets('Full to Name to Generic to Full saves each policy and clears old previews', (tester) async {
    final backend = _Backend();
    await open(tester, backend);
    for (final (mode, label, delta) in [
      (NotificationPreview.name, englishL10n.previewName, 150.0),
      (NotificationPreview.generic, englishL10n.previewGeneric, 150.0),
      (NotificationPreview.full, englishL10n.previewFull, -150.0),
    ]) {
      await tester.scrollUntilVisible(find.text(label), delta);
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(NotificationPreviews.read(prefs), mode);
    }
    expect(backend.calls, [NotificationPreview.name, NotificationPreview.generic, NotificationPreview.full]);
    expect(cleared, 3);
  });

  testWidgets('a failed server write keeps the previous setting and offers retry', (tester) async {
    var attempts = 0;
    final backend = _Backend(
      save: () async {
        if (++attempts == 1) throw StateError('private internal failure');
      },
    );
    await open(tester, backend);
    await tester.scrollUntilVisible(find.text(englishL10n.previewName), 150);
    await tester.tap(find.text(englishL10n.previewName));
    await tester.pumpAndSettle();
    expect(NotificationPreviews.read(prefs), NotificationPreview.full);
    expect(find.textContaining('private internal'), findsNothing);
    expect(find.text(englishL10n.previewSaveFailed), findsOneWidget);
    await tester.tap(find.text(englishL10n.previewName));
    await tester.pumpAndSettle();
    expect(NotificationPreviews.read(prefs), NotificationPreview.name);
  });
}
