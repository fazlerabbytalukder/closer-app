import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/data/firebase/fcm_background.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/always_with_me.dart';
import 'package:closer_app/core/services/chat_media_cache.dart';
import 'package:closer_app/core/services/event_alarms.dart';
import 'package:closer_app/core/services/notifications.dart';
import 'package:closer_app/core/services/phone_words.dart';
import 'package:closer_app/core/services/push_types.dart';
import 'package:closer_app/core/services/widget_bridge.dart';
import 'package:closer_app/core/services/widget_contract.dart';
import 'package:closer_app/features/chat/chat_heads.dart';
import 'package:closer_app/features/chat/chat_screen.dart';
import 'package:closer_bubbles/closer_bubbles.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Keeps the home-screen widgets and notifications in step with the
/// partner's activity while the app process is alive. (When the app is
/// closed, the FCM background handler does the same job in production.)
///
/// Watch [liveSyncProvider] once from the app root to activate it.
final liveSyncProvider = Provider<LiveSync>((ref) {
  final sync = LiveSync(ref);
  // Names of the notification kinds, and the alarm screen's own words.
  void setWords() => unawaited(applyLanguage(backgroundL10n(ref.read(prefsProvider))));

  void setAlarms() {
    final events = ref.read(eventsToRingProvider);
    if (events == null) return;
    unawaited(EventAlarms.sync(events, ref.read(prefsProvider), mode: ref.read(pairModeProvider)));
  }

  ref
    ..listen(pairProvider, (_, _) => sync.onChange(), fireImmediately: true)
    ..listen(partnerProvider, (_, _) => sync.onChange())
    ..listen(latestTapProvider, (_, _) => sync.onChange())
    ..listen(countdownsProvider, (_, _) => sync.onChange())
    ..listen(todayQuestionProvider, (_, _) => sync.onChange())
    ..listen(gamesProvider, (_, _) => sync.onChange())
    ..listen(itemsProvider, (_, _) => sync.onChange())
    ..listen(missMetersProvider, (_, _) => sync.onChange())
    ..listen(capsulesProvider, (_, _) => sync.onChange())
    ..listen(messagesProvider, (_, _) => sync.onChange())
    // Voice notes, snaps and photos download as soon as they arrive (not
    // after the widget/notification work, which can wait on the network).
    ..listen(messagesProvider, (_, _) => sync.syncMedia(), fireImmediately: true)
    ..listen(goodnightsProvider, (_, _) => sync.onChange())
    ..listen(widgetThemeTrialProvider, (_, _) => sync.onChange())
    ..listen(appLanguageProvider, (prev, next) {
      setWords();
      if (prev == next) return;
      sync.onChange();
      setAlarms();
      // The server's notifications are in this language from now on.
      unawaited(
        ref
            .read(backendProvider)
            .registerDevice(askPermission: false)
            .catchError((Object e) => debugPrint('language: $e')),
      );
    }, fireImmediately: true)
    // Calendar pop-ups, and reminders that ring as an alarm, set on this phone.
    ..listen(eventsToRingProvider, (_, _) => setAlarms(), fireImmediately: true)
    // Theirs say "date" or "hang out".
    ..listen(pairModeProvider, (_, _) => setAlarms())
    // Left this pair (unpaired, paired again, signed out, another account):
    // the chat head and its conversation shortcut with that person go, and
    // what was already announced here starts afresh (another partner's
    // weeks-old photo mustn't pop up as new, nor this one's be skipped).
    ..listen(pairIdProvider, (prev, next) {
      // For the push handler: a late push from an earlier pair is dropped.
      unawaited(rememberCurrentPair(ref.read(prefsProvider), next));
      if (next != null) unawaited(ref.read(onboardingFlagsProvider.notifier).pairIs(next));
      if (prev != null && next != prev) {
        unawaited(ChatBubbles.dismiss().catchError((Object e) => debugPrint('bubbles dismiss: $e')));
        unawaited(sync.forgetAnnounced());
      }
    })
    ..listen(authUidProvider, (prev, next) {
      if (prev?.value != null && next.value == null) {
        unawaited(WidgetBridge.clear());
      }
    });
  // Heart badge expiry needs a redraw even without data changes.
  // (Also retries media downloads that failed for want of a connection.)
  final timer = Timer.periodic(const Duration(minutes: 5), (_) {
    sync
      ..onChange()
      ..syncMedia();
  });
  ref.onDispose(timer.cancel);
  return sync;
});

/// The events whose pop-ups and alarms this phone has set. Null until it's
/// known who's in and what they planned: [eventsProvider] is empty while that
/// loads, and that would stop an alarm that's ringing or was put off.
final eventsToRingProvider = Provider<List<Countdown>?>((ref) {
  final me = ref.watch(meProvider).value;
  if (me == null) return null;
  if (me.pairId == null) return const [];
  return switch (ref.watch(eventsProvider)) {
    AsyncData(:final value, isLoading: false) => value,
    _ => null,
  };
});

class LiveSync {
  LiveSync(this._ref);

  final Ref _ref;
  Timer? _debounce;
  bool _primed = false;

  static const _kItem = notifiedItemKey;
  static const _kTap = notifiedTapKey;
  static const _kMemory = 'always_memory_v1';
  static const _kReveal = 'notified_reveal';
  static const _kGames = 'notified_games';
  static const _kMiss = 'notified_miss';
  static const _kCapsules = 'notified_capsules';
  static const _kChat = 'notified_chat';
  static const _kChatAt = 'notified_chat_at';
  static const _kGoodnight = 'notified_goodnight';

  /// Forgets what was announced on this phone (see liveSyncProvider): the
  /// next sync primes it again from what's there, without notifying.
  Future<void> forgetAnnounced() async {
    _primed = false;
    final prefs = _ref.read(prefsProvider);
    for (final k in [_kItem, _kTap, _kMemory, _kReveal, _kGames, _kMiss, _kCapsules, _kChat, _kChatAt, _kGoodnight]) {
      await prefs.remove(k);
    }
  }

  /// Downloads the chat's voice notes, snaps and photos as they arrive, so a
  /// tap plays or opens them at once.
  void syncMedia() {
    final me = _ref.read(authUidProvider).value;
    final messages = _ref.read(messagesProvider).value;
    if (me == null || messages == null) return;
    ChatMediaCache.sync(_ref.read(backendProvider), messages, me);
  }

  void onChange() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), _run);
  }

  Future<void> _run() async {
    final me = _ref.read(authUidProvider).value;
    final user = _ref.read(meProvider).value;
    if (me == null || user == null) return;
    final pair = _ref.read(pairProvider).value;
    if (pair == null) {
      if (user.pairId == null) await WidgetBridge.clear();
      return;
    }
    final partner = _ref.read(partnerProvider).value;
    final partnerUid = pair.partnerOf(me);
    final latest = pair.latestItemByUser[partnerUid];
    final tap = _ref.read(latestTapProvider).value;
    final partnerTap = tap != null && tap.senderId == partnerUid ? tap : null;
    final countdowns = _ref.read(countdownsProvider).value ?? const [];
    final backend = _ref.read(backendProvider);

    String? image;
    if (latest?.thumbPath != null) {
      image = await backend.resolveImage(latest!.thumbPath);
    }
    final now = DateTime.now();
    final partnerName = (pair.nicknames[me]?.isNotEmpty ?? false) ? pair.nicknames[me]! : partner?.displayName ?? '';
    // The day's memory is picked once and kept until tomorrow (the photo
    // mustn't change during the day as items come and go).
    final prefs = _ref.read(prefsProvider);
    final todayKey = dayKey(now);
    String? memoryId;
    String? memoryThumb;
    var kept = prefs.getString(_kMemory)?.split('|');
    if (kept?.length != 3) kept = null;
    final loaded = _ref.read(itemsProvider);
    final count = loaded.value?.length ?? 0;
    final window = _ref.read(itemsWindowProvider);
    final picked = kept != null && kept[0] == todayKey;
    // With the widget on the home screen, today's is picked from further back
    // than the newest few (all of those are read again for it); this runs
    // again once they're loaded. Until then: yesterday's.
    final shown = !picked && await WidgetBridge.isInstalled(WidgetReceivers.alwaysWithMe);
    final digging = loaded.isLoading || (shown && window < ItemsWindow.deep && count >= window);
    if (kept != null && (picked || digging)) {
      memoryId = kept[1];
      memoryThumb = kept[2];
    }
    if (!picked && digging) {
      if (shown) _ref.read(itemsWindowProvider.notifier).deepen(loaded: count);
    } else if (!picked) {
      final memory = AlwaysWithMe.memoryOfTheDay(loaded.value ?? const [], partnerUid: partnerUid, now: now);
      if (memory != null && memory.thumbPath != null) {
        memoryId = memory.id;
        memoryThumb = memory.thumbPath;
        // Not kept without the widget: once it's added, one is picked for it.
        if (shown) await prefs.setString(_kMemory, '$todayKey|${memory.id}|${memory.thumbPath}');
      }
    }
    final l10n = backgroundL10n(prefs);
    final memoryImage = memoryThumb == null ? null : await backend.resolveImage(memoryThumb);
    final heartUntil = partnerTap?.createdAt.add(const Duration(hours: 1));
    await WidgetBridge.sync(
      WidgetSnapshot(
        paired: true,
        language: l10n.localeName,
        partnerName: latest != null && latest.secret ? l10n.ntAdmirer : partnerName,
        mode: pair.mode,
        latestImage: image,
        latestHasImage: latest?.thumbPath != null,
        latestItemId: latest?.itemId,
        latestType: latest?.type,
        latestCaption: latest?.caption ?? '',
        latestSentAt: latest?.sentAt,
        heartUntil: heartUntil != null && heartUntil.isAfter(DateTime.now()) ? heartUntil : null,
        partnerMood: switch (Mood.current(partner?.mood, DateTime.now())) {
          final m? => '${m.emoji} ${l10n.mood(m.label)}',
          null => '',
        },
        themeId: savedWidgetTheme(_ref),
        trialThemeId: _ref.read(widgetThemeTrialProvider)?.id ?? '',
        trialUntil: _ref.read(widgetThemeTrialProvider)?.until,
        countdown: countdowns.isEmpty ? null : countdowns.first,
        nextCountdown: countdowns.length < 2 ? null : countdowns[1],
        streak: pair.streak.count,
        plantStage: pair.plant.stage,
        plantHealth: pair.plant.health,
        tapEmoji: partnerTap?.info.emojiFor(pair.mode) ?? '',
        lastMetAt: pair.lastMetAt,
        memoryImage: memoryImage,
        memoryId: memoryId,
        alwaysMessage: AlwaysWithMe.message(
          mode: pair.mode,
          now: now,
          partnerName: partnerName,
          partnerTap: partnerTap,
          l10n: l10n,
        ),
        alwaysMessageUntil: partnerTap?.createdAt.add(AlwaysWithMe.tapShownFor),
        alwaysDailyLine: AlwaysWithMe.message(mode: pair.mode, now: now, l10n: l10n),
      ),
    );

    await _notify(me, pair, partner, latest, partnerTap, image);
  }

  Future<void> _notify(
    String me,
    Pair pair,
    AppUser? partner,
    LatestItem? latest,
    Tap? partnerTap,
    String? image,
  ) async {
    final prefs = _ref.read(prefsProvider);
    // The push handler (another isolate) may have announced it already.
    await prefs.reload();
    final l10n = backgroundL10n(prefs);
    final nick = pair.nicknames[me];
    final name = (nick?.isNotEmpty ?? false)
        ? nick!
        : (partner?.displayName.isNotEmpty ?? false)
        ? partner!.displayName
        : l10n.ntPerson;
    final notif = NotificationService.instance;
    final question = _ref.read(todayQuestionProvider).value;
    final games = _ref.read(gamesProvider).value ?? const <Game>[];
    final prefsN = _ref.read(meProvider).value?.notificationPrefs ?? const NotificationPrefs();

    // First run after start: remember current state without notifying, so
    // old events don't pop up again.
    if (!_primed) {
      _primed = true;
      if (prefs.getString(_kItem) == null && latest != null) {
        await prefs.setString(_kItem, latest.itemId);
      }
      if (prefs.getString(_kTap) == null && partnerTap != null) {
        await prefs.setString(_kTap, partnerTap.id);
      }
    }

    final quiet = _inQuietHours(prefsN);

    if (latest != null && prefs.getString(_kItem) != latest.itemId) {
      await prefs.setString(_kItem, latest.itemId);
      if (!quiet) {
        await notif.show(
          channel: Channels.partnerItems,
          senderName: latest.secret ? l10n.ntAdmirer : name,
          title: latest.secret
              ? l10n.ntAdmirerSent(latest.type.name)
              : '${l10n.ntSent(latest.type.name, name)} ${pair.mode.post}',
          body: latest.caption.isEmpty ? l10n.ntOnHome : latest.caption,
          imagePath: image != null && !image.startsWith('http') ? image : null,
          route: '/reply',
          id: 1001,
        );
      }
    }

    if (partnerTap != null && prefs.getString(_kTap) != partnerTap.id) {
      await prefs.setString(_kTap, partnerTap.id);
      if (prefsN.taps && !quiet) {
        await notif.show(
          channel: Channels.taps,
          senderName: name,
          title: partnerTap.info.saidBy(name, l10n, pair.mode),
          body: l10n.ntTapOneBack,
          // Where one is sent back, as from the push (fcm_background).
          route: '/reply',
          id: 1002,
        );
      }
    }

    if (question != null && question.revealed && prefs.getString(_kReveal) != question.date) {
      await prefs.setString(_kReveal, question.date);
      if (prefsN.questions && !quiet) {
        await notif.show(
          channel: Channels.dailyQuestion,
          title: l10n.ntRevealed,
          body: l10n.ntSeeWhat(name, l10n.content(question.text)),
          route: '/question',
          tag: PushTypes.questionRevealed,
        );
      }
    }

    final miss = _ref.read(todayMissMeterProvider);
    if (miss != null) {
      final partnerAnswered = miss.answeredBy.contains(pair.partnerOf(me));
      final state = miss.revealed ? 'revealed' : (partnerAnswered ? 'partner' : 'none');
      final key = '${miss.date}:$state';
      final worthIt = miss.revealed || (partnerAnswered && miss.myValue == null);
      if (prefs.getString(_kMiss) != key && worthIt) {
        await prefs.setString(_kMiss, key);
        if (prefsN.questions && !quiet) {
          await notif.show(
            channel: Channels.dailyQuestion,
            title: miss.revealed ? l10n.ntMissRevealed : l10n.ntMissHow(name),
            body: miss.revealed ? l10n.ntMissWho : l10n.ntMissAnswered(name),
            route: '/miss-meter',
            tag: miss.revealed ? PushTypes.missMeterRevealed : PushTypes.missMeterAnswered,
          );
        }
      }
    }

    // Reasons, letters and surprises that just unlocked for me.
    final now = DateTime.now();
    final capsules = _ref.read(capsulesProvider).value ?? const <Capsule>[];
    final ready = capsules.where((c) => c.isNewFor(me, now)).toList();
    final seenCapsules = prefs.getStringList(_kCapsules);
    if (seenCapsules == null) {
      // First run: don't announce what was already waiting.
      await prefs.setStringList(_kCapsules, ready.map((c) => c.id).toList());
    } else {
      final seen = seenCapsules.toSet();
      final unseen = ready.where((c) => !seen.contains(c.id)).toList();
      if (unseen.isNotEmpty) {
        seen.addAll(unseen.map((c) => c.id));
        // Keep the list from growing forever.
        final keep = capsules.map((c) => c.id).toSet();
        await prefs.setStringList(_kCapsules, seen.where(keep.contains).toList());
        if (!quiet) {
          final c = unseen.first;
          final (title, body, route) = switch (c.kind) {
            CapsuleKind.reason => (l10n.ntReason(name, pair.mode.warm), l10n.ntReasonReady, '/reasons'),
            CapsuleKind.letter => (
              l10n.ntLetter(name, pair.mode.post),
              c.title.isEmpty ? l10n.ntRead : '“${c.title}”',
              '/letters/${c.id}',
            ),
            CapsuleKind.surprise => (l10n.ntSurprise(name), l10n.ntUnwrap, '/surprises'),
          };
          // Same slot as the server's push for it ("…_unlocked").
          await notif.show(
            channel: Channels.partnerItems,
            title: title,
            body: body,
            route: route,
            tag: PushTypes.unlocked(c.kind),
          );
        }
      }
    }

    // New chat messages (not while the chat is open).
    final partnerUid = pair.partnerOf(me);
    final messages = _ref.read(messagesProvider).value ?? const <ChatMessage>[];
    // Deleted ones count too: when they unsend their newest message, the
    // one before it isn't new (it was told already), so nothing to show.
    final lastFromPartner = messages.lastWhere(
      (m) => m.senderId == partnerUid,
      orElse: () => ChatMessage(id: '', senderId: '', createdAt: DateTime(0)),
    );
    final notice = switch (lastFromPartner.type) {
      // Their own words stay as they are.
      MessageType.text => lastFromPartner.noticeText,
      _ => l10n.content(lastFromPartner.noticeText),
    };
    // A photo / voice still uploading waits: it is told once the file is
    // there (and never if the upload is cancelled), like the server's push.
    if (lastFromPartner.id.isNotEmpty && !lastFromPartner.uploading && prefs.getString(_kChat) != lastFromPartner.id) {
      final first = prefs.getString(_kChat) == null;
      // Older than the last one told: the newer ones are gone (deleted, or
      // "after viewing" ones cleared), so this one isn't news.
      final toldAt = prefs.getInt(_kChatAt);
      final older = toldAt != null && lastFromPartner.createdAt.millisecondsSinceEpoch <= toldAt;
      await prefs.setString(_kChat, lastFromPartner.id);
      if (!older) await prefs.setInt(_kChatAt, lastFromPartner.createdAt.millisecondsSinceEpoch);
      // It reached this phone: "Delivered" on their side.
      unawaited(_ref.read(backendProvider).markChatDelivered().catchError((Object e) => debugPrint('delivered: $e')));
      // A call you were just on doesn't need telling, only a missed one.
      if (!first &&
          !older &&
          !lastFromPartner.isDeleted &&
          !lastFromPartner.isQuietCall &&
          !ChatScreen.isOpen &&
          // A missed call is told even with chat notifications off.
          (prefsN.chat || lastFromPartner.isMissedCall) &&
          !quiet) {
        if (WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed) {
          // App in front: a banner in the app, not a notification or chat
          // head on top of it (the push stays quiet then, see fcm_background).
          showForegroundNotice(
            lastFromPartner.isMissedCall
                ? ForegroundNotice(
                    title: name,
                    senderName: name,
                    body: l10n.ntMissedCall,
                    route: '/call',
                    action: l10n.ntCallBack,
                  )
                : ForegroundNotice(title: name, senderName: name, body: notice, route: '/chat'),
          );
        } else if (!await claimChatNotice(lastFromPartner.id)) {
          // The push handler announced it already (app in the background).
        } else if (lastFromPartner.isMissedCall) {
          // Not fcm_background's helper: in the running app that would set up
          // the notification plugin again and lose its tap handling.
          await cancelCallNudge();
          await NotificationService.instance.showMissedCall(name);
        } else {
          // As a chat head when allowed (same notification id, so the push
          // and this listener never show it twice).
          final bubbled = await ChatHeads.notify(
            prefs,
            name: name,
            photo: partner?.photoUrl,
            message: notice,
            messageId: lastFromPartner.id,
          );
          if (!bubbled) {
            await rememberPlainChatNotice(prefs, lastFromPartner.id);
            await notif.show(
              channel: Channels.chat,
              title: name,
              senderName: name,
              body: notice,
              route: '/chat',
              id: 1007,
              lines: await addPlainChatLine(prefs, lastFromPartner.id, notice),
            );
          }
        }
      }
    }

    // The partner said goodnight.
    final tonight = _ref.read(tonightProvider);
    if (tonight != null && tonight.doneBy(partnerUid) && prefs.getString(_kGoodnight) != tonight.night) {
      await prefs.setString(_kGoodnight, tonight.night);
      if (prefsN.chat && !quiet) {
        await notif.show(
          channel: Channels.chat,
          title: l10n.ntGoodnight(name),
          senderName: name,
          body: tonight.doneBy(me) ? l10n.ntSweet : l10n.ntSayBack,
          route: '/goodnight',
          tag: PushTypes.goodnight,
        );
      }
    }

    final seenGames = (prefs.getStringList(_kGames) ?? const []).toSet();
    for (final g in games) {
      final myTurn =
          (g.status == GameStatus.guesserTurn && g.guesserUid == me) ||
          (g.status == GameStatus.done && g.subjectUid == me);
      final key = '${g.id}:${g.status.name}';
      if (myTurn && !seenGames.contains(key)) {
        seenGames.add(key);
        if (!quiet) {
          await notif.show(
            channel: Channels.gameTurns,
            title: g.status == GameStatus.done
                ? l10n.ntGuessed(name)
                // Only their own questions: they didn't answer anything first.
                : g.questions.every((q) => q.preset)
                ? l10n.ntGameSent(name)
                : l10n.ntGameTurn(name),
            body: g.status == GameStatus.done
                ? l10n.ntGameScore(l10n.digits(g.score), l10n.digits(g.questions.length))
                : l10n.ntGameHow,
            route: '/games/${g.id}',
            // The server's push for the same turn (see games.ts).
            tag: g.status == GameStatus.done ? PushTypes.gameDone : PushTypes.gameTurn,
          );
        }
      }
    }
    await prefs.setStringList(_kGames, seenGames.toList());
  }

  bool _inQuietHours(NotificationPrefs p) {
    final s = p.quietStart;
    final e = p.quietEnd;
    if (s == null || e == null) return false;
    final h = DateTime.now().hour;
    return s <= e ? (h >= s && h < e) : (h >= s || h < e);
  }
}
