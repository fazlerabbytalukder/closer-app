import 'dart:async';
import 'dart:math' as math;

import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/chat_media_cache.dart';
import 'package:closer_app/core/services/widget_contract.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Overridden in main() with the configured backend.
final backendProvider = Provider<CloserBackend>(
  (ref) => throw UnimplementedError('backendProvider must be overridden'),
);

/// Overridden in main() with the loaded instance.
final prefsProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('prefsProvider must be overridden'),
);

/// This build can't be used any more: the server needs a newer one
/// (see [CloserBackend.watchMinBuild]). Null while unknown.
final updateNeededProvider = StreamProvider<({bool needed, String? url})>((ref) async* {
  final build = int.tryParse((await PackageInfo.fromPlatform()).buildNumber) ?? 0;
  yield* ref
      .watch(backendProvider)
      .watchMinBuild()
      .map((m) => (needed: build > 0 && build < m.minBuild, url: m.updateUrl));
});

final authUidProvider = StreamProvider<String?>((ref) => ref.watch(backendProvider).authState());

final meProvider = StreamProvider<AppUser?>((ref) {
  final uid = ref.watch(authUidProvider).value;
  if (uid == null) return Stream.value(null);
  return ref.watch(backendProvider).watchUser(uid);
});

final pairIdProvider = Provider<String?>((ref) => ref.watch(meProvider).value?.pairId);

final pairProvider = StreamProvider<Pair?>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(null);
  return ref.watch(backendProvider).watchPair(id);
});

final partnerUidProvider = Provider<String?>((ref) {
  final me = ref.watch(authUidProvider).value;
  final pair = ref.watch(pairProvider).value;
  if (me == null || pair == null) return null;
  final p = pair.partnerOf(me);
  return p.isEmpty ? null : p;
});

final partnerProvider = StreamProvider<AppUser?>((ref) {
  final uid = ref.watch(partnerUidProvider);
  if (uid == null) return Stream.value(null);
  return ref.watch(backendProvider).watchUser(uid);
});

/// [partnerNameProvider] until the partner's name is there.
const unknownPartner = 'your person';

/// How the partner is shown in the app: the nickname you gave them in
/// relationship settings, else their own name, else a friendly fallback.
final partnerNameProvider = Provider<String>((ref) {
  final me = ref.watch(authUidProvider).value;
  final nick = me == null ? null : ref.watch(pairProvider).value?.nicknames[me];
  if (nick != null && nick.isNotEmpty) return nick;
  final n = ref.watch(partnerProvider).value?.displayName ?? '';
  return n.isEmpty ? unknownPartner : n;
});

/// What you call your partner ("Girlfriend", "Best friend"), if chosen.
final myLabelForPartnerProvider = Provider<RelationLabel?>((ref) {
  final me = ref.watch(authUidProvider).value;
  final pair = ref.watch(pairProvider).value;
  return me == null ? null : pair?.labelBy(me);
});

/// What your partner calls you, if they chose it.
final partnerLabelForMeProvider = Provider<RelationLabel?>((ref) {
  final partner = ref.watch(partnerUidProvider);
  final pair = ref.watch(pairProvider).value;
  return partner == null ? null : pair?.labelBy(partner);
});

final pairModeProvider = Provider<PairMode>((ref) {
  return ref.watch(pairProvider).value?.mode ?? ref.watch(meProvider).value?.pendingMode ?? PairMode.couple;
});

/// Plus is checked on the **pair** so one subscription covers both partners.
/// With monetization switched off everything counts as unlocked.
final isPlusProvider = Provider<bool>((ref) {
  if (!AppConfig.monetizationEnabled) return true;
  final premium = ref.watch(pairProvider).value?.premium;
  if (premium == null || !premium.active) return false;
  final exp = premium.expiresAt;
  // Re-checked every minute, so Plus ends on time while the app is open.
  return exp == null || exp.isAfter(_now(ref));
});

final itemsProvider = StreamProvider<List<Item>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchItems(id, limit: ref.watch(itemsWindowProvider));
});

/// How many of the newest items [itemsProvider] keeps live. Memories asks
/// for more as it scrolls ([ItemsWindow.grow]); all of them stay live, so a
/// new item or an edit to an old one shows everywhere. Each step re-reads
/// the whole window, so steps are big, and it goes back to [first] once the
/// app has been put away for a while (instead of every later reconnect
/// re-reading all of it). Not at once: sharing a photo or the picker hides
/// the app too, and the scroll position mustn't jump back.
///
/// [first] is read every time the app is opened, so it's small; what looks
/// further back (insights, picking a memory) asks for [deep] with [deepen].
class ItemsWindow extends Notifier<int> {
  static const first = 60;
  static const deep = 200;
  static const page = 200;

  @override
  int build() {
    ref.watch(pairIdProvider);
    Timer? later;
    final away = AppLifecycleListener(
      onHide: () {
        later?.cancel();
        later = Timer(const Duration(minutes: 5), reset);
      },
      onShow: () => later?.cancel(),
    );
    ref.onDispose(() {
      later?.cancel();
      away.dispose();
    });
    return first;
  }

  void grow() => state += page;

  /// At least [deep] items, unless the [loaded] ones are all there are.
  void deepen({required int loaded}) {
    if (state < deep && loaded >= state) state = deep;
  }

  void reset() {
    if (state > first) state = first;
  }
}

/// While watched, keeps at least [ItemsWindow.deep] items loaded, for a
/// screen that looks further back than the newest few.
final deepItemsProvider = Provider.autoDispose<void>((ref) {
  ref.listen(itemsProvider, (_, items) {
    final loaded = items.value?.length;
    if (loaded == null || items.isLoading) return;
    // Not while the list is still telling its listeners.
    scheduleMicrotask(() {
      if (ref.mounted) ref.read(itemsWindowProvider.notifier).deepen(loaded: loaded);
    });
  }, fireImmediately: true);
});

final itemsWindowProvider = NotifierProvider<ItemsWindow, int>(ItemsWindow.new);

/// The pair's first item ever ("Our first photo", insights), read once: the
/// live list holds only the newest [ItemsWindow.first]. While that list
/// holds everything, it's taken from there (no read).
final firstItemProvider = FutureProvider<Item?>((ref) async {
  final id = ref.watch(pairIdProvider);
  if (id == null) return null;
  final window = ref.watch(itemsWindowProvider);
  // Read from the server only when the live list is full, and only once
  // then (not again on every new item or reaction).
  final full = ref.watch(itemsProvider.select((a) => (a.value?.length ?? 0) >= window));
  if (full) return await ref.read(backendProvider).firstItem(id);
  final items = ref.watch(itemsProvider.select((a) => a.value));
  if (items == null || items.isEmpty) return null;
  return items.reduce((a, b) => a.createdAt.isBefore(b.createdAt) ? a : b);
});

/// A kept memory from this day in an earlier year (the most recent such
/// year), read from the server: the live list holds only recent weeks.
final onThisDayProvider = FutureProvider<Item?>((ref) async {
  final id = ref.watch(pairIdProvider);
  final since = ref.watch(pairProvider.select((p) => p.value?.pairedAt));
  if (id == null || since == null) return null;
  final now = DateTime.now();
  final backend = ref.read(backendProvider);
  for (var y = now.year - 1; y >= since.year; y--) {
    // 29 February in a year without one: nothing that day.
    final day = DateTime(y, now.month, now.day);
    if (day.month != now.month) continue;
    final found = await backend.itemsBetween(id, day, DateTime(y, now.month, now.day + 1));
    final kept = found.where((i) => i.saveToMemories).firstOrNull;
    if (kept != null) return kept;
  }
  return null;
});

final _itemDocProvider = StreamProvider.family<Item?, String>((ref, id) {
  final pairId = ref.watch(pairIdProvider);
  if (pairId == null) return Stream.value(null);
  return ref.watch(backendProvider).watchItem(pairId, id);
});

/// One item, kept live: from [itemsProvider], or on its own when it's older
/// than the items loaded (a link from a notification).
final itemByIdProvider = Provider.family<AsyncValue<Item?>, String>((ref, id) {
  final items = ref.watch(itemsProvider);
  final known = items.value?.where((i) => i.id == id).firstOrNull;
  if (known != null) return AsyncData(known);
  if (!items.hasValue) return const AsyncLoading();
  return ref.watch(_itemDocProvider(id));
});

final sendsTodayProvider = StreamProvider<SendsToday>((ref) {
  ref.watch(authUidProvider);
  return ref.watch(backendProvider).watchSendsToday();
});

final sendsLeftProvider = Provider<int?>((ref) {
  if (ref.watch(isPlusProvider)) return null; // unlimited
  final today = ref.watch(sendsTodayProvider).value;
  // Past midnight the count is yesterday's (the clock re-checks every minute).
  final reset = today?.resetsAt;
  final used = today == null || (reset != null && !reset.isAfter(_now(ref))) ? 0 : today.used;
  return (FreeLimits.sendsPerDay - used).clamp(0, 999);
});

final latestTapProvider = StreamProvider<Tap?>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(null);
  return ref.watch(backendProvider).watchLatestTap(id);
});

/// Sends saved offline, waiting for a connection.
final queuedSendsProvider = StreamProvider<int>((ref) => ref.watch(backendProvider).watchQueuedSends());

/// Offline sends that couldn't go out once back online (until dismissed).
final failedSendsProvider = StreamProvider<List<FailedSend>>((ref) => ref.watch(backendProvider).watchFailedSends());

final missMetersProvider = StreamProvider<List<MissMeter>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchMissMeters(id);
});

/// Today's miss meter, or null before anyone answered. "Today" is the
/// pair's day (the server keys the meter by it), so both partners share one
/// even in different timezones. Re-checked every minute for midnight.
final todayMissMeterProvider = Provider<MissMeter?>((ref) {
  ref.watch(clockProvider);
  final tz = ref.watch(pairProvider).value?.timezone ?? 'UTC';
  final key = todayKeyIn(tz);
  final list = ref.watch(missMetersProvider).value ?? const <MissMeter>[];
  return list.where((m) => m.date == key).firstOrNull;
});

/// Ticks every minute so sealed capsules unlock on screen without a reload.
final clockProvider = StreamProvider<DateTime>(
  (ref) => Stream<DateTime>.periodic(const Duration(minutes: 1), (_) => DateTime.now()),
);

DateTime _now(Ref ref) => ref.watch(clockProvider).value ?? DateTime.now();

final capsulesProvider = StreamProvider<List<Capsule>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchCapsules(id);
});

/// Unlocked capsules for me that I haven't opened yet.
final newCapsulesProvider = Provider<List<Capsule>>((ref) {
  final me = ref.watch(authUidProvider).value;
  final now = _now(ref);
  return (ref.watch(capsulesProvider).value ?? const <Capsule>[]).where((c) => c.isNewFor(me, now)).toList();
});

/// Locked content of a capsule (cached by the backend once read).
final capsuleContentProvider = FutureProvider.autoDispose.family<CapsuleContent, Capsule>(
  (ref, capsule) => ref.watch(backendProvider).openCapsule(capsule),
);

final timelineProvider = StreamProvider<List<TimelineEntry>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchTimeline(id);
});

final shrinesProvider = StreamProvider<Map<String, Shrine>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const {});
  return ref.watch(backendProvider).watchShrines(id);
});

/// How many of the newest chat messages [messagesProvider] keeps live. The
/// chat asks for more when you scroll to the top ([MessagesWindow.grow]) and
/// goes back to [first] when it closes: every message in the window is a
/// Firestore read each time the app starts listening again.
class MessagesWindow extends Notifier<int> {
  static const first = 100;
  static const page = 200;

  @override
  int build() {
    ref.watch(pairIdProvider);
    return first;
  }

  void grow() => state += page;

  void reset() {
    if (state > first) state = first;
  }
}

final messagesWindowProvider = NotifierProvider<MessagesWindow, int>(MessagesWindow.new);

final messagesProvider = StreamProvider<List<ChatMessage>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchMessages(id, limit: ref.watch(messagesWindowProvider));
});

final chatStateProvider = StreamProvider<Map<String, ChatState>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const {});
  return ref.watch(backendProvider).watchChatState(id);
});

/// Partner messages newer than my last read (a call you took or declined
/// isn't news; a missed one is).
final unreadChatProvider = Provider<int>((ref) {
  final me = ref.watch(authUidProvider).value;
  if (me == null) return 0;
  final states = ref.watch(chatStateProvider);
  final messages = ref.watch(messagesProvider).value ?? const <ChatMessage>[];
  // Until it's known what I read, every message would count as new.
  if (states.isLoading && !states.hasValue) return 0;
  final readAt = states.value?[me]?.readAt;
  return messages
      .where(
        (m) =>
            m.senderId != me &&
            !m.isDeleted &&
            !m.isQuietCall &&
            !m.isExpired(_now(ref)) &&
            (readAt == null || m.createdAt.isAfter(readAt)),
      )
      .length;
});

final goodnightsProvider = StreamProvider<List<Goodnight>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchGoodnights(id);
});

/// Tonight's ritual (null until someone says goodnight).
final tonightProvider = Provider<Goodnight?>((ref) {
  return Goodnight.tonight(
    ref.watch(goodnightsProvider).value ?? const <Goodnight>[],
    _now(ref),
    me: ref.watch(authUidProvider).value,
    partnerUid: ref.watch(partnerUidProvider),
    partnerTimezone: ref.watch(partnerProvider).value?.timezone,
  );
});

final moodLogProvider = StreamProvider<List<MoodEntry>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchMoodLog(id);
});

final todayQuestionProvider = StreamProvider<DailyQuestion?>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(null);
  return ref.watch(backendProvider).watchTodayQuestion(id);
});

/// How many past questions [pastQuestionsProvider] loads; the history
/// screen asks for more as you scroll down.
class PastQuestionsWindow extends Notifier<int> {
  static const first = 120;
  static const page = 120;

  @override
  int build() {
    ref.watch(pairIdProvider);
    return first;
  }

  void grow() => state += page;
}

final pastQuestionsWindowProvider = NotifierProvider<PastQuestionsWindow, int>(PastQuestionsWindow.new);

final pastQuestionsProvider = StreamProvider<List<DailyQuestion>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchPastQuestions(id, limit: ref.watch(pastQuestionsWindowProvider));
});

/// Every calendar event (past and future), sorted by date.
final eventsProvider = StreamProvider<List<Countdown>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchCountdowns(id);
});

/// Upcoming events marked "show as countdown", soonest first (Home, the
/// countdown widget, the countdown strip on the calendar).
final countdownsProvider = Provider<AsyncValue<List<Countdown>>>((ref) {
  // Worked out again when the day changes, so a passed event drops off.
  ref.watch(clockProvider.select((t) => dayKey(t.value ?? DateTime.now())));
  final now = DateTime.now();
  return ref
      .watch(eventsProvider)
      .whenData(
        (all) =>
            all.where((c) => c.showAsCountdown && c.daysLeft(now) >= 0).toList()
              ..sort((a, b) => a.nextMoment(now).compareTo(b.nextMoment(now))),
      );
});

final todoListsProvider = StreamProvider<List<TodoList>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchTodoLists(id);
});

final todosProvider = StreamProvider<List<Todo>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchTodos(id);
});

final wishesProvider = StreamProvider<List<Wish>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchWishes(id);
});

final wishClaimsProvider = StreamProvider<Set<String>>((ref) {
  final id = ref.watch(pairIdProvider);
  ref.watch(authUidProvider);
  if (id == null) return Stream.value(const {});
  return ref.watch(backendProvider).watchMyWishClaims(id);
});

/// Your own "How well do you know me?" questions, newest first.
final myQuestionsProvider = StreamProvider<List<MyQuestion>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchMyQuestions(id);
});

final gamesProvider = StreamProvider<List<Game>>((ref) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(const []);
  return ref.watch(backendProvider).watchGames(id);
});

final _gameDocProvider = StreamProvider.family<Game?, String>((ref, gameId) {
  final id = ref.watch(pairIdProvider);
  if (id == null) return Stream.value(null);
  return ref.watch(backendProvider).watchGame(id, gameId);
});

/// A game from the recent list, or read on its own when a link or
/// notification points at an older one.
final gameByIdProvider = Provider.family<AsyncValue<Game?>, String>((ref, id) {
  final games = ref.watch(gamesProvider);
  final known = games.value?.where((g) => g.id == id).firstOrNull;
  if (known != null) return AsyncData(known);
  if (games.isLoading && !games.hasValue) return const AsyncLoading();
  return ref.watch(_gameDocProvider(id));
});

/// Resolves an image reference (local path or storage path) for display.
/// A lookup that failed (offline) is tried again when the connection comes
/// back, and after a wait that doubles from a minute up to half an hour (a
/// photo that's gone shouldn't be asked for every minute), instead of
/// leaving the picture blank until the app restarts.
final imageUrlProvider = FutureProvider.family<String?, String?>((ref, refPath) async {
  final url = await ref.watch(backendProvider).resolveImage(refPath);
  if (refPath == null) return url;
  if (url != null) {
    _imageTries.remove(refPath);
  } else if (refPath.isNotEmpty && !refPath.startsWith('/')) {
    void back() {
      if (ChatMediaCache.online.value) ref.invalidateSelf();
    }

    final tries = _imageTries[refPath] = (_imageTries[refPath] ?? 0) + 1;
    ChatMediaCache.watchNetwork();
    ChatMediaCache.online.addListener(back);
    final again = Timer(Duration(minutes: math.min(30, 1 << math.min(tries - 1, 5))), ref.invalidateSelf);
    ref.onDispose(() {
      ChatMediaCache.online.removeListener(back);
      again.cancel();
    });
  }
  return url;
});

/// Failed lookups in a row, per photo, for [imageUrlProvider]'s wait.
final _imageTries = <String, int>{};

// ------------------------------------------------------------- settings

class ThemeModeNotifier extends Notifier<ThemeMode> {
  static const _key = 'theme_mode';

  @override
  ThemeMode build() {
    final v = ref.watch(prefsProvider).getString(_key);
    return ThemeMode.values.firstWhere((m) => m.name == v, orElse: () => ThemeMode.system);
  }

  Future<void> set(ThemeMode mode) async {
    state = mode;
    await ref.read(prefsProvider).setString(_key, mode.name);
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);

/// Cards closed on Home with their ✕, on this phone for good: what they
/// offer is still on its own page.
class HomeHidden extends Notifier<Set<String>> {
  static const _key = 'home_hidden';
  static const widgetNudge = 'widget_nudge';

  @override
  Set<String> build() => (ref.watch(prefsProvider).getStringList(_key) ?? const []).toSet();

  Future<void> hide(String card) async {
    state = {...state, card};
    await ref.read(prefsProvider).setStringList(_key, state.toList());
  }
}

final homeHiddenProvider = NotifierProvider<HomeHidden, Set<String>>(HomeHidden.new);

/// Small persisted onboarding flags.
class OnboardingFlags extends Notifier<Set<String>> {
  static const _key = 'onboarding_flags';
  static const widgetTutorial = 'widget_tutorial';
  static const notifications = 'notifications';
  static const ageAsked = 'age_asked';
  static const reviewAsked = 'review_asked';

  /// Kept per account: signing out and back in doesn't replay the steps
  /// ("You're connected", the widget, notifications); another account on
  /// this phone gets its own.
  String? _accountKey;

  @override
  Set<String> build() {
    final prefs = ref.watch(prefsProvider);
    final uid = ref.watch(authUidProvider).value;
    _accountKey = uid == null ? null : '${_key}_$uid';
    final mine = _accountKey == null ? null : prefs.getStringList(_accountKey!);
    if (mine != null) return mine.toSet();
    // From before flags were per account (or signed out): the shared list.
    return (prefs.getStringList(_key) ?? const []).toSet();
  }

  Future<void> mark(String flag) async {
    state = {...state, flag};
    final prefs = ref.read(prefsProvider);
    await prefs.setStringList(_accountKey ?? _key, state.toList());
    // The welcome steps belong to this pair: someone new gets them again.
    final pairId = ref.read(pairIdProvider);
    if (flag == widgetTutorial && _accountKey != null && pairId != null) {
      await prefs.setString('${_accountKey}_pair', pairId);
    }
  }

  /// Now in [pairId]: if the welcome steps were done with someone else,
  /// they show again ("You and C are connected!", the widget, alerts).
  /// The same pair back (restored within 7 days) doesn't replay them.
  Future<void> pairIs(String pairId) async {
    final key = _accountKey;
    if (key == null) return;
    final prefs = ref.read(prefsProvider);
    final done = prefs.getString('${key}_pair');
    if (done == null) {
      // Done before this was kept: it was for this pair.
      if (state.contains(widgetTutorial)) await prefs.setString('${key}_pair', pairId);
      return;
    }
    if (done == pairId || !state.contains(widgetTutorial)) return;
    state = {...state}..remove(widgetTutorial);
    await prefs.setStringList(key, state.toList());
  }

  /// Forgets this account's steps (its deletion), and the shared list.
  Future<void> clear() async {
    state = {};
    final prefs = ref.read(prefsProvider);
    await prefs.remove(_key);
    if (_accountKey != null) await prefs.remove(_accountKey!);
  }

  /// Signing out: this account's steps stay for its next sign-in; the
  /// shared list (an older app's) goes, so another account starts fresh.
  Future<void> signedOut() async {
    final prefs = ref.read(prefsProvider);
    if (_accountKey != null && prefs.getStringList(_accountKey!) == null) {
      await prefs.setStringList(_accountKey!, state.toList());
    }
    await prefs.remove(_key);
  }
}

final onboardingFlagsProvider = NotifierProvider<OnboardingFlags, Set<String>>(OnboardingFlags.new);

/// A Plus widget theme tried for a day after watching an ad. Kept on this
/// phone: the theme only colours this phone's widgets, and the pair doc
/// takes Plus themes from Plus pairs only.
class WidgetThemeTrial extends Notifier<({String id, DateTime until})?> {
  static const _key = 'widget_theme_trial_v1';

  @override
  ({String id, DateTime until})? build() {
    final parts = ref.watch(prefsProvider).getString(_key)?.split('|');
    final until = parts?.length == 2 ? DateTime.tryParse(parts![1]) : null;
    return until == null ? null : (id: parts![0], until: until);
  }

  Future<void> start(String id) async {
    final until = DateTime.now().add(const Duration(hours: 24));
    state = (id: id, until: until);
    await ref.read(prefsProvider).setString(_key, '$id|${until.toIso8601String()}');
  }

  Future<void> clear() async {
    state = null;
    await ref.read(prefsProvider).remove(_key);
  }
}

final widgetThemeTrialProvider = NotifierProvider<WidgetThemeTrial, ({String id, DateTime until})?>(
  WidgetThemeTrial.new,
);

/// Your saved widget theme (on the pair doc).
String savedWidgetTheme(Ref ref) {
  final me = ref.read(authUidProvider).value;
  return (me == null ? null : ref.read(pairProvider).value?.widgetTheme[me]) ?? WidgetThemes.classic;
}

/// The theme this phone's widgets use: a running ad trial, else your saved one.
String myWidgetTheme(Ref ref) {
  final trial = ref.read(widgetThemeTrialProvider);
  if (trial != null && trial.until.isAfter(DateTime.now())) return trial.id;
  return savedWidgetTheme(ref);
}

final myWidgetThemeProvider = Provider<String>((ref) {
  ref
    ..watch(widgetThemeTrialProvider)
    ..watch(authUidProvider)
    ..watch(pairProvider.select((p) => p.value?.widgetTheme));
  return myWidgetTheme(ref);
});

/// True while this phone deletes the account: the router stays put (the
/// server unpairs first, which would otherwise jump to pairing mid-delete).
class AccountDeleting extends Notifier<bool> {
  @override
  bool build() => false;

  bool get value => state;
  set value(bool v) => state = v;
}

final accountDeletingProvider = NotifierProvider<AccountDeleting, bool>(AccountDeleting.new);

/// True while an email sign-in gets its account ready (EmailSignInScreen):
/// the router stays there, with its button busy, instead of going back to
/// the first screen until the profile is written.
class EmailSigningIn extends Notifier<bool> {
  @override
  bool build() => false;

  bool get value => state;
  set value(bool v) => state = v;
}

final emailSigningInProvider = NotifierProvider<EmailSigningIn, bool>(EmailSigningIn.new);

/// Whether the pre-sign-in intro (onboarding 1-3) has been seen. Kept apart
/// from [OnboardingFlags] so signing out does not replay it.
class IntroSeen extends Notifier<bool> {
  static const _key = 'intro_seen';

  @override
  bool build() => ref.watch(prefsProvider).getBool(_key) ?? false;

  Future<void> markSeen() async {
    state = true;
    await ref.read(prefsProvider).setBool(_key, true);
  }
}

final introSeenProvider = NotifierProvider<IntroSeen, bool>(IntroSeen.new);

/// Flips to true once the branded splash has been on screen long enough to
/// read, so a fast auth check does not flash it away.
class SplashGate extends Notifier<bool> {
  static const minDuration = Duration(milliseconds: 2200);

  /// Set by `main()` before startup work, so time spent initialising (with
  /// the splash already on screen) counts towards [minDuration].
  static DateTime started = DateTime.now();

  @override
  bool build() {
    final left = minDuration - DateTime.now().difference(started);
    if (left <= Duration.zero) return true;
    final timer = Timer(left, () => state = true);
    ref.onDispose(timer.cancel);
    return false;
  }
}

final splashGateProvider = NotifierProvider<SplashGate, bool>(SplashGate.new);
