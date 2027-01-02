import 'dart:convert';
import 'dart:io';

import 'package:closer_app/app/nav_dock.dart';
import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/voice.dart';
import 'package:closer_app/features/chat/chat_screen.dart';
import 'package:closer_app/features/home/home_screen.dart';
import 'package:closer_app/features/love/letters_screens.dart';
import 'package:closer_app/features/love/love_widgets.dart';
import 'package:closer_app/features/me/me_screen.dart';
import 'package:closer_app/features/me/settings_screens.dart';
import 'package:closer_app/features/memories/memories_screen.dart';
import 'package:closer_app/features/onboarding/email_sign_in_screen.dart';
import 'package:closer_app/features/onboarding/intro_screens.dart';
import 'package:closer_app/features/onboarding/onboarding_screens.dart';
import 'package:closer_app/features/onboarding/pairing_screens.dart';
import 'package:closer_app/features/onboarding/widget_tutorial_screen.dart';
import 'package:closer_app/features/plan/calendar_screens.dart';
import 'package:closer_app/features/plan/when_sheet.dart';
import 'package:closer_app/features/send/reply_screen.dart';
import 'package:closer_app/features/send/send_screen.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _NoBackend extends Fake implements CloserBackend {
  @override
  Future<Invite> createInvite(PairMode mode) async =>
      Invite(code: 'ABC234', inviterUid: 'me', mode: mode, expiresAt: DateTime.now().add(const Duration(hours: 20)));

  @override
  Future<CapsuleContent> openCapsule(Capsule c) async => const CapsuleContent(text: 'ভালো থেকো');
  @override
  bool get isSimulated => true;
  @override
  Future<void> clearViewedMessages() async {}
  @override
  Future<void> setChatOpen({required bool open}) async {}
  @override
  Future<void> markChatRead({required DateTime upTo}) async {}
  @override
  Future<void> setTyping({required bool typing}) async {}
  @override
  Future<String?> resolveImage(String? ref) async => null;
}

Map<String, dynamic> _arb(AppLanguage l) =>
    json.decode(File('lib/l10n/app_${l.name}.arb').readAsStringSync()) as Map<String, dynamic>;

Set<String> _keys(Map<String, dynamic> arb) => arb.keys.where((k) => !k.startsWith('@')).toSet();

/// The app around [home], set up as `CloserApp` does it.
class _App extends ConsumerWidget {
  const _App(this.home, this.text);

  final Widget home;
  final double text;

  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp(
    theme: AppTheme.build(Brightness.light, PairMode.couple),
    localizationsDelegates: const [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
    locale: ref.watch(appLanguageProvider)?.locale,
    supportedLocales: [for (final l in AppLanguage.available) l.locale],
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(disableAnimations: true, textScaler: TextScaler.linear(text)),
      child: child!,
    ),
    home: home,
  );
}

/// Off closes the page while the app is still there, as on a phone.
final _pageOn = ValueNotifier(true);

Future<SharedPreferences> _open(
  WidgetTester tester,
  Widget home, {
  String? language,
  double width = 411,
  double text = 1,
  double height = 4000,
  bool settle = true,
  List<ChatMessage> messages = const [],
  bool filled = false,
}) async {
  _pageOn.value = true;
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = Size(width, height);
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({'app_language': ?language});
  final prefs = await SharedPreferences.getInstance();
  final since = DateTime.now().subtract(const Duration(days: 12));
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        backendProvider.overrideWithValue(_NoBackend()),
        prefsProvider.overrideWithValue(prefs),
        isPlusProvider.overrideWithValue(false),
        messagesProvider.overrideWith((_) => Stream.value(messages)),
        itemsProvider.overrideWith((_) => Stream.value(filled ? _items() : const [])),
        eventsProvider.overrideWith((_) => Stream.value(filled ? _events() : const [])),
        capsulesProvider.overrideWith((_) => Stream.value(filled ? _letters() : const [])),
        chatStateProvider.overrideWith((_) => Stream.value(const {})),
        authUidProvider.overrideWith((_) => Stream.value('me')),
        pairIdProvider.overrideWithValue('p'),
        meProvider.overrideWith((_) => Stream.value(AppUser(uid: 'me', displayName: 'Rafi', createdAt: since))),
        pairProvider.overrideWith(
          (_) => Stream.value(
            Pair(id: 'p', memberIds: const ['me', 'them'], mode: PairMode.couple, pairedAt: since, anniversary: since),
          ),
        ),
        partnerProvider.overrideWith(
          (_) => Stream.value(
            AppUser(uid: 'them', displayName: 'Mitu', createdAt: since, timezone: filled ? 'Asia/Tokyo' : 'UTC'),
          ),
        ),
      ],
      child: _App(
        ValueListenableBuilder(valueListenable: _pageOn, builder: (_, on, _) => on ? _Ready(home) : const SizedBox()),
        text,
      ),
    ),
  );
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    // Pages with something always moving never settle.
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 700));
    }
  }
  return prefs;
}

/// Fails on any English words left on [page].
void _expectBangla(WidgetTester tester, Widget page) {
  // Names, codes and brands stay as they are. So do the samples of the
  // home-screen widgets, which are in English themselves for now.
  final kept = RegExp(
    'Duosy|Google|Rafi|ABC234|Widgets|Waiting for Mitu’s first photo|Add a date|Day 1|Mitu|AM|PM|Plus',
  );
  final shown = [
    for (final t in tester.widgetList<RichText>(find.byType(RichText)))
      // Icons are letters of their own fonts.
      if (!(t.text.style?.fontFamily ?? '').contains(RegExp('Coco|Iconsax|Fluent|Material')))
        t.text.toPlainText(includePlaceholders: false),
  ];
  expect(shown.any((t) => t.contains(RegExp('[\u0980-\u09FF]'))), isTrue, reason: '${page.runtimeType}');
  final english = shown.where((t) => t.replaceAll(kept, '').contains(RegExp('[A-Za-z]{2,}')));
  expect(english, isEmpty, reason: '${page.runtimeType}');
}

/// The form reads its event once, as it opens: it comes after the events.
class _Ready extends ConsumerWidget {
  const _Ready(this.child);

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) => ref.watch(eventsProvider).hasValue ? child : const SizedBox();
}

DateTime _in(int days, [int hour = 9]) {
  final n = DateTime.now();
  return DateTime(n.year, n.month, n.day + days, hour);
}

List<Item> _items() => [
  Item(id: 'i1', type: ItemType.photo, senderId: 'them', createdAt: _in(-1), secret: true),
  Item(id: 'i2', type: ItemType.note, senderId: 'me', createdAt: _in(-2), secret: true),
  Item(id: 'i3', type: ItemType.doodle, senderId: 'them', createdAt: _in(-40), secret: true, revealedAt: _in(-3)),
];

List<Countdown> _events() => [
  Countdown(id: 'e1', title: 'সিনেমা', date: _in(0, 23), hasTime: true, createdBy: 'me', category: EventCategory.date),
  Countdown(id: 'e2', title: 'ভ্রমণ', date: _in(3, 0), endDate: _in(6), createdBy: 'me'),
  Countdown(id: 'e3', title: 'জন্মদিন', date: _in(9, 0), repeatsYearly: true, createdBy: 'them'),
  Countdown(
    id: 'e4',
    title: 'কল',
    date: _in(1, 20),
    hasTime: true,
    isVirtual: true,
    createdBy: 'me',
    category: EventCategory.date,
  ),
];

List<Capsule> _letters() {
  Capsule letter(String id, String from, int opensIn, {bool opened = false}) => Capsule(
    id: id,
    kind: CapsuleKind.letter,
    authorId: from,
    forUid: from == 'me' ? 'them' : 'me',
    createdAt: _in(-20),
    unlockAt: _in(opensIn),
    openedAt: opened ? _in(-1) : null,
  );
  return [
    for (final from in ['me', 'them']) ...[
      letter('${from}_ready', from, -2),
      letter('${from}_read', from, -3, opened: true),
      for (final days in [1, 4, 30, 90]) letter('${from}_in$days', from, days),
    ],
  ];
}

/// One of every line the chat writes itself, from [from].
List<ChatMessage> _chatLines(String from) {
  final other = from == 'me' ? 'them' : 'me';
  var n = 0;
  ChatMessage line(
    MessageType type, {
    ChatEvent? event,
    String text = '',
    String? about,
    int views = 0,
    int ms = 0,
    bool deleted = false,
  }) {
    final at = DateTime.now().subtract(Duration(minutes: 60 - n));
    return ChatMessage(
      id: '$from${n++}',
      senderId: from,
      createdAt: at,
      type: type,
      event: event,
      text: text,
      views: views,
      viewLimit: type == MessageType.snap ? 2 : 0,
      mediaPath: type == MessageType.snap && views < 2 ? 'x' : null,
      durationMs: ms,
      deletedAt: deleted ? at : null,
      replyTo: about == null ? null : ReplyRef(id: 'x', senderId: about, preview: '📷 Photo'),
    );
  }

  return [
    for (final e in [ChatEvent.screenshot, ChatEvent.recording, ChatEvent.saved]) ...[
      line(MessageType.event, event: e),
      line(MessageType.event, event: e, about: from),
      line(MessageType.event, event: e, about: other),
    ],
    for (final ttl in ['week', 'never', 'viewed']) ...[
      line(MessageType.event, event: ChatEvent.ttl, text: ttl),
      line(MessageType.event, event: ChatEvent.ttlRequest, text: ttl),
    ],
    line(MessageType.event, event: ChatEvent.ttlDecline, text: 'week'),
    line(MessageType.event, event: ChatEvent.call, text: 'missed'),
    line(MessageType.event, event: ChatEvent.call, text: 'declined'),
    line(MessageType.event, event: ChatEvent.call, text: 'ended', ms: 725000),
    line(MessageType.snap),
    line(MessageType.snap, views: 1),
    line(MessageType.snap, views: 2),
    line(MessageType.text, text: 'আচ্ছা', about: other),
    line(MessageType.text, deleted: true),
  ];
}

void main() {
  setUp(() {
    // The voice recorder and the network state have no phone to ask.
    for (final channel in ['com.llfbandit.record/messages', 'dev.fluttercommunity.plus/connectivity_status']) {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMethodCallHandler(
        MethodChannel(channel),
        (_) async => null,
      );
    }
  });
  test('every language has every text, with the same blanks to fill', () {
    final en = _arb(AppLanguage.en);
    final blanks = RegExp(r'\{(\w+)(?=[,}])');
    for (final l in AppLanguage.values) {
      final arb = _arb(l);
      expect(_keys(arb), _keys(en), reason: l.name);
      for (final k in _keys(en)) {
        final text = arb[k] as String;
        expect(text.trim(), isNotEmpty, reason: '${l.name} $k');
        final wanted = ((en['@$k'] as Map<String, dynamic>?)?['placeholders'] as Map<String, dynamic>?)?.keys.toSet();
        final used = blanks.allMatches(text).map((m) => m[1]!).toSet();
        expect(used.containsAll(wanted ?? const <String>{}), isTrue, reason: '${l.name} $k: $wanted in $text');
      }
    }
  });

  test('every question of the packs and the game is in every language', () {
    final texts = <String>{
      for (final pack in Directory('functions/src/content/packs').listSync().whereType<File>())
        for (final q in (json.decode(pack.readAsStringSync()) as List<dynamic>).cast<Map<String, dynamic>>()) ...[
          q['text'] as String,
          q['theme'] as String,
        ],
      // The game's own: every quoted text of its list.
      for (final m in RegExp(
        r'"((?:[^"\\]|\\.)+)"',
      ).allMatches(File('functions/src/content/games.ts').readAsStringSync().split('const BANK')[1].split('];')[0]))
        if (m[1] != 'couple' && m[1]!.contains(RegExp('[A-Za-z]'))) m[1]!,
    };
    expect(texts.length, greaterThan(2200));
    for (final l in AppLanguage.values.where((l) => l != AppLanguage.en)) {
      final l10n = lookupAppLocalizations(l.locale);
      expect(texts.where((t) => !l10n.hasContent(t)), isEmpty, reason: l.name);
    }
  });

  test('friendly literal errors from every backend have translations', () {
    final quotedError = RegExp(
      r'''(?:CloserException|NetworkException)\(\s*(?:'((?:[^'\\]|\\.)*)'|"((?:[^"\\]|\\.)*)")''',
    );
    final messages = <String>{
      for (final file in Directory('lib').listSync(recursive: true).whereType<File>())
        if (file.path.endsWith('.dart') && !file.path.contains('/l10n/'))
          for (final match in quotedError.allMatches(file.readAsStringSync()))
            if (!(match[1] ?? match[2]!).contains(r'$'))
              (match[1] ?? match[2]!).replaceAll(r"\'", "'").replaceAll(r'\"', '"'),
    };
    expect(messages.length, greaterThan(60));
    for (final language in AppLanguage.values.where((l) => l != AppLanguage.en)) {
      final l10n = lookupAppLocalizations(language.locale);
      expect(messages.where((message) => !l10n.hasContent(message)), isEmpty, reason: language.name);
    }
  });

  test('every relationship label has its own text', () {
    final en = lookupAppLocalizations(AppLanguage.en.locale);
    for (final l in RelationLabel.all) {
      expect(l.titleIn(en), l.title);
    }
  });

  testWidgets('picking a language changes the app at once and is remembered', (tester) async {
    final prefs = await _open(tester, const MeScreen());
    expect(find.text('Language'), findsOneWidget);
    await tester.tap(find.text('Same as phone'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('বাংলা'));
    await tester.pumpAndSettle();
    expect(find.text('ভাষা'), findsOneWidget);
    expect(find.text('Language'), findsNothing);
    expect(prefs.getString('app_language'), 'bn');

    await tester.tap(find.text('বাংলা'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ফোনের ভাষা'));
    await tester.pumpAndSettle();
    expect(find.text('Language'), findsOneWidget);
    expect(prefs.getString('app_language'), isNull);
  });

  testWidgets('open pages update through every language without restarting', (tester) async {
    final pages = <(Widget, String Function(AppLocalizations))>[
      (const MeScreen(), (l) => l.navMe),
      (const SettingsScreen(), (l) => l.settingsTitle),
      (const PrivacyScreen(), (l) => l.privacyTitle),
      (const HelpScreen(), (l) => l.helpTitle),
      (const WidgetHelpScreen(), (l) => l.widgetHelpTitle),
      (const WelcomeScreen(), (l) => l.welcomeDemo),
      (const ProfileScreen(editing: true), (l) => l.meEditProfile),
      (const SendScreen(initialTab: 'note'), (l) => l.navSend),
    ];
    final english = _arb(AppLanguage.en);
    for (final (page, title) in pages) {
      final prefs = await _open(tester, page, language: 'en', settle: false);
      final container = ProviderScope.containerOf(tester.element(find.byType(_App)));
      for (final language in [...AppLanguage.values.skip(1), AppLanguage.en]) {
        await container.read(appLanguageProvider.notifier).set(language);
        for (var i = 0; i < 4; i++) {
          await tester.pump(const Duration(milliseconds: 700));
        }
        final reason = '${page.runtimeType}: ${language.name}';
        final error = tester.takeException();
        // The test font lacks some scripts; other errors still fail.
        if (error != null) expect('$error', contains('overflowed'), reason: reason);
        expect(find.text(title(lookupAppLocalizations(language.locale))), findsWidgets, reason: reason);
        expect(prefs.getString('app_language'), language.name, reason: reason);
        final translated = _arb(language);
        final leftovers = {
          for (final key in _keys(english))
            if (english[key] != translated[key]) english[key] as String,
        };
        final shown = tester.widgetList<Text>(find.byType(Text)).map((t) => t.data).nonNulls.toSet();
        expect(shown.intersection(leftovers), isEmpty, reason: reason);
      }
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 20));
    }
  });

  testWidgets('expanded widget battery instructions use every selected language', (tester) async {
    for (final language in AppLanguage.values) {
      final l10n = lookupAppLocalizations(language.locale);
      await _open(tester, const WidgetHelpScreen(), language: language.name);
      final cards = [
        ('Samsung (One UI)', [l10n.widgetHelpSamsungBattery]),
        ('Xiaomi / Redmi / POCO (HyperOS, MIUI)', [l10n.widgetHelpXiaomiAutostart, l10n.widgetHelpXiaomiBattery]),
        ('Oppo / Realme / OnePlus (ColorOS)', [l10n.widgetHelpOppoBattery, l10n.widgetHelpOppoAutostart]),
        ('Vivo (Funtouch / OriginOS)', [l10n.widgetHelpVivoBattery, l10n.widgetHelpVivoAutostart]),
        (l10n.widgetHelpPixel, [l10n.widgetHelpPixelBattery]),
      ];
      for (final (title, steps) in cards) {
        await tester.ensureVisible(find.text(title));
        await tester.tap(find.text(title));
        await tester.pumpAndSettle();
        for (final step in steps) {
          expect(find.text(step), findsWidgets, reason: '${language.name}: $title');
        }
      }
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));
    }
  });

  testWidgets('a phone in a language without text gets English', (tester) async {
    tester.platformDispatcher.localesTestValue = const [Locale('sw', 'KE')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await _open(tester, const SettingsScreen());
    expect(find.text('Quiet hours'), findsOneWidget);
  });

  testWidgets('the Me tab counts days in Bangla', (tester) async {
    await _open(tester, const MeScreen(), language: 'bn');
    expect(find.textContaining('১২ দিন'), findsOneWidget);
    expect(find.text('Mitu-এর প্রোফাইল'), findsOneWidget);
  });

  for (final (width, text) in [(320.0, 1.0), (411.0, 1.3)]) {
    testWidgets('home and the first pages are all Bangla ($width wide, text x$text)', (tester) async {
      final pages = <Widget>[
        const IntroScreen(),
        const WelcomeScreen(),
        const EmailSignInScreen(),
        const ProfileScreen(),
        const ProfileScreen(editing: true),
        const ModeScreen(),
        const InviteScreen(),
        const CodeScreen(),
        const PairedScreen(),
        const WidgetTutorialScreen(),
        const NotificationsPermissionScreen(),
        const HomeScreen(),
      ];
      for (final page in pages) {
        await _open(
          tester,
          page,
          language: 'bn',
          width: width,
          text: text,
          height: page is HomeScreen ? 4000 : 800,
          settle: false,
        );
        // The test font has no Bangla: every letter is a wide box, so running
        // over says nothing about a phone. Any other error still counts.
        final error = tester.takeException();
        if (error != null) expect('$error', contains('overflowed'), reason: '${page.runtimeType}');
        _expectBangla(tester, page);
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(seconds: 20));
      }
    });
  }

  for (final (width, text) in [(320.0, 1.0), (411.0, 1.3)]) {
    testWidgets('the chat and the send pages are all Bangla ($width wide, text x$text)', (tester) async {
      final pages = <(String, Widget, List<ChatMessage>)>[
        ('empty chat', const ChatScreen(), const []),
        ('my lines', const ChatScreen(), _chatLines('me')),
        ('their lines', const ChatScreen(), _chatLines('them')),
        ('photo', const SendScreen(), const []),
        ('note', const SendScreen(initialTab: 'note'), const []),
        ('doodle', const SendScreen(initialTab: 'doodle'), const []),
        ('reply', const ReplyScreen(), const []),
      ];
      for (final (name, page, messages) in pages) {
        final height = messages.isEmpty ? 800.0 : 3000.0;
        await _open(
          tester,
          page,
          language: 'bn',
          width: width,
          text: text,
          height: height,
          settle: false,
          messages: messages,
        );
        final error = tester.takeException();
        if (error != null) expect('$error', contains('overflowed'), reason: name);
        _expectBangla(tester, page);
        _pageOn.value = false;
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(seconds: 20));
      }
    });
  }

  for (final (width, text) in [(320.0, 1.0), (411.0, 1.3)]) {
    testWidgets('memories, calendar and letters are all Bangla ($width wide, text x$text)', (tester) async {
      final pages = <(String, Widget, bool)>[
        ('no memories', const MemoriesScreen(), false),
        ('memories', const MemoriesScreen(), true),
        ('their secret', const ItemViewerScreen(itemId: 'i1'), true),
        ('my secret', const ItemViewerScreen(itemId: 'i2'), true),
        ('revealed', const ItemViewerScreen(itemId: 'i3'), true),
        ('empty calendar', const CalendarScreen(), false),
        ('calendar', const CalendarScreen(), true),
        ('new event', const EventEditScreen(), true),
        ('edit event', const EventEditScreen(eventId: 'e4'), true),
        ('edit trip', const EventEditScreen(eventId: 'e2'), true),
        ('no letters', const LettersScreen(), false),
        ('letters', const LettersScreen(), true),
        ('write a letter', const WriteLetterScreen(), true),
        ('sealed', const LetterScreen(capsuleId: 'them_in4'), true),
        ('ready', const LetterScreen(capsuleId: 'them_ready'), true),
        ('read', const LetterScreen(capsuleId: 'them_read'), true),
        ('mine', const LetterScreen(capsuleId: 'me_in4'), true),
        ('gone', const LetterScreen(capsuleId: 'x'), true),
      ];
      for (final (name, page, filled) in pages) {
        await _open(
          tester,
          page,
          language: 'bn',
          width: width,
          text: text,
          height: filled ? 1900 : 800,
          settle: false,
          filled: filled,
        );
        final error = tester.takeException();
        if (error != null) expect('$error', contains('overflowed'), reason: name);
        _expectBangla(tester, page);
        _pageOn.value = false;
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(seconds: 20));
      }
    });
  }

  testWidgets('the event form’s sheets are all Bangla', (tester) async {
    const page = EventEditScreen(eventId: 'e4');
    await _open(tester, page, language: 'bn', height: 1600, filled: true);
    Future<void> open(String row) async {
      await tester.tap(find.text(row));
      await tester.pumpAndSettle();
      _expectBangla(tester, page);
    }

    await open('আরও অপশন');
    await open('মনে করিয়ে দিন');
    await open('নিজে ঠিক করি');
    await tester.tap(find.text('বাতিল'));
    await tester.pumpAndSettle();
    await open(dayLabel(_in(1), l10n: lookupAppLocalizations(const Locale('bn'))));
    await open('কয়েক দিন');
  });

  test('reminders and letters say when, in both languages', () {
    final bn = lookupAppLocalizations(const Locale('bn'));
    expect(bn.remindText(15), '১৫ মিনিট আগে');
    expect(bn.remindText(27 * 60), '১ দিন ৩ ঘণ্টা আগে');
    expect(bn.remindText(240, hasTime: false, h24: true), 'আগের দিন ২০:০০-এ');
    expect(englishL10n.remindText(240, hasTime: false, inside: true), 'the day before at 8:00 PM');
    final now = DateTime(2026, 12, 1, 12);
    expect(opensIn(now.add(const Duration(minutes: 24)), now), 'Opens in 25 min');
    expect(opensIn(DateTime(2026, 12, 21, 9), now, forName: 'Sam'), 'Opens for Sam in 20 days');
    expect(opensIn(DateTime(2026, 12, 21, 9), now, l10n: bn), '২০ দিন পর খুলবে');
    expect(opensIn(now, now), 'Ready to open');
  });

  test('dates are written the way each language does', () async {
    await initializeDateFormatting();
    final day = DateTime(2027, 1, 2, 9);
    String long(String language) => lookupAppLocalizations(Locale(language)).date('EEEE d MMMM yyyy').format(day);
    expect(long('en'), 'Saturday 2 January 2027');
    expect(long('bn'), 'শনিবার ২ জানুয়ারী ২০২৭');
    expect(long('es'), 'sábado, 2 de enero de 2027');
    expect(long('pt'), 'sábado, 2 de janeiro de 2027');
    expect(long('id'), 'Sabtu, 2 Januari 2027');
    expect(long('fr'), 'samedi 2 janvier 2027');
    expect(long('de'), 'Samstag, 2. Januar 2027');
    expect(long('hi'), 'शनिवार, 2 जनवरी 2027');
    expect(long('ja'), '2027年1月2日(土)');
    expect(long('ko'), '2027년 1월 2일 토요일');
    expect(long('tr'), '2 Ocak 2027 Cumartesi');
    expect(long('vi'), 'Thứ Bảy, 2 tháng 1, 2027');
    expect(long('th'), 'วันเสาร์ที่ 2 มกราคม 2027');
    expect(long('it'), 'sabato 2 gennaio 2027');
    expect(long('ar'), 'السبت، 2 يناير 2027');
    expect(lookupAppLocalizations(const Locale('ar')).digits(27), '27');
    expect(lookupAppLocalizations(const Locale('ja')).date('h:mm a').format(day), '午前9:00');
    expect(lookupAppLocalizations(const Locale('ko')).date('EEE d MMM').format(day), '1월 2일 (토)');
    final de = lookupAppLocalizations(const Locale('de'));
    expect(de.date('EEE d MMM').format(day), 'Sa., 2. Jan.');
    expect(de.date('MMMM yyyy').format(day), 'Januar 2027');
    expect(opensIn(DateTime(2027, 6, 2), day, l10n: de), 'Öffnet sich am 2. Juni 2027');
    expect(opensIn(DateTime(2027, 6, 2), day), 'Opens 2 Jun 2027');
  });

  test('a new language is saved by the time its listeners run', () async {
    SharedPreferences.setMockInitialValues({'app_language': 'fr'});
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(overrides: [prefsProvider.overrideWithValue(prefs)]);
    addTearDown(container.dispose);
    final heard = <String>[];
    container.listen(appLanguageProvider, (_, _) => heard.add(backgroundL10n(prefs).localeName));
    await container.read(appLanguageProvider.notifier).set(AppLanguage.de);
    await container.read(appLanguageProvider.notifier).set(AppLanguage.bn);
    await container.pump();
    expect(heard, ['de', 'bn']);
  });

  test('what people write reads in its own direction', () {
    expect(writtenDirection('Hiii 👋 we have our own chat now!'), TextDirection.ltr);
    expect(writtenDirection('آمين! Duosy'), TextDirection.rtl);
    expect(writtenDirection('💞 أفكر فيك'), TextDirection.rtl);
    expect(writtenDirection('আমি আছি।'), TextDirection.ltr);
    expect(writtenDirection('😂 24!'), isNull);
  });

  test('the length of a voice note is in the language’s digits', () {
    const length = Duration(minutes: 1, seconds: 5);
    expect(formatDuration(length, englishL10n), '1:05');
    expect(formatDuration(length, lookupAppLocalizations(const Locale('bn'))), '১:০৫');
  });

  // Overflowing text fails these by itself.
  for (final (width, text) in [(320.0, 1.0), (411.0, 1.0), (360.0, 1.3)]) {
    testWidgets('translated pages leave no English behind and fit ($width wide, text x$text)', (tester) async {
      final english = _arb(AppLanguage.en);
      final bangla = _arb(AppLanguage.bn);
      final leftovers = {
        for (final k in _keys(english))
          if (english[k] != bangla[k]) english[k] as String,
      };
      final pages = <Widget>[
        const MeScreen(),
        const SettingsScreen(),
        const PrivacyScreen(),
        const HelpScreen(),
        const WidgetHelpScreen(),
        Scaffold(bottomNavigationBar: NavDock(selected: 0, onSelect: (_) {})),
      ];
      for (final page in pages) {
        await _open(tester, page, language: 'bn', width: width, text: text);
        final shown = tester.widgetList<Text>(find.byType(Text)).map((t) => t.data).nonNulls.toSet();
        expect(shown, isNotEmpty);
        expect(shown.intersection(leftovers), isEmpty, reason: '${page.runtimeType}');
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(seconds: 1));
      }
    });
  }
}
