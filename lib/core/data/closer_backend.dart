import 'package:closer_app/core/models/chat_library.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/notification_preview.dart';

/// The Play reviewers' account (DEMO_EMAIL in functions/src/demo.ts).
const demoEmail = 'demo@duosy.test';

/// Free-tier limits (plan section 2). Plus removes them. Real enforcement is
/// on the server; the app mirrors them for counters and paywall triggers.
abstract final class FreeLimits {
  static const sendsPerDay = 10;
  static const rewardedExtraSends = 3;

  /// Ads that unlock more sends, per day (functions/src/common.ts).
  static const rewardedGrantsPerDay = 1;
  static const countdowns = 3;
  static const memoriesDays = 30;
  static const tapCooldown = Duration(seconds: 10);
}

/// The single seam between the Flutter app and its backend.
///
/// Two implementations exist:
/// * `LocalBackend` — everything on device (plus a simulated partner) so the
///   app runs without any cloud setup.
/// * `FirebaseBackend` — Firestore/Storage/Functions/FCM as described in the
///   plan. The default; `--dart-define=CLOSER_BACKEND=local` picks the demo.
///
/// Every stream emits the current value on listen and then each change.
abstract class CloserBackend {
  /// Short id shown in debug screens ("local" / "firebase").
  String get name;

  /// Whether this backend simulates the partner on device.
  bool get isSimulated;

  Future<void> init();

  // ---------------------------------------------------------------- auth
  /// Current uid, or null when signed out.
  Stream<String?> authState();
  String? get currentUid;

  /// Google sign-in on Firebase; creates a local account on LocalBackend.
  Future<void> signInWithGoogle();

  /// An account with its own password. One of them, [demoEmail], is for
  /// Google Play's reviewers and always connected to a made-up partner
  /// (functions/src/demo.ts).
  Future<void> signInWithEmail(String email, String password);

  /// Makes an account and signs in. Also mails a link to confirm the address:
  /// not needed to go on, but a mistyped one can't get a new password.
  Future<void> signUpWithEmail(String email, String password);

  /// Mails a link to choose a new password. Never says whether the address
  /// has an account.
  Future<void> sendPasswordReset(String email);
  Future<void> signOut();

  // --------------------------------------------------------------- users
  Stream<AppUser?> watchUser(String uid);
  Future<void> updateProfile({String? displayName, String? photoFilePath});

  /// Onboarding choice before pairing: couple / best friends and, optionally,
  /// what the other person is to you ([RelationLabel] id).
  Future<void> setPendingMode(PairMode mode, {String? label});
  Future<void> updateMood(Mood mood);
  Future<void> updateStatus(StatusText status);
  Future<void> setAgeConfirmed({required bool confirmed});
  Future<void> updateNotificationPrefs(NotificationPrefs prefs);
  Future<void> updateNotificationPreview(NotificationPreview preview);

  // ------------------------------------------------------------- pairing
  Future<Invite> createInvite(PairMode mode);

  /// Throws [CloserException] for expired / used / own / unknown codes.
  Future<void> acceptInvite(String code);
  Future<void> unpair();
  Future<void> deleteAccount();

  /// Exports memories; returns a local file path or a download URL. Pass
  /// [pairId] for the pair just left (see [recentPair]).
  Future<String> exportMemories({String? pairId});

  /// The pair left within the last 7 days, whose memories can still be
  /// exported until `until` — or null.
  Future<({String pairId, String partnerName, bool partnerDeleted, DateTime until})?> recentPair();

  Stream<Pair?> watchPair(String pairId);

  /// Relationship settings. [mode] and [anniversary] are shared by both
  /// members; [label] (what you call your partner) and [nickname] are yours.
  /// Pass an empty [nickname] to clear it, [clearAnniversary] to remove the
  /// date. Changing [mode] drops labels that don't fit the new mode.
  Future<void> updateRelationship({
    PairMode? mode,
    DateTime? anniversary,
    bool clearAnniversary = false,
    String? label,
    String? nickname,
  });

  /// "We met today": when the two last saw each other (not in the future).
  Future<void> setLastMet(DateTime when);

  // --------------------------------------------------------------- items
  /// Throws [LimitReachedException] ('sends') when the free limit is hit, and
  /// [SendQueuedException] when it was saved to send once back online.
  Future<Item> sendItem(SendRequest request);

  /// Sends waiting for a connection (see [SendQueuedException]).
  Stream<int> watchQueuedSends();

  /// The oldest app build still supported, and where to get a newer one
  /// (content/app: minBuild, updateUrl). Older builds are asked to update.
  /// minBuild 0 when not set, or before sign-in.
  Stream<({int minBuild, String? updateUrl})> watchMinBuild();

  /// Chat photos, snaps and voice messages waiting for a connection, so the
  /// chat can keep showing them ("waiting for internet") until they go.
  Stream<List<QueuedChat>> watchQueuedChat();

  /// Drops a waiting chat send (the user changed their mind).
  Future<void> discardQueuedChat(String id);

  /// "Tap to retry" on a kept failed send: it goes out with the next flush.
  Future<void> retryQueuedChat(String id);

  /// Queued sends that couldn't go out once back online, until dismissed.
  Stream<List<FailedSend>> watchFailedSends();
  Future<void> dismissFailedSends();
  Stream<List<Item>> watchItems(String pairId, {int limit = 200});

  /// The pair's first item ever (the live list only has the newest ones).
  Future<Item?> firstItem(String pairId);

  /// Items sent between [from] and [to] (any age: the live list holds only
  /// the newest), oldest first, at most [limit].
  Future<List<Item>> itemsBetween(String pairId, DateTime from, DateTime to, {int limit = 10});

  /// One item, live (null once deleted).
  Stream<Item?> watchItem(String pairId, String itemId);

  /// How many chat messages ([ActivityKind.chat]: not events or unsent
  /// ones) or items [uid] sent in [from, to). A count, not the documents:
  /// about one Firestore read whatever the number.
  Future<int> countActivity(
    String pairId,
    ActivityKind kind, {
    required String uid,
    required DateTime from,
    required DateTime to,
  });

  /// Today's sends, net of rewarded bonus sends, and when the count resets
  /// (null: no sends yet).
  Stream<SendsToday> watchSendsToday();

  /// Grants +3 sends today after a rewarded ad (server-verified in prod).
  Future<void> grantRewardedSends();

  /// Resolves an item image reference (storage path / local path) to
  /// something an image widget can show: an absolute file path or a URL.
  Future<String?> resolveImage(String? ref);

  /// Sets (or with null, removes) the caller's reaction on an item.
  Future<void> reactToItem(String itemId, String? emoji);

  /// Reveals the sender of the caller's own secret-admirer item.
  Future<void> revealSecret(String itemId);

  /// Takes back one of the caller's own items (the wrong photo): it's gone
  /// for both, files too, and their widget goes back to the one before.
  Future<void> deleteItem(String itemId);

  // ---------------------------------------------------------------- taps
  /// Rate limited to one per [FreeLimits.tapCooldown]. [kind] is a
  /// [TapKind] id.
  Future<void> sendTap({String kind = 'heart'});
  Stream<Tap?> watchLatestTap(String pairId);

  // -------------------------------------------------------- miss meter
  /// Recent days, newest first, with the caller's private value merged in.
  Stream<List<MissMeter>> watchMissMeters(String pairId);

  /// Saves today's 0..[MissMeter.max] value; reveals when both answered.
  Future<void> submitMissMeter(int value);

  // ----------------------------------------------------- daily question
  Stream<DailyQuestion?> watchTodayQuestion(String pairId);
  Stream<List<DailyQuestion>> watchPastQuestions(String pairId, {int limit = 120});

  /// Answers [question] (the one on screen). If today's question changed
  /// meanwhile (a pack switch, the morning's new one), it's refused rather
  /// than filed under a question that wasn't the one answered.
  Future<void> submitAnswer(String text, {DailyQuestion? question});
  Future<void> setQuestionPack(String packId);

  /// Asks the partner (by push) to confirm they're 18+ for the Spicy pack.
  /// Returns 'sent', or why not: 'already' (they have), 'night' (it's night
  /// for them) or 'recent' (asked in the last 12 hours).
  Future<String> askAdultConfirm();

  // ------------------------------------------------- calendar / countdowns
  /// Every calendar event, past and future, sorted by date. Countdowns are
  /// events with `showAsCountdown`.
  Stream<List<Countdown>> watchCountdowns(String pairId);

  /// Creates or updates a calendar event. Throws [LimitReachedException]
  /// ('countdowns') when a free pair adds a 4th countdown.
  Future<void> saveCountdown(Countdown countdown);
  Future<void> deleteCountdown(String id);

  /// Date planner: rate a date 1..5 (marks it done for both).
  Future<void> rateDate(String eventId, int hearts);

  /// Shared date goal; null removes it.
  Future<void> setDateGoal(DateGoal? goal);

  // --------------------------------------------------------------- to-dos
  Stream<List<TodoList>> watchTodoLists(String pairId);

  /// Returns the list id.
  Future<String> saveTodoList(TodoList list);

  /// Deletes the list and its tasks.
  Future<void> deleteTodoList(String id);
  Stream<List<Todo>> watchTodos(String pairId);
  Future<void> saveTodo(Todo todo);
  Future<void> setTodoDone(String id, {required bool done});
  Future<void> deleteTodo(String id);

  // ------------------------------------------------------------- wishlist
  Stream<List<Wish>> watchWishes(String pairId);
  Future<void> saveWish(Wish wish);
  Future<void> deleteWish(String id);
  Future<void> setWishDone(String id, {required bool done});

  /// Ids of the partner's gift wishes the caller has secretly claimed.
  Stream<Set<String>> watchMyWishClaims(String pairId);
  Future<void> claimWish(String wishId, {required bool claim});

  // -------------------------------------------------------------- media
  /// Compresses and stores a picked photo for capsules, the timeline or the
  /// shrine. Returns a reference for [resolveImage].
  Future<String> uploadPhoto(String localPath);

  // ------------------------------------------------- capsules (sealed love)
  /// Every envelope in the pair (reasons, letters, surprises), newest first.
  Stream<List<Capsule>> watchCapsules(String pairId);

  /// Writes the envelope and its locked content. The envelope's id may be empty.
  Future<void> sendCapsule(Capsule envelope, CapsuleContent content);

  /// Reads the content. Throws [CloserException] while it is still locked.
  Future<CapsuleContent> openCapsule(Capsule capsule);

  /// Receiver only: marks an unlocked capsule as opened.
  Future<void> markCapsuleOpened(String capsuleId);

  /// Author only.
  Future<void> deleteCapsule(String capsuleId);

  // ------------------------------------------------------------ timeline
  /// Stored moments, oldest first (auto moments are added by the UI).
  Stream<List<TimelineEntry>> watchTimeline(String pairId);
  Future<void> saveTimelineEntry(TimelineEntry entry);
  Future<void> deleteTimelineEntry(String id);

  // -------------------------------------------------------------- shrine
  /// ownerUid → shrine (at most one per member).
  Stream<Map<String, Shrine>> watchShrines(String pairId);

  /// Changes the caller's own shrine: [change] gets the shrine as it is
  /// now on the server, so an edit never overwrites one it didn't see (a
  /// photo still uploading, the partner's view not loaded yet).
  Future<void> updateShrine(Shrine Function(Shrine current) change);

  // ----------------------------------------------------------------- chat
  /// Newest last, at most [limit] of the most recent messages.
  Stream<List<ChatMessage>> watchMessages(String pairId, {int limit = 100});

  Future<ChatHistoryCursor?> chatHistoryAnchor(String pairId);
  Stream<ChatHistoryPage> watchChatHistoryPage(
    String pairId, {
    required ChatHistoryCursor anchor,
    ChatHistoryCursor? before,
    int limit = 100,
  });
  Stream<List<ChatMessage>> watchMessagesByIds(String pairId, Set<String> ids);
  Stream<Set<String>> watchStarredMessageIds(String pairId);
  Future<void> setMessageStarred(String pairId, String messageId, {required bool starred});

  /// Uploads the photo / voice file (if any) and sends the message.
  /// [control] follows the upload's progress and can cancel it.
  Future<void> sendMessage(ChatDraft draft, {UploadControl? control});

  /// Puts photos, snaps and voice messages in the chat right away, marked as
  /// still uploading, so the partner sees them at once (photos with their
  /// blurred preview; several together in one write, so an album shows as
  /// one grid from the start). Returns their message ids, in order, for
  /// [UploadControl.messageId] (with [UploadControl.announced]) of the sends
  /// that fill in the files. Empty when this backend doesn't need it.
  Future<List<String>> announceMessages(List<ChatDraft> drafts);

  /// Takes back an announced message whose upload was stopped or dropped.
  Future<void> discardAnnounced(String messageId);
  Future<void> reactToMessage(String messageId, String? emoji);

  /// Sender only: replaces the message with "Deleted message". A saved one
  /// is unsaved too, so it goes on its old disappearing schedule.
  Future<void> deleteMessage(ChatMessage message);

  /// Either member: takes the message out of your own chat only ([hidden]
  /// false puts it back). The partner still has it.
  Future<void> hideMessage(String messageId, {required bool hidden});

  /// Either member: a saved message never disappears (its disappearing
  /// setting becomes "never"); unsaving puts the old setting back, so it
  /// goes on that schedule again. Only [ChatMessage.canSave] messages.
  Future<void> setMessageSaved(ChatMessage message, {required bool saved});

  /// Partner only: counts one opening of a snap. When it's used up the
  /// photo is deleted (by a function on Firebase).
  Future<void> openSnap(String messageId);

  /// Partner only: their voice note was played ("after viewing" chats
  /// delete it only after that).
  Future<void> markVoicePlayed(String messageId);

  /// Posts a system line: "📸 took a screenshot" / "⬇️ saved a photo".
  Future<void> sendChatEvent(ChatEvent event, {ReplyRef? about, ChatTtl? ttl});

  /// Disappearing messages for new messages; posts a line in the chat.
  Future<void> setChatTtl(ChatTtl ttl);

  /// Not the owner of the setting: asks the partner (who set it) to change
  /// it to [ttl]. Posts a request card in the chat they can accept.
  Future<void> requestChatTtl(ChatTtl ttl);

  /// The owner says no to the partner's [request] (a [ChatEvent.ttlRequest]).
  Future<void> declineChatTtl(ChatMessage request);

  /// "After viewing" messages: call when leaving the chat (closed or app
  /// in the background) and when opening it. Deletes the "after viewing"
  /// messages both of you have seen (yours once your partner read them),
  /// unless your partner has the chat open right now: then they clear them
  /// when they leave. Saved messages are never touched.
  Future<void> clearViewedMessages();

  /// Marks the chat as on your screen (call about every minute while it
  /// is) or not, so "after viewing" messages aren't deleted under you.
  Future<void> setChatOpen({required bool open});

  /// While a call is live (about every minute): this phone is still on it.
  /// If both phones die, the call ends at the last of these, not hours later.
  Future<void> markInCall({required bool on});

  /// uid → read / typing state.
  Stream<Map<String, ChatState>> watchChatState(String pairId);

  /// Read up to [upTo]: the newest of the partner's messages that was on
  /// screen (its own time, not now: a write that waits offline mustn't
  /// count messages that came in meanwhile as seen).
  Future<void> markChatRead({required DateTime upTo});

  /// This phone has the partner's latest messages ("Delivered" for them).
  Future<void> markChatDelivered();

  // ---------------------------------------------------------------- calls
  /// Rings the partner; returns how to join the call's audio channel.
  Future<CallJoin> startCall();

  /// The partner picks up a ringing call.
  Future<CallJoin> answerCall(String callId);

  /// Declines, cancels or hangs up ([timeout]: nobody answered in time).
  /// [failed]: answered, but the audio never connected. [decline]: the
  /// ringing screen's Decline (ignored for a call answered elsewhere).
  Future<void> endCall(String callId, {bool timeout = false, bool failed = false, bool decline = false});

  /// The caller's ring ran out: ends the call unless it was answered just
  /// then. Returns the call's status when it didn't end it ("accepted").
  Future<String?> endUnanswered(String callId);

  /// Their phone hasn't confirmed it rings a while in: send an ordinary
  /// "is calling you" notification, which Android shows even then.
  Future<void> nudgeCall(String callId);

  /// Follows one call (null once it's gone).
  Stream<Call?> watchCall(String callId);

  /// Call while typing (throttled by the caller); false clears it.
  Future<void> setTyping({required bool typing});

  /// Stores a recorded voice file; returns a ref for [resolveImage]
  /// (which resolves any media ref, audio included).
  Future<String> uploadAudio(String localPath);

  // ------------------------------------------------------------ goodnight
  /// Recent nights, newest first.
  Stream<List<Goodnight>> watchGoodnights(String pairId);

  /// Saves the caller's entry for tonight (see [Goodnight.keyFor]).
  /// Media paths in [entry] are local files; the backend uploads them.
  /// Says goodnight for [night] (tonight's doc as [Goodnight.tonight] found
  /// it, so both partners share one), or the phone's own night.
  Future<void> sendGoodnight(GoodnightEntry entry, {String? night});

  // -------------------------------------------------------------- insights
  /// Daily moods of both members (from `updateMood`), newest first.
  Stream<List<MoodEntry>> watchMoodLog(String pairId);

  // ---------------------------------------------------------------- games
  Stream<List<Game>> watchGames(String pairId);

  /// One game, however old (watchGames lists only recent ones); null if it's gone.
  Stream<Game?> watchGame(String pairId, String gameId);

  /// Starts a game about you, from [source]'s questions. With [questionIds]
  /// (your own, up to 5) those are used; a game is topped up to 5 with
  /// Duosy's questions.
  Future<Game> startGame({GameSource source = GameSource.duosy, List<String> questionIds = const []});

  /// Your own "How well do you know me?" questions (only yours).
  Stream<List<MyQuestion>> watchMyQuestions(String pairId);

  /// Adds ([MyQuestion.id] empty) or edits one of your questions.
  Future<void> saveMyQuestion(MyQuestion question);
  Future<void> deleteMyQuestion(String id);

  /// Either player calls off an unfinished game.
  Future<void> cancelGame(String gameId);

  /// Sends games on chosen days and time (either partner can change it).
  Future<void> setGameSchedule(GameSchedule schedule);
  Future<void> submitGameAnswers(String gameId, List<int> answers);

  // --------------------------------------------------- themes & premium
  Future<void> setWidgetTheme(String themeId);

  /// Local backend only: toggles Plus for the pair. In production premium is
  /// written by the RevenueCat webhook.
  Future<void> debugSetPremium({required bool active});

  /// FCM / device registration (no-op locally). With [askPermission] false it
  /// never prompts and only registers when notifications are already allowed.
  Future<void> registerDevice({bool askPermission = true});
}

/// Checks a capsule before it is written (both backends; Firestore rules
/// enforce the same limits). Throws [CloserException].
void checkCapsule(Capsule env, CapsuleContent content, {required int reasonsWritten}) {
  final text = content.text.trim();
  switch (env.kind) {
    case CapsuleKind.reason:
      if (text.isEmpty) throw const CloserException('Write your reason first');
      if (text.length > CapsuleContent.maxReason) {
        throw const CloserException('Keep it under ${CapsuleContent.maxReason} characters');
      }
      if (reasonsWritten >= Capsule.maxReasons) {
        throw const CloserException('You’ve written all 100 reasons 🎉');
      }
    case CapsuleKind.letter:
      if (text.isEmpty) throw const CloserException('Write your letter first');
    case CapsuleKind.surprise:
      final type = env.surpriseType;
      if (type == null) throw const CloserException('Pick a kind of surprise');
      if (type == SurpriseType.gift && VirtualGift.byId(content.giftId) == null) {
        throw const CloserException('Pick a gift');
      }
      if (type == SurpriseType.photo && content.photoPath == null) throw const CloserException('Pick a photo');
      if ((type == SurpriseType.note || type == SurpriseType.compliment) && text.isEmpty) {
        throw const CloserException('Write something sweet first');
      }
  }
  if (text.length > CapsuleContent.maxText) throw const CloserException('That’s a bit too long');
  if (env.title.length > Capsule.maxTitle) throw const CloserException('Keep the title short');
}

void checkTimelineEntry(TimelineEntry e) {
  if (e.title.trim().isEmpty) throw const CloserException('Give this moment a title');
  if (e.title.length > TimelineEntry.maxTitle) throw const CloserException('Keep the title short');
  if (e.note.length > TimelineEntry.maxNote) throw const CloserException('That note is a bit long');
}

/// Trims a shrine to its limits before saving.
Shrine clampShrine(Shrine s) {
  String clip(String v, int max) => v.length <= max ? v : v.substring(0, max);
  return Shrine(
    ownerUid: s.ownerUid,
    title: clip(s.title.trim(), Shrine.maxTitle),
    theme: Shrine.themes.contains(s.theme) ? s.theme : Shrine.themes.first,
    coverPath: s.coverPath,
    photos: s.photos.take(Shrine.maxPhotos).toList(),
    favorites: [
      for (final f in s.favorites.take(Shrine.maxFavorites))
        ShrineFavorite(clip(f.label.trim(), 40), clip(f.value.trim(), Shrine.maxText)),
    ],
    messages: [for (final m in s.messages.take(Shrine.maxMessages)) clip(m.trim(), Shrine.maxText)],
    pinnedItemIds: s.pinnedItemIds.take(Shrine.maxPinned).toList(),
  );
}

void checkEvent(Countdown e) {
  if (e.title.trim().isEmpty) throw const CloserException('Give it a name');
  if (e.title.length > Countdown.maxTitle) throw const CloserException('Keep the name short');
  if (e.note.length > Countdown.maxNote) throw const CloserException('That note is a bit long');
  if (e.place.length > Countdown.maxPlace) throw const CloserException('That place is a bit long');
  final end = e.endDate;
  if (end != null && DateTime(end.year, end.month, end.day).isBefore(DateTime(e.date.year, e.date.month, e.date.day))) {
    throw const CloserException('It can’t end before it starts');
  }
}

void checkTodo(Todo t) {
  if (t.text.trim().isEmpty) throw const CloserException('Write the task first');
  if (t.text.length > Todo.maxText) throw const CloserException('Keep the task short');
}

void checkWish(Wish w) {
  if (w.title.trim().isEmpty) throw const CloserException('What is it?');
  if (w.title.length > Wish.maxTitle) throw const CloserException('Keep the name short');
  if (w.note.length > Wish.maxNote) throw const CloserException('That note is a bit long');
  if (w.url.length > Wish.maxUrl) throw const CloserException('That link is too long');
  if (w.price.length > Wish.maxPrice) throw const CloserException('Keep the price short');
}

void checkMessage(ChatDraft d) {
  switch (d.type) {
    case MessageType.text:
      if (d.text.trim().isEmpty) throw const CloserException('Write a message first');
    case MessageType.photo:
      if (d.localPath == null) throw const CloserException('Pick a photo');
    case MessageType.snap:
      if (d.localPath == null) throw const CloserException('Take a snap first');
      if (d.viewLimit < 1 || d.viewLimit > ChatMessage.maxSnapViews) {
        throw const CloserException('It can be opened 1 to 3 times');
      }
      if (d.durationMs > ChatMessage.maxVideoSeconds * 1000 + 1500) {
        throw const CloserException('Video snaps can be up to ${ChatMessage.maxVideoSeconds} seconds');
      }
    case MessageType.event:
      if (d.event == null) throw const CloserException('Unknown event');
      if ((d.event == ChatEvent.ttl || d.event == ChatEvent.ttlRequest || d.event == ChatEvent.ttlDecline) &&
          ChatTtl.tryParse(d.text) == null) {
        throw const CloserException('Unknown setting');
      }
    case MessageType.voice:
      if (d.localPath == null || d.durationMs < 500) throw const CloserException('That voice message was too short');
      if (d.durationMs > ChatMessage.maxVoiceMs) throw const CloserException('Voice messages can be up to 5 minutes');
  }
  if (d.text.length > ChatMessage.maxText) throw const CloserException('That message is too long');
}

void checkGoodnight(GoodnightEntry e) {
  if (e.isEmpty) throw const CloserException('Say goodnight first 🌙');
  if (e.message.length > GoodnightEntry.maxText || e.moment.length > GoodnightEntry.maxText) {
    throw const CloserException('That’s a bit long for a goodnight');
  }
  if (e.voiceMs > ChatMessage.maxVoiceMs) throw const CloserException('Voice notes can be up to 5 minutes');
}
