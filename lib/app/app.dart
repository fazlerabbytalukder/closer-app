import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:closer_app/app/providers.dart';
import 'package:closer_app/app/router.dart';
import 'package:closer_app/app/update_gate.dart';
import 'package:closer_app/core/data/firebase/fcm_background.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/calls.dart';
import 'package:closer_app/core/services/live_sync.dart';
import 'package:closer_app/core/services/notification_preview.dart';
import 'package:closer_app/core/services/notifications.dart';
import 'package:closer_app/core/services/push_types.dart';
import 'package:closer_app/core/services/usage_metrics.dart';
import 'package:closer_app/core/services/widget_bridge.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/offline_bar.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:closer_app/core/ui/tap_guard.dart';
import 'package:closer_app/features/call/call_screen.dart';
import 'package:closer_app/features/call/ongoing_call_bar.dart';
import 'package:closer_app/features/chat/chat_screen.dart';
import 'package:closer_app/features/lock/app_lock_gate.dart';
import 'package:closer_app/features/onboarding/intro_screens.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_callkit_incoming/entities/entities.dart';
import 'package:flutter_callkit_incoming/flutter_callkit_incoming.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class CloserApp extends ConsumerStatefulWidget {
  const CloserApp({super.key});

  @override
  ConsumerState<CloserApp> createState() => _CloserAppState();
}

class _CloserAppState extends ConsumerState<CloserApp> with WidgetsBindingObserver {
  final _subs = <StreamSubscription<Object?>>[];
  final _messengerKey = GlobalKey<ScaffoldMessengerState>();
  String? _deviceRegisteredFor;

  /// Whether notifications were allowed when last looked (null: not yet).
  bool? _notificationsOn;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_registerIfJustAllowed());
    unawaited(_wireLinks());
    unawaited(WidgetBridge.installedCount());
    ref.listenManual(pairProvider, (_, next) {
      if (next.value != null) unawaited(UsageMetrics.instance.milestone(UsageMilestone.pairingCompleted));
    }, fireImmediately: true);
    // Re-register the push token on every launch and sign-in, so a new phone,
    // a reinstall or a rotated token keeps receiving notifications. Waits for
    // the user doc (meProvider) so the timezone write never creates it early.
    ref.listenManual<AsyncValue<AppUser?>>(meProvider, (_, next) {
      final uid = next.value?.uid;
      if (uid == null) {
        _deviceRegisteredFor = null;
        return;
      }
      if (uid == _deviceRegisteredFor) return;
      _deviceRegisteredFor = uid;
      unawaited(
        ref.read(backendProvider).registerDevice(askPermission: false).catchError((Object e) {
          debugPrint('registerDevice on launch failed: $e');
        }),
      );
    }, fireImmediately: true);
  }

  /// Shows a push that arrived while the app is open (reveals, letters, game
  /// turns...) as a banner, unless the user is already on its screen.
  void _showNotice(ForegroundNotice n, GoRouter router) {
    final messenger = _messengerKey.currentState;
    if (messenger == null) return;
    final route = n.route;
    if (route != null && router.routerDelegate.currentConfiguration.uri.path == route) return;
    // The chat is usually pushed on top, so the path above doesn't show it:
    // never banner a chat message over the chat itself.
    if (route == '/chat' && ChatScreen.isOpen) return;
    final shown = NotificationPreviews.text(
      mode: NotificationPreviews.read(ref.read(prefsProvider)),
      title: n.title,
      body: n.body ?? '',
      senderName: n.senderName,
      l10n: context.l10n,
    );
    showToastCard(
      messenger,
      title: shown.title,
      message: shown.body,
      icon: AppIcons.notificationsActiveFilled,
      tone: SoftTone.pink,
      duration: const Duration(seconds: 5),
      actionLabel: route == null ? null : context.l10n.content(n.action ?? 'Open'),
      onAction: route == null
          ? null
          : () {
              if (route == '/call' && CallScreen.isOpen) return;
              openRoute(router, route);
            },
    );
  }

  /// Widget taps, notification taps and invite App Links all route through
  /// go_router (plan 5.3 step 7, section 13).
  Future<void> _wireLinks() async {
    final router = ref.read(routerProvider);
    final opening = <String>{};
    void open(String link) {
      // Notifications made on the phone carry closer:// links (as the
      // widget does), not routes: pushing one as it is opened an error page.
      final route = link.startsWith('closer:') ? routeForLink(Uri.parse(link)) : link;
      if (!route.startsWith('/')) return;
      // "Call back" from a missed call notification: like an accepted call,
      // wait for the app to leave the splash, and never start a second one.
      if (route == '/call') {
        unawaited(
          _pastSplash(router).then((_) {
            if (!CallScreen.isOpen) unawaited(router.push('/call'));
          }),
        );
        return;
      }
      // On a cold start the redirect sends every route back to the splash
      // while sign-in loads, so a slow one ended on Home instead.
      final starting = !_leftSplash(router);
      // One tap can arrive from more than one plugin. Pushed at the same
      // moment, the copies cancelled each other and nothing opened.
      if (!opening.add(route)) return;
      unawaited(
        _pastSplash(router).then((_) {
          Timer(const Duration(milliseconds: 500), () => opening.remove(route));
          // The app opens there by itself.
          if (starting && route == '/home') return;
          // Already in the chat: don't stack a second copy on top of it.
          if (route == '/chat' && ChatScreen.isOpen) return;
          openRoute(router, route);
        }),
      );
    }

    final widgetUri = await WidgetBridge.initialLaunchUri();
    if (widgetUri != null && widgetUri.scheme == 'closer') open(routeForLink(widgetUri));
    _subs.add(
      WidgetBridge.clicks.listen((uri) {
        if (uri != null && uri.scheme == 'closer') open(routeForLink(uri));
      }),
    );

    final launchRoute = NotificationService.instance.takeLaunchRoute();
    if (launchRoute != null) open(launchRoute);
    _subs.add(NotificationService.instance.taps.listen(open));

    // Taps on notifications the server sent (their `route` data field).
    if (!ref.read(backendProvider).isSimulated) {
      void openMessage(RemoteMessage? m) {
        final data = m?.data ?? const <String, dynamic>{};
        // "is calling you" (the ringing push was held back): ring it here
        // so it can be answered. Over already: the server says so and the
        // ringing stops at once; the chat opens underneath either way.
        if (data['type'] == PushTypes.callNudge && '${data['callId'] ?? ''}'.isNotEmpty) {
          unawaited(CallRinger.ring(data).catchError((Object e) => debugPrint('nudge ring: $e')));
        }
        final route = data['route'];
        if (route is String && route.startsWith('/')) open(route);
      }

      try {
        openMessage(await FirebaseMessaging.instance.getInitialMessage());
        _subs.add(FirebaseMessaging.onMessageOpenedApp.listen(openMessage));
      } on Object {
        // Firebase not initialised (tests).
      }
      _subs.add(foregroundNotices.listen((n) => _showNotice(n, router)));
      _wireCalls(router);
    }

    try {
      final links = AppLinks();
      // Only invite App Links here; closer:// widget links arrive through
      // home_widget above.
      void handle(Uri uri) {
        if (uri.scheme == 'https' && uri.pathSegments.firstOrNull == 'i') {
          router.go(routeForLink(uri));
        } else if (uri.scheme == 'closer' && uri.host == 'chat') {
          // Chat-head notification / "Open in Duosy" from the bubble.
          open('/chat');
        } else if (uri.scheme == 'closer' && uri.host == 'moment') {
          // "Open Duosy" on an event's pop-up.
          open('/calendar');
        }
      }

      final initial = await links.getInitialLink();
      if (initial != null) handle(initial);
      _subs.add(links.uriLinkStream.listen(handle));
    } on Object {
      // app_links unavailable (tests).
    }
  }

  /// Empty before the router has shown anything.
  static bool _leftSplash(GoRouter router) =>
      !const {'', '/splash'}.contains(router.routerDelegate.currentConfiguration.uri.path);

  /// Completes once the router shows a real screen (not the launch splash),
  /// plus a beat for the redirect to settle; gives up waiting after 20 s.
  static Future<void> _pastSplash(GoRouter router) async {
    final delegate = router.routerDelegate;
    bool ready() => _leftSplash(router);
    final waited = Stopwatch()..start();
    const limit = Duration(seconds: 20);
    do {
      if (!ready()) {
        final done = Completer<void>();
        void check() {
          if (ready() && !done.isCompleted) done.complete();
        }

        delegate.addListener(check);
        await done.future.timeout(limit - waited.elapsed, onTimeout: () {});
        delegate.removeListener(check);
      }
      await Future<void>.delayed(const Duration(milliseconds: 300));
      // Again if it went back to the splash meanwhile.
    } while (!ready() && waited.elapsed < limit);
  }

  /// Answers from the phone's incoming-call screen (and its ongoing-call
  /// notification's "Hang up").
  void _wireCalls(GoRouter router) {
    final opening = <String>{};
    void openCall(String id) {
      // The accept can arrive twice (event + app start): open it once.
      if (CallScreen.current == id || !opening.add(id)) return;
      unawaited(CallRinger.pickingUp(id));
      // Its "is calling you" notice would ring it again if tapped.
      unawaited(cancelCallNudge());
      // On a cold start the redirect sends every route back to /splash
      // while sign-in loads, which would close the call screen (and its
      // dispose hangs up). Open it once the app has left the splash, and
      // after an earlier call's "Call ended" moment has closed.
      unawaited(
        _pastSplash(router)
            .then((_) async {
              for (var i = 0; i < 30 && CallScreen.isOpen && CallScreen.current != id; i++) {
                await Future<void>.delayed(const Duration(milliseconds: 100));
              }
              if (CallScreen.current != id) unawaited(router.push('/call/$id'));
            })
            .whenComplete(() => opening.remove(id)),
      );
    }

    final backend = ref.read(backendProvider);
    try {
      _subs.add(
        FlutterCallkitIncoming.onEvent.listen((event) {
          switch (event) {
            case CallEventActionCallAccept(:final callKitParams):
              openCall(callKitParams.id);
            case CallEventActionCallDecline(:final callKitParams):
              unawaited(
                backend.endCall(callKitParams.id, decline: true).catchError((Object e) => debugPrint('decline: $e')),
              );
            case CallEventActionCallTimeout(:final id):
              unawaited(backend.endCall(id, timeout: true).catchError((Object e) => debugPrint('timeout: $e')));
            case CallEventActionCallEnded(:final callKitParams):
              // "Hang up" on the ongoing-call notification: the call screen
              // hangs up (with the right reason). It also lands here when
              // the screen ends the call, or when ringing is stopped for a
              // call that's over or answered on another of your devices.
              // Without a call screen this phone isn't in the call, so it
              // mustn't end it on the server (Decline and timeout have
              // their own events above).
              CallScreen.requestHangUp(callKitParams.id);
            default:
          }
        }),
      );
      // Accepted from the ringing screen while the app was closed.
      unawaited(
        CallRinger.acceptedOnLaunch().then((id) {
          if (id != null) openCall(id);
        }),
      );
    } on Object catch (e) {
      debugPrint('call events: $e');
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Plan 5.4: on app open / resume, refresh all widgets.
    if (state == AppLifecycleState.resumed) {
      unawaited(UsageMetrics.instance.startSession());
      unawaited(WidgetBridge.installedCount());
      ref.read(liveSyncProvider).onChange();
      unawaited(_registerIfJustAllowed());
    }
  }

  /// Notifications turned on in Android's settings (after "Not now"): send
  /// the push token on coming back, not only at the next start. Looks on
  /// the phone each time; only a change from off to on calls the server.
  Future<void> _registerIfJustAllowed() async {
    final was = _notificationsOn;
    bool on;
    try {
      on = await NotificationService.instance.areEnabled();
    } on Object catch (e) {
      debugPrint('areEnabled: $e');
      return;
    }
    _notificationsOn = on;
    if (!mounted || was != false || !on || _deviceRegisteredFor == null) return;
    try {
      await ref.read(backendProvider).registerDevice(askPermission: false);
    } on Object catch (e) {
      debugPrint('registerDevice on resume failed: $e');
    }
  }

  /// The heading font goes by the phone's language when none is picked.
  @override
  void didChangeLocales(List<Locale>? locales) => setState(() {});

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    for (final s in _subs) {
      unawaited(s.cancel());
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(liveSyncProvider);
    final router = ref.watch(routerProvider);
    final mode = ref.watch(pairModeProvider);
    final themeMode = ref.watch(themeModeProvider);
    AppTheme.useHeadingFontFor(languageOnScreen(ref.watch(appLanguageProvider)).name);
    return MaterialApp.router(
      title: 'Duosy',
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: _messengerKey,
      routerConfig: router,
      // Ignore taps while a page, dialog or sheet opens or closes.
      // The green "back to your call" bar sits above every page.
      // Below it, a grey bar while there's no internet.
      // Too old a build: only the update page.
      // Locked: the PIN page over everything.
      builder: (context, child) => StatusBarIcons(
        child: UpdateGate(
          child: AppLockGate(
            child: TapGuard(
              child: OngoingCallBar(
                child: OfflineBar(
                  child: SplashUntilRouted(router: router, child: child ?? const SizedBox.shrink()),
                ),
              ),
            ),
          ),
        ),
      ),
      theme: AppTheme.build(Brightness.light, mode),
      darkTheme: AppTheme.build(Brightness.dark, mode),
      themeMode: themeMode,
      localizationsDelegates: const [AppLocalizations.delegate, ...GlobalMaterialLocalizations.delegates],
      locale: ref.watch(appLanguageProvider)?.locale,
      // Only languages whose text is all translated (AppLanguage.ready):
      // otherwise a German phone gets German pickers around English screens.
      supportedLocales: [for (final l in AppLanguage.available) l.locale],
    );
  }
}
