import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/call_alerts.dart';
import 'package:closer_app/core/services/chat_media_cache.dart';
import 'package:closer_app/core/services/notifications.dart';
import 'package:closer_app/core/services/screen_guard.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/camera_access.dart';
import 'package:closer_app/core/ui/clock.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/loader.dart';
import 'package:closer_app/core/ui/motion.dart';
import 'package:closer_app/core/ui/skeleton.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/voice.dart';
import 'package:closer_app/features/call/call_alerts_help.dart';
import 'package:closer_app/features/call/call_screen.dart';
import 'package:closer_app/features/chat/chat_heads.dart';
import 'package:closer_app/features/chat/chat_library.dart';
import 'package:closer_app/features/chat/chat_library_screen.dart';
import 'package:closer_app/features/chat/chat_message_menu.dart';
import 'package:closer_app/features/chat/chat_outbox.dart';
import 'package:closer_app/features/chat/chat_photos.dart';
import 'package:closer_app/features/chat/chat_style.dart';
import 'package:closer_app/features/chat/snap_camera.dart';
import 'package:closer_app/features/chat/snap_widgets.dart';
import 'package:closer_app/features/love/love_widgets.dart';
import 'package:closer_app/features/me/partner_profile_screen.dart';
import 'package:closer_bubbles/closer_bubbles.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart' show Geolocator;
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_compress/video_compress.dart';

/// Private chat (F11): text, photos, voice messages, disappearing snaps,
/// replies, reactions, "typing…" and "Seen". Screenshots and saved photos
/// show up as a line in the chat for both of you.
class ChatScreen extends ConsumerStatefulWidget {
  const ChatScreen({super.key, this.inBubble = false});

  /// Running inside the chat head (Android bubble).
  final bool inBubble;

  /// True while the chat is on screen (no in-app notifications then).
  /// Counted, so a second copy closing doesn't hide the one still open, and
  /// false while the app is in the background, where the chat isn't seen.
  /// A call screen over the chat hides it too.
  static bool get isOpen =>
      _openCount > _coveredCount && WidgetsBinding.instance.lifecycleState != AppLifecycleState.paused;
  static var _openCount = 0;
  static var _coveredCount = 0;

  /// Some copy of the chat is in view. Every copy reports this one answer
  /// (the one left under a call and the one opened over it share a flag).
  static bool get _shown => _openCount > _coveredCount;

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> with WidgetsBindingObserver {
  final _text = TextEditingController();
  final _focus = FocusNode();
  final _recorder = VoiceRecorder();
  late final _scroll = ScrollController(
    // Attached while building: look once it's laid out.
    onAttach: (_) => WidgetsBinding.instance.addPostFrameCallback((_) => _onScroll()),
  )..addListener(_onScroll);

  /// Scrolled up, away from the newest message: a button leads back.
  final _farUp = ValueNotifier(false);
  ReplyRef? _replyTo;

  /// Ids ticked to delete; null when not choosing.
  Set<String>? _selected;
  bool _recording = false;
  bool _sending = false;
  DateTime _lastTypingSent = DateTime(0);
  Timer? _typingIdle;
  Timer? _readDebounce;
  late final MessagesWindow _window;

  /// Keeps "I'm in the chat" fresh, so "after viewing" messages aren't
  /// deleted while it's on screen.
  Timer? _openBeat;

  /// Photos, snaps and voice messages still uploading, shown at the
  /// bottom of the chat with a spinner until they're sent.
  StreamSubscription<void>? _screenshots;
  DateTime _lastScreenshot = DateTime(0);
  StreamSubscription<bool>? _recordings;

  /// The pair's disappearing setting, kept from the last build.
  ChatTtl _ttl = ChatTtl.fallback;

  /// Kept from initState: timers and dispose must not touch `ref`.
  late final CloserBackend _backend;

  @override
  void initState() {
    super.initState();
    _backend = ref.read(backendProvider);
    _window = ref.read(messagesWindowProvider.notifier);
    ChatScreen._openCount++;
    WidgetsBinding.instance.addObserver(this);
    _text.addListener(_onTextChanged);
    _screenshots = ScreenGuard.screenshots.listen((_) => _onScreenshot());
    _recordings = ScreenGuard.recording.listen(_onRecording);
    // Opened the chat while already recording.
    unawaited(ScreenGuard.isRecording().then((on) => mounted && on ? _onRecording(true) : null));
    _enter();
    if (!widget.inBubble && AppConfig.callsEnabled) unawaited(_checkCallAlerts());
  }

  void _onScroll() {
    if (mounted) _farUp.value = _scroll.hasClients && _scroll.offset > 480;
  }

  /// Down to the newest message (the list runs from the bottom up).
  void _toNewest() {
    if (!_scroll.hasClients || _scroll.offset <= 0) return;
    _scroll.animateTo(0, duration: const Duration(milliseconds: 320), curve: Curves.easeOutCubic);
  }

  /// A few times at most: if calls can't pop up on this phone (or it's one that
  /// turns pop-ups off for new apps), say so and offer the settings.
  Future<void> _checkCallAlerts() async {
    await Future<void>.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;
    final prefs = ref.read(prefsProvider);
    final s = await CallAlerts.needsPrompt(prefs);
    if (s == null || !mounted) return;
    await CallAlerts.markAsked(prefs);
    if (!mounted) return;
    final opened = await showCallAlertsHelp(context, status: s);
    // Only a switch we can't read was in the way, and they went to it.
    if (opened && !s.blocked) await CallAlerts.markDone(prefs);
  }

  /// Chat on screen: mark it open, then clear what you'd both already seen
  /// (a leave that never ran, e.g. the app was killed) before reading.
  /// Counts each time the chat is entered: a leave whose writes are still
  /// going (offline, they wait for the server) stops if you came back.
  int _visit = 0;

  void _enter() {
    _visit++;
    _setOpen(ChatScreen._shown);
    unawaited(NotificationService.instance.cancelChat());
    _openBeat?.cancel();
    _openBeat = Timer.periodic(const Duration(seconds: 60), (_) => _setOpen(ChatScreen._shown));
    // Called from initState too (no setState there): the next build sees it.
    _settling = true;
    unawaited(
      _backend
          .clearViewedMessages()
          // Slow or offline: show the chat anyway.
          .timeout(const Duration(seconds: 2))
          .catchError((Object e) => debugPrint('clearViewed: $e'))
          .whenComplete(() {
            if (!mounted) return;
            setState(() => _settling = false);
            _markRead();
          }),
    );
  }

  /// Entering an "after viewing" chat the partner is in: what you'd seen is
  /// being hidden for you. The messages wait for that, so they don't flash.
  bool _settling = false;

  void _setOpen(bool open) {
    unawaited(_backend.setChatOpen(open: open).catchError((Object e) => debugPrint('setChatOpen: $e')));
  }

  /// Tells the partner (one line per burst of screenshots).
  void _onScreenshot() {
    final now = DateTime.now();
    if (now.difference(_lastScreenshot) < const Duration(seconds: 3)) return;
    _lastScreenshot = now;
    final snap = SnapViewer.showing;
    final about = snap == null ? null : ReplyRef(id: snap.id, senderId: snap.senderId, preview: snap.preview);
    unawaited(
      _backend
          .sendChatEvent(ChatEvent.screenshot, about: about, ttl: _ttl)
          .catchError((Object e) => debugPrint('screenshot event: $e')),
    );
  }

  /// Tells the partner when a screen recording starts (one line per recording).
  Future<void> _onRecording(bool on) async {
    // The line is posted even if the chat closed meanwhile (_backend is kept).
    if (!on || !await ScreenGuard.claimRecordingReport()) return;
    final snap = SnapViewer.showing;
    final about = snap == null ? null : ReplyRef(id: snap.id, senderId: snap.senderId, preview: snap.preview);
    unawaited(
      _backend
          .sendChatEvent(ChatEvent.recording, about: about, ttl: _ttl)
          .catchError((Object e) => debugPrint('recording event: $e')),
    );
  }

  /// Leaving the chat (closed or app sent to the background): "after
  /// viewing" messages you've both seen disappear. Nothing is deleted
  /// while the chat is on screen.
  /// The newest of the partner's messages that was on screen: what "read"
  /// reaches (kept here, as dispose can't use `ref`).
  DateTime? _seenUpTo;

  void _leave() {
    _openBeat?.cancel();
    _openBeat = null;
    _readDebounce?.cancel();
    final covered = _covered;
    final visit = _visit;
    // Back in the chat (or it's gone and another copy is open) since.
    bool back() => mounted && (_visit != visit || !_away) && ChatScreen._shown;
    unawaited(() async {
      try {
        // Everything on screen up to now counts as seen (not under a call).
        final upTo = _seenUpTo;
        if (!covered && upTo != null) await _backend.markChatRead(upTo: upTo);
        if (back()) return;
        await _backend.setChatOpen(open: false);
        if (back()) return;
        await _backend.clearViewedMessages();
      } on Object catch (e) {
        debugPrint('leave chat: $e');
      }
    }());
  }

  bool _away = false;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // A voice note isn't recorded in the background (Android mutes the mic
    // there): it'd go out as minutes of silence once it hit the limit.
    if (state == AppLifecycleState.paused && _recording) unawaited(_cancelRecording());
    if (_inPicker) return;
    if (state == AppLifecycleState.paused && !_away) {
      _away = true;
      _leave();
      _showChatHead();
    } else if (state == AppLifecycleState.resumed && _away) {
      _away = false;
      _enter();
    }
  }

  /// Leaving the app from the chat turns the chat head on by itself
  /// (Settings → Notifications → Chat heads turns it off).
  void _showChatHead() {
    if (widget.inBubble || !Platform.isAndroid) return;
    final prefs = ref.read(prefsProvider);
    if (!ChatHeads.enabled(prefs)) return;
    final partner = ref.read(partnerProvider).value;
    final name = context.l10n.partnerName(ref.read(partnerNameProvider));
    unawaited(() async {
      try {
        if (!await ChatBubbles.areAllowed()) return;
        await ChatHeads.notify(prefs, name: partner?.displayName ?? name, photo: partner?.photoUrl);
      } on Object catch (e) {
        debugPrint('chat head: $e');
      }
    }());
  }

  void _call() {
    FocusManager.instance.primaryFocus?.unfocus();
    CallScreen.start(context, ref);
  }

  Future<void> _pickTtl() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final current = _ttl;
    final pair = ref.read(pairProvider).value;
    final me = ref.read(authUidProvider).value;
    // Whoever set it last owns it: the partner only sees it.
    final canChange = pair?.canChangeChatTtl(me) ?? false;
    final name = _partnerName;
    final picked = await showSoftSheet<ChatTtl>(
      context,
      header: SoftSheetHeader(
        icon: AppIcon(canChange ? AppIcons.timer : AppIcons.lock),
        tone: SoftTone.pink,
        title: context.l10n.chatTtlTitle,
        subtitle: canChange
            ? (pair?.chatTtlBy == null ? context.l10n.chatTtlFirst : context.l10n.chatTtlMine)
            : context.l10n.chatTtlTheirs(name),
      ),
      children: [
        Builder(
          builder: (ctx) => SoftPickGrid(
            picks: [
              for (final t in ChatTtl.values)
                SoftPick(
                  icon: switch (t) {
                    ChatTtl.never => AppIcons.timerOff,
                    ChatTtl.viewed => AppIcons.visibility,
                    _ => null,
                  },
                  number: t.duration == null ? null : t.labelIn(context.l10n).split(' ').first,
                  label: t.duration == null ? t.labelIn(context.l10n) : t.labelIn(context.l10n).split(' ').last,
                  spoken: t == ChatTtl.fallback
                      ? context.l10n.ttlDefault(t.labelIn(context.l10n))
                      : t.labelIn(context.l10n),
                  selected: t == current,
                  onTap: () => Navigator.pop(ctx, t),
                ),
            ],
          ),
        ),
        Text(
          context.l10n.chatTtlViewedHint,
          textAlign: TextAlign.center,
          style: context.tt.bodySmall?.copyWith(color: context.cc.muted),
        ),
      ],
    );
    if (picked == null || picked == current || !mounted) return;
    if (!canChange) {
      // Not theirs to change: send the owner a request they can accept.
      final ok = await runAction(context, () => _backend.requestChatTtl(picked));
      if (ok && mounted) {
        hapticSoft();
        showToast(context, context.l10n.chatTtlAsked(name), icon: AppIcons.sendFilled);
      }
      return;
    }
    final ok = await runAction(context, () => _backend.setChatTtl(picked));
    if (ok && mounted) hapticSoft();
  }

  /// How the request at [idx] ended: the first change, a "no" to it, or a
  /// newer request after it settles it for good, so later changes don't
  /// reopen it.
  static _RequestOutcome _outcomeOf(List<ChatMessage> messages, int idx) {
    final request = messages[idx];
    for (var i = idx + 1; i < messages.length; i++) {
      final m = messages[i];
      if (!m.isEvent) continue;
      if (m.event == ChatEvent.ttl) {
        return (changedTo: ChatTtl.tryParse(m.text), declined: false, replaced: false);
      }
      if (m.event == ChatEvent.ttlDecline && m.replyTo?.id == request.id) {
        return (changedTo: null, declined: true, replaced: false);
      }
      if (m.event == ChatEvent.ttlRequest) {
        return (changedTo: null, declined: false, replaced: true);
      }
    }
    return (changedTo: null, declined: false, replaced: false);
  }

  /// The owner says no to the partner's request.
  Future<void> _declineTtl(ChatMessage request) async {
    final ok = await runAction(context, () => _backend.declineChatTtl(request));
    if (ok && mounted) hapticSoft();
  }

  /// The owner accepts the partner's request from the chat.
  Future<void> _acceptTtl(ChatTtl wanted) async {
    if (wanted == _ttl) return;
    final ok = await runAction(context, () => _backend.setChatTtl(wanted));
    if (ok && mounted) hapticSoft();
  }

  /// A call screen on top: messages arriving meanwhile aren't seen.
  bool _covered = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Runs when a route is pushed over the chat or popped off it. After the
    // frame: the call screen counts itself open in its initState.
    final current = ModalRoute.of(context)?.isCurrent ?? true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // Only the call screen itself: a photo or snap opened over the
      // chat during a call is still the chat being looked at.
      _setCovered(!current && CallScreen.inFront);
    });
  }

  void _setCovered(bool covered) {
    if (covered == _covered) return;
    _covered = covered;
    ChatScreen._coveredCount += covered ? 1 : -1;
    if (_away) return;
    _setOpen(ChatScreen._shown);
    // Back from the call: what came in meanwhile is on screen now.
    if (!covered) _markRead();
  }

  @override
  void dispose() {
    ChatScreen._openCount--;
    // Older pages loaded while scrolling up stop being live.
    if (ChatScreen._openCount == 0) {
      final window = _window;
      unawaited(Future.microtask(window.reset));
    }
    if (_covered) ChatScreen._coveredCount--;
    WidgetsBinding.instance.removeObserver(this);
    if (!_away) {
      if (ChatScreen._shown) {
        // Another copy is still in view (the chat opened over a call): it
        // does the leaving when it goes.
        _openBeat?.cancel();
        _readDebounce?.cancel();
      } else {
        _leave();
      }
    }
    unawaited(_screenshots?.cancel());
    unawaited(_recordings?.cancel());
    _typingIdle?.cancel();
    _readDebounce?.cancel();
    if (_lastTypingSent.isAfter(DateTime.now().subtract(const Duration(seconds: 6)))) {
      unawaited(_backend.setTyping(typing: false).catchError((Object _) {}));
    }
    _text.dispose();
    _focus.dispose();
    _scroll.dispose();
    _farUp.dispose();
    unawaited(_recorder.dispose());
    super.dispose();
  }

  /// Newest partner message already marked read: a write only when one
  /// newer comes (not for your own sends, reactions or sync updates).
  String? _readThrough;

  void _markRead() {
    // Messages arriving while the app is in the background aren't seen:
    // marking them read would let "after viewing" ones be deleted unseen.
    // Nor while a photo is being picked or a snap taken: the chat is hidden.
    if (_away || _covered || _inPicker) return;
    _readDebounce?.cancel();
    _readDebounce = Timer(const Duration(milliseconds: 400), () {
      if (_away || _covered || _inPicker || !mounted) return;
      final partnerUid = ref.read(partnerUidProvider);
      final messages = ref.read(messagesProvider).value;
      if (messages == null) return; // marked once they've loaded
      // Read up to the newest partner message, but never past one still
      // uploading: it isn't seen yet, and "after viewing" would delete it
      // once its upload ends. (One stuck for half an hour has failed; it
      // doesn't hold the rest back.)
      final stuck = DateTime.now().subtract(const Duration(minutes: 30));
      ChatMessage? newest;
      for (final m in messages) {
        if (m.senderId != partnerUid) continue;
        if (m.uploading && m.createdAt.isAfter(stuck)) break;
        if (m.uploading) continue;
        newest = m;
      }
      if (newest == null) return;
      final id = newest.id;
      _seenUpTo = newest.createdAt;
      if (id == _readThrough) return;
      _readThrough = id;
      unawaited(
        _backend.markChatRead(upTo: newest.createdAt).catchError((Object _) {
          if (_readThrough == id) _readThrough = null;
        }),
      );
    });
  }

  /// Runs the camera / gallery picker. It's another app on top, but you
  /// haven't left the chat: no cleanup and no chat head meanwhile.
  Future<T> _picking<T>(Future<T> Function() pick) async {
    _inPicker = true;
    try {
      return await pick();
    } finally {
      _inPicker = false;
      // Back on the chat: what came in meanwhile is on screen now.
      if (mounted) _markRead();
    }
  }

  bool _inPicker = false;

  void _onTextChanged() {
    setState(() {});
    if (_text.text.isEmpty) return;
    final now = DateTime.now();
    if (now.difference(_lastTypingSent) > const Duration(seconds: 4)) {
      _lastTypingSent = now;
      unawaited(_backend.setTyping(typing: true).catchError((Object _) {}));
    }
    _typingIdle?.cancel();
    _typingIdle = Timer(const Duration(seconds: 5), () {
      _lastTypingSent = DateTime(0);
      unawaited(_backend.setTyping(typing: false).catchError((Object _) {}));
    });
  }

  Future<bool> _send(ChatDraft draft) async {
    if (draft.localPath != null) {
      _sendMedia(draft);
      return true;
    }
    setState(() => _sending = true);
    final ok = await runAction(context, () => ref.read(backendProvider).sendMessage(draft.withTtl(_ttl)));
    if (!mounted) return ok;
    setState(() {
      _sending = false;
      if (ok) _replyTo = null;
    });
    if (ok) {
      hapticSoft();
      _toNewest();
      _typingIdle?.cancel();
      _lastTypingSent = DateTime(0);
    }
    return ok;
  }

  /// Photos, snaps and voice: the chat shows it at once with its upload
  /// progress (see [ChatOutbox]); the composer stays free meanwhile.
  void _sendMedia(ChatDraft draft) {
    ref.read(chatOutboxProvider.notifier).send(draft.withTtl(_ttl));
    setState(() => _replyTo = null);
    hapticSoft();
    _toNewest();
    _typingIdle?.cancel();
    _lastTypingSent = DateTime(0);
  }

  Future<void> _sendText() async {
    final t = _text.text.trim();
    if (t.isEmpty) return;
    _text.clear();
    final sent = await _send(ChatDraft(text: t, replyTo: _replyTo));
    // Refused (not connected, too long…): the words come back to the box
    // instead of being lost, unless something new was typed meanwhile.
    if (!sent && mounted && _text.text.isEmpty) {
      _text
        ..text = t
        ..selection = TextSelection.collapsed(offset: t.length);
    }
  }

  /// A first line picked from an empty chat: in the box, to send or change.
  void _useStarter(String line) {
    hapticSoft();
    _text
      ..text = line
      ..selection = TextSelection.collapsed(offset: line.length);
    _focus.requestFocus();
  }

  Future<void> _pickPhoto() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final source = await showSoftSheet<ImageSource>(
      context,
      header: SoftSheetHeader(
        icon: const AppIcon(AppIcons.image),
        title: context.l10n.chatSendPhoto,
        subtitle: context.l10n.chatSendPhotoHint(_partnerName),
      ),
      children: const [PhotoSourcePicks()],
    );
    if (source == null) return;
    // From the gallery, several at once (up to 10).
    final List<XFile> picked;
    if (source == ImageSource.gallery) {
      picked = await _picking(
        () => ImagePicker().pickMultiImage(maxWidth: 2000, maxHeight: 2000, imageQuality: 90, limit: 10),
      );
    } else {
      final XFile? one;
      try {
        one = await _picking(
          () => ImagePicker().pickImage(source: source, maxWidth: 2000, maxHeight: 2000, imageQuality: 90),
        );
      } on PlatformException catch (e) {
        if (isCameraDenied(e) && mounted) await showCameraDenied(context);
        return;
      }
      picked = [?one];
    }
    if (picked.isEmpty || !mounted) return;
    if (picked.length > 1) return _sendPhotos(picked);
    final x = picked.single;
    // No limit: a normal photo. 1 to 3: it locks after that many views.
    final views = await showPhotoViewsSheet(context, x.path, _partnerName);
    if (views == null || !mounted) return;
    if (views == 0) {
      final caption = _text.text.trim();
      _text.clear();
      await _send(ChatDraft(type: MessageType.photo, localPath: x.path, text: caption, replyTo: _replyTo));
    } else {
      await _send(ChatDraft(type: MessageType.snap, localPath: x.path, viewLimit: views, replyTo: _replyTo));
    }
  }

  static final _rand = math.Random();

  /// A short random id for photos sent together (see [ChatMessage.album]).
  static String _albumId() {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    return String.fromCharCodes(List.generate(10, (_) => chars.codeUnitAt(_rand.nextInt(chars.length))));
  }

  /// Several photos from the gallery: plain photos (no view limit), in the
  /// order picked; the typed caption and the reply go with the first.
  void _sendPhotos(List<XFile> photos) {
    final caption = _text.text.trim();
    _text.clear();
    final reply = _replyTo;
    final outbox = ref.read(chatOutboxProvider.notifier);
    // One album: the chat shows them as a single grid, in the order picked.
    final album = _albumId();
    outbox.sendAll([
      for (var i = 0; i < photos.length; i++)
        ChatDraft(
          type: MessageType.photo,
          localPath: photos[i].path,
          text: i == 0 ? caption : '',
          replyTo: i == 0 ? reply : null,
          album: '$album.$i',
        ).withTtl(_ttl),
    ]);
    // One buzz for the lot.
    setState(() => _replyTo = null);
    hapticSoft();
    _toNewest();
    _typingIdle?.cancel();
    _lastTypingSent = DateTime(0);
  }

  /// Snaps are camera videos only, like Snapchat, filmed in the app's own
  /// camera so every phone gets the same 15-second countdown.
  Future<void> _pickSnap() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final path = await _picking(() => SnapCamera.open(context));
    if (path == null || !mounted) return;
    final choice = await showSnapSendSheet(context, path, _partnerName);
    if (choice == null || !mounted) return;
    await _send(
      ChatDraft(
        type: MessageType.snap,
        localPath: path,
        viewLimit: choice.views,
        // Clamp: the camera can run a few ms past the limit.
        durationMs: choice.durationMs.clamp(1, ChatMessage.maxVideoSeconds * 1000),
        replyTo: _replyTo,
      ),
    );
  }

  Future<void> _openSnap(ChatMessage m, String? me, String name) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (m.senderId == me) {
      showToast(
        context,
        context.l10n.chatSnapSeen(m.views, context.l10n.digits(m.viewLimit)),
        icon: AppIcons.visibilityFilled,
      );
      return;
    }
    if (m.snapUsedUp) {
      showHint(context, m.isVideoSnap ? context.l10n.chatSnapGone : context.l10n.chatPhotoLocked);
      return;
    }
    // Opens only once it's on the phone, so it plays at once (the tile
    // shows how far it is meanwhile).
    if (m.uploading || !ChatMediaCache.isReady(m.mediaPath)) {
      // A tap tries the download again at once (e.g. after no connection).
      if (!m.uploading) ChatMediaCache.ensure(_backend, m.mediaPath, photo: false, force: true);
      return;
    }
    hapticSoft();
    await SnapViewer.open(context, m, name);
  }

  /// "Saved / screenshotted your photo" lines open that photo, while it's
  /// still in the chat. Never a snap: that would get round its view limit.
  VoidCallback? _photoOpener(List<ChatMessage> messages, ChatMessage line, String? me) {
    final photo = photoBehindLine(messages, line);
    if (photo == null) return null;
    return () => openChatPhotos(context, [photo.mediaPath!], onSave: (_) => _savePhoto(photo, me));
  }

  Future<void> _savePhoto(ChatMessage m, String? me) async {
    final ok = await runAction(context, () => savePhotoToPhone(_backend, m.mediaPath));
    if (!ok || !mounted) return;
    showToast(context, context.l10n.chatSavedPhotos, icon: AppIcons.downloadDone);
    // Saving their photo tells them, like a screenshot does: once per
    // photo, so saving it again doesn't keep pinging them.
    final told = savedNoticeSent(ref.read(messagesProvider).value ?? const <ChatMessage>[], m, me);
    if (m.senderId != me && !told) {
      unawaited(
        _backend
            .sendChatEvent(
              ChatEvent.saved,
              about: ReplyRef(id: m.id, senderId: m.senderId, preview: m.preview),
              ttl: _ttl,
            )
            .catchError((Object e) => debugPrint('saved event: $e')),
      );
    }
  }

  Future<void> _startRecording() async {
    hapticMedium();
    try {
      final ok = await _recorder.start();
      if (!ok) {
        // Android stops asking after two "Don't allow": offer the settings.
        if (mounted) {
          showToastCard(
            ScaffoldMessenger.of(context),
            message: context.l10n.chatMicOff,
            icon: AppIcons.micOff,
            actionLabel: context.l10n.settingsTitle,
            onAction: () => unawaited(Geolocator.openAppSettings()),
            duration: const Duration(seconds: 5),
          );
        }
        return;
      }
      if (mounted) setState(() => _recording = true);
    } on Object catch (e) {
      debugPrint('Recording failed: $e');
      if (mounted) showToast(context, context.l10n.chatRecordFailed, icon: AppIcons.micOff);
    }
  }

  Future<void> _finishRecording() async {
    if (!_recording) return;
    setState(() => _recording = false);
    final clip = await _recorder.stop();
    if (clip == null || !mounted) return;
    if (clip.durationMs < 700) {
      showHint(context, context.l10n.chatHoldLonger);
      return;
    }
    await _send(
      ChatDraft(
        type: MessageType.voice,
        localPath: clip.path,
        // Clamp: recording stops on a 250 ms tick, a little past the limit.
        durationMs: clip.durationMs.clamp(1, ChatMessage.maxVoiceMs),
        replyTo: _replyTo,
      ),
    );
  }

  Future<void> _cancelRecording() async {
    if (mounted) setState(() => _recording = false);
    await _recorder.cancel();
  }

  void _reply(ChatMessage m) {
    if (m.isDeleted || m.isEvent) return;
    hapticSoft();
    setState(() => _replyTo = ReplyRef(id: m.id, senderId: m.senderId, preview: m.preview));
    _focus.requestFocus();
  }

  /// Swipe right (or the menu): keep a message forever, or let it go on the
  /// chat's disappearing schedule again.
  Future<void> _toggleSave(ChatMessage m) async {
    if (!m.canSave) return;
    final saving = !m.isSaved;
    hapticMedium();
    final ok = await runAction(context, () => ref.read(backendProvider).setMessageSaved(m, saved: saving));
    if (!ok || !mounted) return;
    showToast(
      context,
      saving ? context.l10n.chatSavedToast : context.l10n.chatUnsaved(_afterUnsave(m)),
      icon: saving ? AppIcons.bookmarkFilled : AppIcons.bookmark,
      tone: SoftTone.yellow,
    );
  }

  /// What happens to a saved message once it's unsaved: its old setting's
  /// time starts again from the unsave.
  String _afterUnsave(ChatMessage m) => switch (m.savedFrom) {
    final t? when t.duration != null => context.l10n.chatGoesIn(t.labelIn(context.l10n)),
    ChatTtl.viewed => context.l10n.chatGoesSeen,
    _ => context.l10n.chatStays,
  };

  Future<void> _actions(ChatMessage m, String? me, RenderBox at) async {
    if (m.isEvent) return;
    hapticMedium();
    // Close the keyboard before anything opens over the chat: otherwise
    // closing it hands focus back to the composer and the keyboard pops up
    // again on its own.
    FocusManager.instance.primaryFocus?.unfocus();
    // Nothing left to do with it but take the line away.
    if (m.isDeleted) return unawaited(_deleteSelected([m], me));
    final current = me == null ? null : m.reactions[me];
    final canDownload = m.type == MessageType.photo && m.mediaPath != null;
    final pairId = ref.read(pairIdProvider);
    final stars = pairId == null
        ? const <String>{}
        : ref.read(starredMessageIdsProvider(pairId)).value ?? const <String>{};
    final action = await showChatMessageMenu(
      context,
      message: at,
      mine: m.senderId == me,
      reaction: current,
      note: canDownload && m.senderId != me ? context.l10n.chatDownloadNote(_partnerName) : null,
      actions: [
        if (me != null &&
            pairId != null &&
            libraryMessageVisible(
              m,
              viewer: me,
              hidden: ref.read(chatStateProvider).value?[me]?.hidden ?? const {},
              now: DateTime.now(),
            ))
          ChatMenuAction(
            id: 'star',
            icon: stars.contains(m.id) ? AppIcons.starFilled : AppIcons.star,
            label: stars.contains(m.id) ? context.l10n.libraryUnstar : context.l10n.libraryStar,
            tone: SoftTone.yellow,
          ),
        ChatMenuAction(id: 'reply', icon: AppIcons.reply, label: context.l10n.chatReply, tone: SoftTone.violet),
        if (m.type == MessageType.text)
          ChatMenuAction(id: 'copy', icon: AppIcons.copy, label: context.l10n.chatCopy, tone: SoftTone.blue),
        if (canDownload)
          ChatMenuAction(id: 'save', icon: AppIcons.download, label: context.l10n.chatDownload, tone: SoftTone.mint),
        if (m.canSave)
          ChatMenuAction(
            id: 'keep',
            icon: m.isSaved ? AppIcons.bookmarkRemove : AppIcons.bookmarkAdd,
            label: m.isSaved ? context.l10n.chatUnsave : context.l10n.chatSave,
            tone: SoftTone.yellow,
          ),
        ChatMenuAction(id: 'delete', icon: AppIcons.delete, label: context.l10n.chatDelete, tone: SoftTone.red),
      ],
    );
    if (action == null || !mounted) return;
    final backend = ref.read(backendProvider);
    if (action.startsWith('react:')) {
      final e = action.substring(6);
      await runAction(context, () => backend.reactToMessage(m.id, current == e ? null : e));
    } else if (action == 'star' && pairId != null) {
      await changeChatStar(context, ref, pairId, m.id, !stars.contains(m.id));
    } else if (action == 'reply') {
      _reply(m);
    } else if (action == 'copy') {
      await Clipboard.setData(ClipboardData(text: m.text));
      if (mounted) showToast(context, context.l10n.chatCopied);
    } else if (action == 'save') {
      await _savePhoto(m, me);
    } else if (action == 'keep') {
      await _toggleSave(m);
    } else if (action == 'delete') {
      _startSelecting(m);
    }
  }

  void _startSelecting(ChatMessage m) => setState(() => _selected = {m.id});

  void _stopSelecting() => setState(() => _selected = null);

  void _toggleSelected(ChatMessage m) {
    final ids = _selected;
    if (ids == null) return;
    hapticSoft();
    setState(() => ids.contains(m.id) ? ids.remove(m.id) : ids.add(m.id));
  }

  /// Asks whose chat [chosen] go from, then deletes them.
  Future<void> _deleteSelected(List<ChatMessage> chosen, String? me) async {
    if (chosen.isEmpty) return;
    final many = chosen.length > 1;
    // Only its "Message deleted" line is left.
    final gone = chosen.every((m) => m.isDeleted);
    final forBoth = !gone && chosen.every((m) => m.senderId == me);
    final who = await showAppSheet<String>(
      context,
      builder: (ctx) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              many
                  ? context.l10n.chatDeleteMany(chosen.length)
                  : gone
                  ? context.l10n.chatRemoveLine
                  : context.l10n.chatDeleteOne,
              textAlign: TextAlign.center,
              style: ctx.tt.titleMedium,
            ),
            const SizedBox(height: 12),
            Material(
              color: choiceGround(ctx),
              borderRadius: BorderRadius.circular(20),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  _SheetRow(
                    icon: AppIcons.delete,
                    tone: SoftTone.red,
                    title: gone ? context.l10n.chatRemoveForMe : context.l10n.chatDeleteForMe,
                    subtitle: gone
                        ? null
                        : (many
                              ? context.l10n.chatStillHasMany(_partnerName)
                              : context.l10n.chatStillHasOne(_partnerName)),
                    destructive: true,
                    onTap: () => Navigator.pop(ctx, 'me'),
                  ),
                  if (forBoth)
                    _SheetRow(
                      icon: AppIcons.delete,
                      tone: SoftTone.red,
                      title: context.l10n.chatDeleteBoth,
                      destructive: true,
                      onTap: () => Navigator.pop(ctx, 'both'),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    if (who == null || !mounted) return;
    _stopSelecting();
    final backend = ref.read(backendProvider);
    final messenger = ScaffoldMessenger.of(context);
    if (who == 'both') {
      await runAction(context, () => Future.wait([for (final m in chosen) backend.deleteMessage(m)]));
      return;
    }
    Future<void> hide({required bool hidden}) =>
        Future.wait([for (final m in chosen) backend.hideMessage(m.id, hidden: hidden)]);
    if (!await runAction(context, () => hide(hidden: true)) || !mounted) return;
    showToastCard(
      messenger,
      message: many ? context.l10n.chatDeletedMany(chosen.length) : context.l10n.chatDeletedOne,
      icon: AppIcons.delete,
      actionLabel: context.l10n.chatUndo,
      onAction: () => unawaited(hide(hidden: false).catchError((Object e) => debugPrint('undo delete: $e'))),
      duration: const Duration(seconds: 5),
    );
  }

  String get _partnerName => context.l10n.partnerName(ref.read(partnerNameProvider));

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(authUidProvider).value;
    final partnerUid = ref.watch(partnerUidProvider);
    final partner = ref.watch(partnerProvider).value;
    final name = context.l10n.partnerName(ref.watch(partnerNameProvider));
    final states = ref.watch(chatStateProvider).value ?? const <String, ChatState>{};
    final now = ref.watch(clockProvider).value ?? DateTime.now();
    final partnerMood = Mood.current(partner?.mood, now);
    final pair = ref.watch(pairProvider).value;
    if (pair != null) ref.watch(starredMessageIdsProvider(pair.id));
    final ttl = _ttl = pair?.chatTtl ?? ChatTtl.fallback;
    // Timed messages vanish on time, before the hourly cleanup deletes them.
    final loaded = ref.watch(messagesProvider);
    final settling =
        _settling && ttl == ChatTtl.viewed && (partnerUid != null && (states[partnerUid]?.isInChat(now) ?? false));
    final loading = (!loaded.hasValue && !loaded.hasError) || settling;
    // A full window: older messages may remain (loaded on scrolling up).
    final window = ref.watch(messagesWindowProvider);
    final moreOlder = (loaded.value?.length ?? 0) >= window;
    // "After viewing" ones you saw, then left while they stayed in the chat.
    final hidden = states[ref.watch(authUidProvider).value]?.hidden ?? const <String>{};
    final messages = [
      for (final m in loaded.value ?? const <ChatMessage>[])
        // Stopped with ✕ while uploading: it's being taken back.
        if (!m.isExpired(DateTime.now()) &&
            !m.hiddenFor.contains(me) &&
            !(m.uploading && ChatOutbox.cancelledIds.contains(m.id)) &&
            !(hidden.contains(m.id) && m.ttl == ChatTtl.viewed && !m.isSaved))
          m,
    ];
    // Sends on their way: waiting for internet (saved on the phone), then
    // uploading now. Newest last, like messages.
    final outbox = ref.watch(chatOutboxProvider);
    final outboxIds = {for (final e in outbox) ?e.control.messageId};
    final pending = [
      // A send uploading now is in the queue too (so it survives the app
      // dying): show it once, with its progress.
      for (final q in ref.watch(queuedChatProvider).value ?? const <QueuedChat>[])
        if (!outboxIds.contains(q.id) && !ChatOutbox.cancelledIds.contains(q.id))
          _Pending(key: 'q${q.id}', draft: q.draft, queuedId: q.id, queuedError: q.error),
      for (final e in outbox)
        if (e.pairId == pair?.id) _Pending(key: e.key, draft: e.draft, entry: e),
    ];
    // In the chat already (announced, uploading): shown in its place, with
    // its progress, so an album is one grid all along, as your partner sees.
    final uploadingIds = {
      for (final m in messages)
        if (m.uploading) m.id,
    };
    final sentIds = {
      for (final m in messages)
        if (!m.uploading) m.id,
    };
    final inPlace = {
      for (final p in pending)
        if (p.messageId case final id? when uploadingIds.contains(id)) id: p,
    };
    // Not in the chat yet: at the bottom (photos sent together as one grid,
    // newest row first).
    final outgoing = _groupPending([
      for (final p in pending)
        if (!sentIds.contains(p.messageId) && !inPlace.containsKey(p.messageId)) p,
    ]).reversed.toList();
    final selected = _selected;
    // A run of photos sent together is one row (one Messenger-style grid);
    // apart while choosing, so each can be ticked.
    final rows = selected == null
        ? groupChatAlbums(messages)
        : [
            for (final m in messages) [m],
          ];
    final chosen = [
      if (selected != null)
        for (final m in messages)
          if (selected.contains(m.id) && !m.isDeleted) m,
    ];
    final partnerState = partnerUid == null ? null : states[partnerUid];
    final typing = partnerState?.isTyping(DateTime.now()) ?? false;
    final partnerRead = partnerState?.readAt;
    final partnerDelivered = partnerState?.deliveredAt;
    final lastMine = messages.lastWhere(
      (m) => m.senderId == me && !m.isEvent,
      orElse: () => ChatMessage(id: '', senderId: '', createdAt: DateTime(0)),
    );
    ref.listen(messagesProvider, (_, _) => _markRead());

    final empty = messages.isEmpty && outgoing.isEmpty;

    final page = Scaffold(
      // Messages run the full height of the screen, under the frosted bars.
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        // The most it may take; it's as tall as what's in it.
        preferredSize: const Size.fromHeight(200),
        child: selected != null
            ? _selectHeader()
            : _header(name: name, partner: partner, mood: partnerMood, typing: typing, ttl: ttl),
      ),
      bottomNavigationBar: selected != null ? _deleteBar(chosen, me) : _composer(name: name, me: me),
      body: Builder(
        builder: (context) {
          // What the header and the composer cover (they grow with the text
          // size, a reply, a long message, the keyboard).
          final bars = MediaQuery.paddingOf(context);
          return Stack(
            children: [
              const Positioned.fill(child: ChatBackdrop()),
              Positioned.fill(
                child: loading
                    ? Padding(
                        padding: EdgeInsets.only(top: bars.top, bottom: bars.bottom),
                        child: const ChatSkeleton(),
                      )
                    : empty
                    ? ChatHello(
                        name: name,
                        friends: ref.watch(pairModeProvider) == PairMode.friends,
                        ttl: ttl,
                        onTtl: _pickTtl,
                        onStarter: _useStarter,
                      )
                    : ListView.builder(
                        controller: _scroll,
                        reverse: true,
                        padding: EdgeInsets.fromLTRB(12, bars.top + 8, 12, bars.bottom + 10),
                        itemCount: rows.length + outgoing.length + (typing ? 1 : 0) + 1 + (moreOlder ? 1 : 0),
                        itemBuilder: (context, i) {
                          final outbox = ref.read(chatOutboxProvider.notifier);
                          void retry(_Pending o) {
                            final q = o.queuedId;
                            if (q != null) {
                              unawaited(_backend.retryQueuedChat(q));
                            } else {
                              outbox.retry(o.key);
                            }
                          }

                          void cancel(_Pending o) {
                            final q = o.queuedId;
                            if (q != null) {
                              ChatOutbox.cancelledIds.add(q);
                              unawaited(_backend.discardQueuedChat(q));
                            } else {
                              outbox.cancel(o.key);
                            }
                          }

                          // Newest end: uploads in progress, then "typing…".
                          if (i < outgoing.length) {
                            final group = outgoing[i];
                            if (group.length > 1) {
                              return _OutgoingAlbum(
                                key: ValueKey(group.first.key),
                                items: group,
                                onRetry: retry,
                                onCancel: cancel,
                              );
                            }
                            final o = group.single;
                            return _OutgoingBubble(
                              key: ValueKey(o.key),
                              item: o,
                              onRetry: () => retry(o),
                              onCancel: () => cancel(o),
                            );
                          }
                          final extra = outgoing.length + (typing ? 1 : 0);
                          if (typing && i == outgoing.length) {
                            return _TypingBubble(name: name, photo: partner?.photoUrl);
                          }
                          // Oldest end of the list: what the disappearing setting is,
                          // above it the next page of older messages, if any.
                          if (i == rows.length + extra) {
                            return ChatStart(
                              name: name,
                              partner: partner,
                              me: ref.read(meProvider).value,
                              ttl: ttl,
                              onTtl: _pickTtl,
                              older: moreOlder,
                            );
                          }
                          if (i > rows.length + extra) return _LoadOlderMessages(key: ValueKey(window));
                          final idx = rows.length - 1 - (i - extra);
                          final row = rows[idx];
                          final m = row.first;
                          final last = row.last;
                          final prev = idx > 0 ? rows[idx - 1].last : null;
                          final next = idx < rows.length - 1 ? rows[idx + 1].first : null;
                          final newDay = prev == null || !_sameDay(prev.createdAt, m.createdAt);
                          final groupedWithNext =
                              next != null &&
                              !next.isEvent &&
                              next.senderId == last.senderId &&
                              next.createdAt.difference(last.createdAt).inMinutes < 3;
                          final groupedWithPrev =
                              !newDay &&
                              !prev.isEvent &&
                              prev.senderId == m.senderId &&
                              m.createdAt.difference(prev.createdAt).inMinutes < 3;
                          // An album's "Seen" goes by its last photo.
                          final lastIsMine = row.any((p) => p.id == lastMine.id);
                          final seen = lastIsMine && partnerRead != null && !partnerRead.isBefore(last.createdAt);
                          final delivered =
                              lastIsMine &&
                              !seen &&
                              partnerDelivered != null &&
                              !partnerDelivered.isBefore(last.createdAt);
                          // Yours, uploading from here now: in its place, with
                          // its progress (✕ to stop, tap to retry).
                          final uploading = [for (final p in row) ?inPlace[p.id]];
                          if (uploading.isNotEmpty) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (newDay) _DaySeparator(day: m.createdAt, now: now),
                                if (row.length > 1)
                                  _OutgoingAlbum(
                                    key: ValueKey('up${m.id}'),
                                    items: [for (final p in row) inPlace[p.id] ?? _Pending.sent(p)],
                                    onRetry: retry,
                                    onCancel: cancel,
                                  )
                                else
                                  _OutgoingBubble(
                                    key: ValueKey('up${m.id}'),
                                    item: uploading.single,
                                    onRetry: () => retry(uploading.single),
                                    onCancel: () => cancel(uploading.single),
                                  ),
                              ],
                            );
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              if (newDay) _DaySeparator(day: m.createdAt, now: now),
                              if (m.isEvent && m.event == ChatEvent.ttlRequest)
                                _TtlRequestCard(
                                  message: m,
                                  mine: m.senderId == me,
                                  name: name,
                                  current: ttl,
                                  // Events are never in an album: their row is one message.
                                  outcome: _outcomeOf(messages, messages.indexOf(m)),
                                  canAccept: pair?.canChangeChatTtl(me) ?? false,
                                  onAccept: () => _acceptTtl(ChatTtl.parse(m.text)),
                                  onDecline: () => _declineTtl(m),
                                )
                              // The "no" shows on the request card itself.
                              else if (m.isEvent && m.event == ChatEvent.ttlDecline)
                                const SizedBox.shrink()
                              // Changed again right after: only the last change
                              // of a back-to-back run is worth a line.
                              else if (m.isEvent &&
                                  m.event == ChatEvent.ttl &&
                                  next != null &&
                                  next.event == ChatEvent.ttl)
                                const SizedBox.shrink()
                              else if (m.isEvent)
                                _EventLine(
                                  message: m,
                                  mine: m.senderId == me,
                                  name: name,
                                  onCallBack: widget.inBubble || _backend.isSimulated ? null : _call,
                                  onOpenPhoto: _photoOpener(messages, m, me),
                                )
                              else
                                _selectable(
                                  m,
                                  _Bubble(
                                    message: m,
                                    mine: m.senderId == me,
                                    me: me,
                                    name: name,
                                    photo: partner?.photoUrl,
                                    first: !groupedWithPrev,
                                    tail: !groupedWithNext,
                                    seen: seen,
                                    delivered: delivered,
                                    onLongPress: (at) => _actions(m, me, at),
                                    onSwipeReply: () => _reply(m),
                                    // An album saves photo by photo (long-press one).
                                    onSwipeSave: row.length == 1 && m.canSave ? () => _toggleSave(m) : null,
                                    onOpenSnap: () => _openSnap(m, me, name),
                                    album: row.length > 1 ? row : null,
                                    onLongPressPhoto: (p, at) => _actions(p, me, at),
                                    onSavePhoto: (p) => _savePhoto(p, me),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
              ),
              Positioned(left: 0, right: 0, top: 0, child: ChatEdgeFade.top(height: bars.top + 10)),
              Positioned(left: 0, right: 0, bottom: 0, child: ChatEdgeFade.bottom(height: bars.bottom + 6)),
              if (!loading && !empty)
                PositionedDirectional(
                  end: 14,
                  bottom: bars.bottom + 12,
                  child: ValueListenableBuilder<bool>(
                    valueListenable: _farUp,
                    builder: (context, far, _) => ChatDownButton(shown: far, onTap: _toNewest),
                  ),
                ),
            ],
          );
        },
      ),
    );
    return PopScope(
      canPop: selected == null,
      onPopInvokedWithResult: (popped, _) {
        if (!popped) _stopSelecting();
      },
      child: page,
    );
  }

  /// [bubble], with a circle to tick while choosing messages to delete.
  Widget _selectable(ChatMessage m, Widget bubble) {
    final selected = _selected;
    if (selected == null) return bubble;
    // Deleted already: nothing to tick, but in line with the rest.
    if (m.isDeleted) {
      return Padding(
        padding: const EdgeInsetsDirectional.only(start: ChatSelectRow.inset),
        child: IgnorePointer(child: bubble),
      );
    }
    return ChatSelectRow(selected: selected.contains(m.id), onTap: () => _toggleSelected(m), child: bubble);
  }

  /// The bar at the top while choosing messages to delete.
  Widget _selectHeader() => Builder(
    builder: (context) => Padding(
      padding: EdgeInsets.fromLTRB(12, MediaQuery.paddingOf(context).top + 8, 12, 0),
      child: ChatGlass(
        padding: const EdgeInsetsDirectional.fromSTEB(7, 7, 16, 7),
        child: Row(
          children: [
            _RoundIconButton(icon: AppIcons.arrowBack, tooltip: context.l10n.chatStopChoosing, onTap: _stopSelecting),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                context.l10n.chatDeleteMessages,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.tt.titleLarge?.copyWith(fontSize: 18, height: 1.15),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _deleteBar(List<ChatMessage> chosen, String? me) => Builder(
    builder: (context) => Padding(
      padding: EdgeInsets.fromLTRB(12, 0, 12, MediaQuery.paddingOf(context).bottom + 10),
      child: ChatGlass(
        padding: const EdgeInsets.all(6),
        child: PillButton(
          label: context.l10n.chatDeleteCount(chosen.length),
          icon: AppIcons.delete,
          height: 50,
          glow: false,
          color: const Color(0xFFE11D48),
          onPressed: chosen.isEmpty ? null : () => _deleteSelected(chosen, me),
        ),
      ),
    ),
  );

  /// The frosted bar at the top: back, your partner (their photo and name
  /// open their profile), a call, and how long messages stay.
  Widget _header({
    required String name,
    required AppUser? partner,
    required Mood? mood,
    required bool typing,
    required ChatTtl ttl,
  }) {
    final calls = AppConfig.callsEnabled && !widget.inBubble && !_backend.isSimulated;
    return Builder(
      builder: (context) {
        // A narrow phone or big text: the name needs the room more than "24h".
        final room = MediaQuery.sizeOf(context).width / MediaQuery.textScalerOf(context).scale(1);
        final tight = room < (calls || widget.inBubble ? 380 : 340);
        final small = context.tt.bodySmall?.copyWith(fontSize: 12.5, height: 1.25, fontWeight: FontWeight.w700);
        return Padding(
          padding: EdgeInsets.fromLTRB(12, MediaQuery.paddingOf(context).top + 8, 12, 0),
          child: ChatGlass(
            padding: EdgeInsetsDirectional.fromSTEB(widget.inBubble ? 10 : 7, 7, 8, 7),
            child: Row(
              children: [
                if (!widget.inBubble) ...[
                  _RoundIconButton(
                    icon: AppIcons.arrowBack,
                    tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                    onTap: () => Navigator.of(context).maybePop(),
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  // Their photo and name open their profile.
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: widget.inBubble ? null : () => openPartnerProfile(context),
                    child: Row(
                      children: [
                        ChatAvatar(name: partner?.displayName ?? name, photo: partner?.photoUrl),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.tt.titleLarge?.copyWith(fontSize: 18, height: 1.15),
                              ),
                              const SizedBox(height: 1),
                              AnimatedSwitcher(
                                duration: 200.ms,
                                layoutBuilder: (now, before) =>
                                    Stack(alignment: AlignmentDirectional.centerStart, children: [...before, ?now]),
                                child: typing
                                    ? Text(
                                        context.l10n.chatTyping,
                                        key: const ValueKey('t'),
                                        style: small?.copyWith(color: context.cs.primary),
                                      )
                                    : mood != null
                                    ? Text(
                                        '${mood.emoji} ${context.l10n.mood(mood.label)}',
                                        key: const ValueKey('m'),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: small?.copyWith(color: context.cc.muted),
                                      )
                                    : Row(
                                        key: const ValueKey('n'),
                                        children: [
                                          AppIcon(AppIcons.lockFilled, size: 12, color: context.cc.muted),
                                          const SizedBox(width: 4),
                                          Flexible(
                                            child: Text(
                                              context.l10n.chatJustTwo,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: small?.copyWith(color: context.cc.muted),
                                            ),
                                          ),
                                        ],
                                      ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                if (calls) ...[
                  _RoundIconButton(icon: AppIcons.callFilled, tooltip: context.l10n.chatAudioCall, onTap: _call),
                  const SizedBox(width: 6),
                ],
                _RoundIconButton(
                  icon: AppIcons.search,
                  tooltip: context.l10n.libraryTitle,
                  onTap: () => openChatLibrary(context),
                ),
                const SizedBox(width: 6),
                _TtlChip(ttl: ttl, onTap: _pickTtl, iconOnly: tight),
                if (widget.inBubble) ...[
                  const SizedBox(width: 6),
                  _RoundIconButton(
                    icon: AppIcons.openInFull,
                    tooltip: context.l10n.chatOpenInDuosy,
                    onTap: () => launchUrl(Uri.parse('closer://chat'), mode: LaunchMode.externalApplication),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  /// The frosted bar at the bottom, above the keyboard: a snap, the message
  /// box with the reply it answers, a photo, and record or send.
  Widget _composer({required String name, required String? me}) {
    final typed = _text.text.trim().isNotEmpty;
    final reply = _replyTo;
    const none = OutlineInputBorder(borderSide: BorderSide.none);
    return Builder(
      builder: (context) {
        final below = MediaQuery.viewInsetsOf(context).bottom + MediaQuery.paddingOf(context).bottom;
        final style = context.tt.bodyLarge?.copyWith(fontSize: 16, height: 1.35, fontWeight: FontWeight.w600);
        return Padding(
          padding: EdgeInsets.fromLTRB(12, 0, 12, below + 10),
          child: ListenableBuilder(
            listenable: _focus,
            builder: (context, child) =>
                ChatGlass(lit: _focus.hasFocus && !_recording, padding: const EdgeInsets.all(6), child: child!),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedSize(
                  duration: 180.ms,
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.bottomCenter,
                  child: reply == null
                      ? const SizedBox(width: double.infinity)
                      : _ReplyingTo(
                          title: reply.senderId == me
                              ? context.l10n.chatReplyingSelf
                              : context.l10n.chatReplyingTo(name),
                          preview: context.l10n.replyPreview(reply.preview),
                          onCancel: () => setState(() => _replyTo = null),
                        ),
                ),
                if (_recording)
                  RecordingBar(recorder: _recorder, onCancel: _cancelRecording, onDone: _finishRecording)
                else
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Gives its room to the words once you type.
                      AnimatedSize(
                        duration: 180.ms,
                        curve: Curves.easeOutCubic,
                        alignment: AlignmentDirectional.centerEnd,
                        child: typed
                            ? const SizedBox(height: 46, width: 6)
                            : _SnapButton(onTap: _sending ? null : _pickSnap),
                      ),
                      Expanded(
                        child: TextField(
                          controller: _text,
                          focusNode: _focus,
                          minLines: 1,
                          maxLines: 5,
                          maxLength: ChatMessage.maxText,
                          textCapitalization: TextCapitalization.sentences,
                          style: style,
                          decoration: InputDecoration(
                            hintText: context.l10n.chatMessageHint(name),
                            hintMaxLines: 1,
                            hintStyle: style?.copyWith(color: context.cc.muted),
                            counterText: '',
                            isDense: true,
                            filled: false,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                            border: none,
                            enabledBorder: none,
                            focusedBorder: none,
                          ),
                        ),
                      ),
                      _ComposerIcon(
                        tooltip: context.l10n.chatSendPhoto,
                        onTap: _sending ? null : _pickPhoto,
                        child: AppIcon(AppIcons.image, color: context.cs.primary, size: 23, twoTone: true),
                      ),
                      const SizedBox(width: 2),
                      _SendCircle(
                        tooltip: typed ? context.l10n.navSend : context.l10n.chatRecordVoice,
                        onTap: _sending ? null : (typed ? _sendText : _startRecording),
                        child: _sending && typed
                            ? const AppLoader.small(color: Colors.white)
                            : AnimatedSwitcher(
                                duration: 160.ms,
                                transitionBuilder: (child, a) => ScaleTransition(scale: a, child: child),
                                child: AppIcon(
                                  typed ? AppIcons.sendFilled : AppIcons.micFilled,
                                  key: ValueKey(typed),
                                  color: Colors.white,
                                  size: 22,
                                ),
                              ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

bool _sameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

class _DaySeparator extends StatelessWidget {
  const _DaySeparator({required this.day, required this.now});

  final DateTime day;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final yesterday = now.subtract(const Duration(days: 1));
    final label = _sameDay(day, now)
        ? context.l10n.homeToday
        : _sameDay(day, yesterday)
        ? context.l10n.agoYesterday
        : context.l10n.date(day.year == now.year ? 'EEEE d MMMM' : 'd MMMM yyyy').format(day);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
          decoration: BoxDecoration(
            color: ChatColors.raised(context).withValues(alpha: 0.75),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: ChatColors.line(context)),
          ),
          child: Text(
            label,
            style: context.tt.labelSmall?.copyWith(
              color: context.cs.onSurface.withValues(alpha: 0.75),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

/// "📸 Sam took a screenshot" — centred, like a day separator.
class _EventLine extends StatelessWidget {
  const _EventLine({required this.message, required this.mine, required this.name, this.onCallBack, this.onOpenPhoto});

  final ChatMessage message;
  final bool mine;
  final String name;

  /// Starts a call to the partner (a missed or unanswered call's line).
  final VoidCallback? onCallBack;

  /// Opens the photo a "saved" / "screenshotted" line is about.
  final VoidCallback? onOpenPhoto;

  bool get _callFailed => switch (CallStatus.parse(message.text)) {
    CallStatus.missed || CallStatus.declined => true,
    _ => false,
  };

  IconData get _icon => switch (message.event) {
    ChatEvent.screenshot => AppIcons.photoCamera,
    ChatEvent.recording => AppIcons.videocam,
    ChatEvent.saved => AppIcons.download,
    ChatEvent.ttl || ChatEvent.ttlRequest || ChatEvent.ttlDecline => AppIcons.timer,
    ChatEvent.call => _callFailed ? AppIcons.callEnd : AppIcons.callFilled,
    null => AppIcons.info,
  };

  SoftTone get _tone => switch (message.event) {
    ChatEvent.screenshot || ChatEvent.recording => SoftTone.yellow,
    ChatEvent.saved => SoftTone.mint,
    ChatEvent.ttl || ChatEvent.ttlRequest || ChatEvent.ttlDecline => SoftTone.pink,
    ChatEvent.call => _callFailed ? SoftTone.red : SoftTone.mint,
    null => SoftTone.violet,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final about = message.replyTo;
    // Whose photo it was, from the reader's side.
    final own = about?.senderId == message.senderId;
    final who = mine ? (own ? 'mineOwn' : 'mineTheirs') : (own ? 'theirsOwn' : 'theirsMine');
    final what = l10n.chatNounOf((about?.isSnap ?? false) ? 'snap' : 'photo');
    String plain(String event) => mine ? l10n.chatEventYou(event) : l10n.chatEventThey(event, name);
    final ttl = ChatTtl.parse(message.text);
    final choice = ttl.choiceIn(l10n);
    // Short enough to read at a glance; the line says who and what.
    final text = switch (message.event) {
      ChatEvent.screenshot when about != null => l10n.chatShotOf(who, name, what),
      ChatEvent.recording when about != null => l10n.chatRecordedOf(who, name, what),
      ChatEvent.saved when about != null => l10n.chatSavedOf(who, name),
      ChatEvent.screenshot => plain('screenshot'),
      ChatEvent.recording => plain('recording'),
      ChatEvent.saved => plain('saved'),
      ChatEvent.ttl when ttl == ChatTtl.never => plain('ttlOff'),
      ChatEvent.ttl => mine ? l10n.chatTtlYouSet(choice) : l10n.chatTtlTheySet(name, choice),
      // Shown as a card instead (_TtlRequestCard); here only as a fallback.
      ChatEvent.ttlRequest => _askedFor(l10n, ttl, mine: mine, name: name),
      ChatEvent.ttlDecline => plain('ttlKept'),
      // The sender is whoever called.
      ChatEvent.call => switch (CallStatus.parse(message.text)) {
        // Picked up, but the audio never connected: nobody missed it.
        CallStatus.missed when message.callAnswered => l10n.chatCallNotConnected,
        // The caller may have hung up before it was answered, so not "missed".
        CallStatus.missed => mine ? l10n.chatCallNoAnswer : l10n.chatCallMissed,
        CallStatus.declined => mine ? l10n.chatCallTheyDeclined(name) : l10n.chatCallYouDeclined,
        _ =>
          mine
              ? l10n.chatCallYou(callLength(message.durationMs, l10n))
              : l10n.chatCallThey(name, callLength(message.durationMs, l10n)),
      },
      // Sent by a newer version of the app.
      null => l10n.chatUpdateApp,
    };
    // A call that didn't connect: one tap calls again.
    final status = message.event == ChatEvent.call ? CallStatus.parse(message.text) : null;
    final callBack = onCallBack != null && (status == CallStatus.missed || status == CallStatus.declined);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Center(
        child: _EventPill(
          icon: _icon,
          tone: _tone,
          text: text,
          time: message.createdAt,
          action: callBack
              ? (mine ? context.l10n.chatCallAgain : context.l10n.chatCallBack)
              : (onOpenPhoto != null ? context.l10n.chatView : null),
          onTap: callBack ? onCallBack : onOpenPhoto,
        ),
      ),
    ).animate().fadeIn(duration: 250.ms);
  }
}

/// A small centred note in the chat: what happened, then the time (lighter).
class _EventPill extends StatelessWidget {
  const _EventPill({
    required this.icon,
    required this.tone,
    required this.text,
    required this.time,
    this.action,
    this.onTap,
  });

  final IconData icon;
  final SoftTone tone;
  final String text;
  final DateTime time;

  /// A short bold action after the text ("Call back"); the pill is tappable.
  final String? action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final ink = context.cs.onSurface;
    final style = context.tt.labelSmall?.copyWith(
      color: ink.withValues(alpha: 0.78),
      fontWeight: FontWeight.w700,
      fontSize: 11.5,
    );
    final pill = Container(
      padding: EdgeInsetsDirectional.fromSTEB(5, action == null ? 4 : 5, 11, action == null ? 4 : 5),
      decoration: BoxDecoration(
        color: ChatColors.raised(context).withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ChatColors.line(context)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(color: tone.fill(context), shape: BoxShape.circle),
            child: AppIcon(icon, size: 12, color: tone.ink(context)),
          ),
          const SizedBox(width: 7),
          Flexible(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: text),
                  if (action != null) ...[
                    const TextSpan(text: ' · '),
                    TextSpan(
                      text: action,
                      style: style?.copyWith(color: context.cs.primary, fontWeight: FontWeight.w800),
                    ),
                  ],
                  TextSpan(
                    text: '  ${clockTime(time, context.l10n)}',
                    style: style?.copyWith(fontWeight: FontWeight.w600, color: ink.withValues(alpha: 0.55)),
                  ),
                ],
              ),
              style: style,
            ),
          ),
        ],
      ),
    );
    if (onTap == null) return pill;
    return Semantics(
      button: true,
      label: '$text, $action',
      child: GestureDetector(onTap: onTap, behavior: HitTestBehavior.opaque, child: pill),
    );
  }
}

/// How a request to change the setting ended (all false/null: still open).
typedef _RequestOutcome = ({ChatTtl? changedTo, bool declined, bool replaced});

/// The partner asked the owner to change the disappearing setting. The
/// owner gets Accept / Decline on the latest open request; once it's settled
/// both see how it ended.
class _TtlRequestCard extends StatelessWidget {
  const _TtlRequestCard({
    required this.message,
    required this.mine,
    required this.name,
    required this.current,
    required this.outcome,
    required this.canAccept,
    required this.onAccept,
    required this.onDecline,
  });

  final ChatMessage message;
  final bool mine;
  final String name;
  final ChatTtl current;
  final _RequestOutcome outcome;
  final bool canAccept;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  @override
  Widget build(BuildContext context) {
    final wanted = ChatTtl.parse(message.text);
    final changedTo = outcome.changedTo;
    // Open until something after it settles it; an open one whose setting
    // already matches (the change line may have disappeared) counts as done.
    final open = changedTo == null && !outcome.declined && !outcome.replaced;
    final done = changedTo == wanted || (open && current == wanted);
    final text = _askedFor(context.l10n, wanted, mine: mine, name: name);
    final muted = context.tt.labelMedium?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w700);
    final Widget status;
    if (done) {
      status = Text(
        context.l10n.chatTtlChanged,
        style: context.tt.labelMedium?.copyWith(color: context.cc.accent, fontWeight: FontWeight.w700),
      );
    } else if (outcome.declined) {
      status = Text(mine ? context.l10n.chatTtlTheyKept(name) : context.l10n.chatTtlYouKept, style: muted);
    } else if (changedTo != null) {
      status = Text(
        changedTo == ChatTtl.never
            ? (mine ? context.l10n.chatTtlTheyOff(name) : context.l10n.chatTtlYouOff)
            : (mine
                  ? context.l10n.chatTtlTheyPicked(name, changedTo.choiceIn(context.l10n))
                  : context.l10n.chatTtlYouPicked(changedTo.choiceIn(context.l10n))),
        style: muted,
      );
    } else if (outcome.replaced) {
      status = Text(context.l10n.chatTtlReplaced, style: muted);
    } else if (!mine && canAccept) {
      status = Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: onDecline,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 42),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  shape: const StadiumBorder(),
                ),
                child: Text(context.l10n.chatDecline),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: FilledButton(
                onPressed: onAccept,
                style: FilledButton.styleFrom(
                  backgroundColor: Brand.royal,
                  minimumSize: const Size(0, 42),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                child: Text(context.l10n.chatAccept),
              ),
            ),
          ],
        ),
      );
    } else {
      status = Text(mine ? context.l10n.chatWaitingFor(name) : context.l10n.chatNotChanged, style: muted);
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 300),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: ChatColors.raised(context),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: ChatColors.line(context)),
            boxShadow: Theme.of(context).brightness == Brightness.dark ? null : softCardShadow,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  const IconTile(icon: AppIcons.timer, tone: SoftTone.pink, filled: true),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(text, style: context.tt.labelLarge?.copyWith(fontWeight: FontWeight.w700, height: 1.25)),
                        const SizedBox(height: 2),
                        Text(
                          clockTime(message.createdAt, context.l10n),
                          style: context.tt.labelSmall?.copyWith(color: context.cc.muted, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              status,
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 250.ms);
  }
}

/// A snap in the chat: "Tap to view" for the partner, its status for you.
class _SnapTile extends StatelessWidget {
  const _SnapTile({required this.message, required this.mine, required this.fg, required this.onTap});

  final ChatMessage message;
  final bool mine;
  final Color fg;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final m = message;
    // Theirs: opens once it's on the phone (it downloads as it comes), so
    // it plays at once; meanwhile a ring shows how far it is. With no
    // connection: a download button (it downloads by itself once online).
    if (!mine && !m.snapUsedUp) {
      return ValueListenableBuilder<int>(
        valueListenable: ChatMediaCache.changes,
        builder: (context, _, _) {
          if (m.uploading) return _tile(context, sending: true);
          if (ChatMediaCache.isReady(m.mediaPath)) return _tile(context);
          if (ChatMediaCache.waiting(m.mediaPath)) return _tile(context, download: true);
          return _tile(context, loading: ChatMediaCache.progressOf(m.mediaPath) ?? 0);
        },
      );
    }
    return _tile(context, sending: m.uploading);
  }

  Widget _tile(BuildContext context, {bool sending = false, double? loading, bool download = false}) {
    final m = message;
    final gone = m.snapUsedUp;
    final video = m.isVideoSnap;
    final kind = video ? context.l10n.chatSnap : context.l10n.chatPhoto;
    final left = m.snapViewsLeft;
    final leftText = context.l10n.chatViewsLeft(left);
    final String title;
    final String sub;
    if (mine) {
      title = kind;
      sub = switch (m.views) {
        _ when sending => context.l10n.chatSending,
        0 when m.pending => context.l10n.chatSending,
        0 => context.l10n.chatDeliveredOpens(context.l10n.chatTimes(m.viewLimit)),
        _ when gone =>
          video
              ? context.l10n.chatOpened
              : context.l10n.chatSeenAllLocked(context.l10n.digits(m.viewLimit), context.l10n.digits(m.viewLimit)),
        _ => context.l10n.chatSeenLeft(context.l10n.digits(m.views), context.l10n.digits(m.viewLimit), leftText),
      };
    } else if (gone) {
      title = kind;
      sub = video ? context.l10n.chatOpened : context.l10n.chatSeenLocked;
    } else if (sending) {
      title = kind;
      sub = context.l10n.chatSending;
    } else if (download) {
      title = kind;
      sub = ChatMediaCache.online.value ? context.l10n.chatTapDownload : context.l10n.chatDownloadsOnline;
    } else if (loading != null) {
      title = kind;
      sub = loading > 0
          ? context.l10n.chatLoadingPct(context.l10n.digits((loading * 100).round()))
          : context.l10n.chatLoading;
    } else {
      title = video ? context.l10n.chatTapView : context.l10n.chatTapViewPhoto;
      sub = context.l10n.chatSeenByMe(context.l10n.digits(m.views), context.l10n.digits(m.viewLimit), leftText);
    }
    final waiting = sending || loading != null;
    final active = !mine && !gone && !waiting;
    final ink = active ? Colors.white : fg;
    final icon = gone
        ? AppIcon(video ? AppIcons.check : AppIcons.lockFilled, size: 18, color: ink)
        : video
        ? SnapIcon(size: 21, color: ink)
        : AppIcon(AppIcons.photoCamera, size: 20, color: ink);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: active ? null : fg.withValues(alpha: 0.12),
              gradient: active
                  ? const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFE0407F), Color(0xFF8A4DFF)],
                    )
                  : null,
            ),
            child: download
                ? AppIcon(AppIcons.download, size: 20, color: fg, twoTone: true)
                : waiting
                ? Padding(
                    padding: const EdgeInsets.all(6),
                    child: _MediaRing(progress: loading, size: 22, color: fg),
                  )
                : icon,
          ),
          const SizedBox(width: 10),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: context.tt.titleSmall?.copyWith(color: fg, fontWeight: FontWeight.w700),
                ),
                Text(sub, style: context.tt.bodySmall?.copyWith(color: fg.withValues(alpha: 0.8))),
              ],
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}

/// A photo, snap or voice message on its way up.
/// A send not in the chat yet: uploading ([entry]) or saved on the phone
/// until there's internet ([queuedId]).
class _Pending {
  const _Pending({required this.key, required this.draft, this.entry, this.queuedId, this.queuedError}) : sent = null;

  /// Already up (an album photo whose siblings still upload).
  const _Pending.sent(ChatMessage this.sent)
    : key = 'sent',
      draft = const ChatDraft(type: MessageType.photo),
      entry = null,
      queuedId = null,
      queuedError = null;

  final String key;
  final ChatDraft draft;
  final OutboxEntry? entry;
  final String? queuedId;

  /// Kept on the phone after it failed: "Tap to retry".
  final String? queuedError;

  final ChatMessage? sent;

  /// The chat message it becomes (known once the send picked it).
  String? get messageId => queuedId ?? entry?.control.messageId;

  bool get failed => (entry?.failed ?? false) || queuedError != null;
  bool get queued => queuedId != null && !failed;
}

/// Sends on their way (oldest first) in rows: photos of one album, picked
/// together, share a row (one grid); everything else is a row of its own.
List<List<_Pending>> _groupPending(List<_Pending> items) {
  final rows = <List<_Pending>>[];
  for (final p in items) {
    final id = p.draft.type == MessageType.photo ? albumIdOf(p.draft.album) : null;
    if (id != null && rows.isNotEmpty && albumIdOf(rows.last.first.draft.album) == id) {
      rows.last.add(p);
    } else {
      rows.add([p]);
    }
  }
  return rows;
}

/// Photos picked together, uploading: one grid like the sent album, each
/// photo with its own progress ring (✕ to stop it, tap to retry if it failed).
class _OutgoingAlbum extends StatelessWidget {
  const _OutgoingAlbum({required this.items, required this.onRetry, required this.onCancel, super.key});

  final List<_Pending> items;
  final void Function(_Pending item) onRetry;
  final void Function(_Pending item) onCancel;

  @override
  Widget build(BuildContext context) {
    final width = chatPhotoMaxWidth(MediaQuery.sizeOf(context).width);
    final failed = items.where((p) => p.failed).length;
    final going = items.where((p) => p.sent == null).toList();
    final waiting = going.every((p) => p.queued);
    final status = failed > 0
        ? context.l10n.chatPhotosFailed(failed)
        : waiting
        ? context.l10n.chatWaitingInternet
        : going.length == items.length
        ? context.l10n.chatSendingPhotos(items.length)
        : context.l10n.chatSendingOf(
            context.l10n.digits(items.length - going.length + 1),
            context.l10n.digits(items.length),
          );
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: Padding(
        padding: const EdgeInsets.only(top: 2, bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            ChatPhotoGrid(
              count: items.length,
              width: width,
              shape: chatBubbleRadius(context, mine: true, first: true, last: true),
              tile: (context, i) {
                final p = items[i];
                // Up already: just the photo.
                if (p.sent case final m?) return _ChatPhoto(message: m);
                final progress = p.entry?.progress ?? 0;
                return GestureDetector(
                  onTap: p.failed ? () => onRetry(p) : null,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (p.draft.localPath != null)
                        Image.file(File(p.draft.localPath!), fit: BoxFit.cover, gaplessPlayback: true),
                      ColoredBox(color: p.failed ? const Color(0xB3D64560) : const Color(0x55000000)),
                      Center(
                        child: SizedBox(
                          width: 26,
                          height: 26,
                          child: p.queued
                              ? const AppIcon(AppIcons.schedule, color: Colors.white, size: 24)
                              : p.failed
                              ? const AppIcon(AppIcons.refresh, color: Colors.white, size: 24)
                              : CircularProgressIndicator(
                                  value: progress == 0 ? null : progress,
                                  strokeWidth: 2.6,
                                  color: Colors.white,
                                  backgroundColor: Colors.white24,
                                ),
                        ),
                      ),
                      PositionedDirectional(
                        top: 4,
                        end: 4,
                        child: Semantics(
                          button: true,
                          label: p.failed || p.entry == null ? context.l10n.chatRemove : context.l10n.chatStopSending,
                          child: GestureDetector(
                            onTap: () => onCancel(p),
                            behavior: HitTestBehavior.opaque,
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: const BoxDecoration(color: Colors.black45, shape: BoxShape.circle),
                              child: const AppIcon(AppIcons.close, color: Colors.white, size: 16),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 4, end: 4),
              child: Text(
                status,
                style: context.tt.labelSmall?.copyWith(
                  color: failed > 0 ? ChatColors.failed : context.cc.muted,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 180.ms);
  }
}

/// Your photo, snap or voice message on its way: how far the upload is
/// (with ✕ to stop it), "Tap to retry" if it failed, or a clock while it
/// waits for internet. It never just vanishes.
class _OutgoingBubble extends StatelessWidget {
  const _OutgoingBubble({required this.item, required this.onRetry, required this.onCancel, super.key});

  final _Pending item;
  final VoidCallback onRetry;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final d = item.draft;
    final e = item.entry;
    final failed = (e?.failed ?? false) || item.queuedError != null;
    final queued = item.queuedId != null && !failed;
    final progress = e?.progress ?? 0;
    final pct = (progress * 100).round();
    final status = queued
        ? context.l10n.chatWaitingInternet
        : failed
        ? context.l10n.chatTapRetry(context.l10n.content(e?.error ?? item.queuedError ?? ''))
        : (e != null && !e.started)
        ? context.l10n.chatWaiting
        : (e?.preparing ?? false)
        ? context.l10n.chatPreparing(context.l10n.digits(pct))
        : pct == 0
        ? context.l10n.chatSending
        : context.l10n.chatSendingPct(context.l10n.digits(pct));

    Widget ring(double size, {Color color = Colors.white}) => SizedBox(
      width: size,
      height: size,
      child: queued
          ? AppIcon(AppIcons.schedule, color: color, size: size)
          : failed
          ? AppIcon(AppIcons.refresh, color: color, size: size)
          : CircularProgressIndicator(
              value: pct == 0 ? null : progress,
              strokeWidth: size > 24 ? 3 : 2.2,
              color: color,
              backgroundColor: color.withValues(alpha: 0.25),
            ),
    );

    final close = Semantics(
      button: true,
      label: e == null || failed ? context.l10n.chatRemove : context.l10n.chatStopSending,
      child: GestureDetector(
        onTap: onCancel,
        behavior: HitTestBehavior.opaque,
        child: Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(color: Colors.black45, shape: BoxShape.circle),
          child: const AppIcon(AppIcons.close, color: Colors.white, size: 18),
        ),
      ),
    );

    final Widget content;
    final visual = d.isImage || d.isVideo;
    if (visual && d.localPath != null) {
      // The same box a sent photo gets, so it doesn't jump in size once sent.
      final maxW = chatPhotoMaxWidth(MediaQuery.sizeOf(context).width);
      content = ClipRRect(
        borderRadius: chatBubbleRadius(context, mine: true, first: true, last: true),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxW, maxHeight: maxW * 4 / 3),
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (d.isImage)
                Image.file(File(d.localPath!), fit: BoxFit.cover, gaplessPlayback: true)
              else
                _VideoFrame(path: d.localPath!),
              // Failed: a red tint says so (there's no coloured frame now).
              Positioned.fill(child: ColoredBox(color: failed ? const Color(0xB3D64560) : const Color(0x66000000))),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ring(32),
                    const SizedBox(height: 8),
                    Text(
                      status,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13),
                    ),
                  ],
                ),
              ),
              if (d.type == MessageType.snap)
                PositionedDirectional(
                  top: 8,
                  start: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: Colors.black54, borderRadius: BorderRadius.circular(999)),
                    child: Text(
                      '${d.isVideo ? '🎥' : '🔒'} ${d.viewLimit}×',
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
              PositionedDirectional(top: 6, end: 6, child: close),
            ],
          ),
        ),
      );
    } else {
      final secs = (d.durationMs / 1000).round();
      content = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ring(20),
          const SizedBox(width: 10),
          Flexible(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  d.type == MessageType.voice
                      ? context.l10n.chatVoiceLength(formatDuration(Duration(seconds: secs), context.l10n))
                      : context.l10n.replyPreview(ReplyRef.snap),
                  style: context.tt.bodyLarge?.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
                ),
                Text(status, style: context.tt.bodySmall?.copyWith(color: Colors.white70)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          close,
        ],
      );
    }
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: GestureDetector(
        onTap: failed ? onRetry : null,
        child: Padding(
          padding: const EdgeInsets.only(top: 2, bottom: 10),
          // Photos and videos need no frame: the picture is the bubble.
          child: visual
              ? content
              : Opacity(
                  opacity: queued ? 0.75 : 1,
                  child: failed
                      ? DecoratedBox(
                          decoration: BoxDecoration(color: ChatColors.failed, borderRadius: BorderRadius.circular(22)),
                          child: Padding(padding: const EdgeInsetsDirectional.fromSTEB(14, 11, 10, 11), child: content),
                        )
                      : ChatFlow(
                          radius: BorderRadius.circular(22),
                          child: Padding(padding: const EdgeInsetsDirectional.fromSTEB(14, 11, 10, 11), child: content),
                        ),
                ),
        ),
      ),
    ).animate().fadeIn(duration: 180.ms).slideY(begin: 0.15, end: 0, duration: 180.ms);
  }
}

/// A chat photo. Its tiny preview (if any) keeps the bubble's shape and
/// shows blurred while the real photo loads, then the photo fades in. Your
/// own just-sent photo shows from the phone, with no reload.
class _ChatPhoto extends StatelessWidget {
  const _ChatPhoto({required this.message});

  final ChatMessage message;

  static final _blurred = <String, Widget>{};

  @override
  Widget build(BuildContext context) {
    final m = message;
    final local = ChatOutbox.sentFiles[m.id];
    final thumb = m.thumb;
    final loading = thumb == null
        ? null
        : _blurred.putIfAbsent(
            m.id,
            () => ClipRect(
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 10, sigmaY: 10, tileMode: TileMode.clamp),
                child: Image.memory(thumb.jpeg, fit: BoxFit.cover, gaplessPlayback: true),
              ),
            ),
          );
    final photo = local != null && File(local).existsSync()
        ? Image.file(File(local), fit: BoxFit.cover, gaplessPlayback: true)
        : m.mediaPath == null
        // Still uploading on their phone: its blurred preview meanwhile.
        ? (loading ?? ColoredBox(color: context.cc.accent.withValues(alpha: 0.15)))
        : StoredImage(m.mediaPath, loading: loading == null ? null : SizedBox.expand(child: loading));
    // The parent sizes it (its own shape, or a square album tile): fill that.
    return SizedBox.expand(child: photo);
  }
}

/// The download button on media that isn't on the phone yet.
class _DownloadBadge extends StatelessWidget {
  const _DownloadBadge();

  @override
  Widget build(BuildContext context) => Container(
    width: 44,
    height: 44,
    decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0x66000000)),
    child: const AppIcon(AppIcons.download, color: Colors.white, size: 26),
  );
}

/// A ring showing how far a download (or the sender's upload) is.
class _MediaRing extends StatelessWidget {
  const _MediaRing({required this.progress, this.size = 30, this.color = Colors.white});

  /// 0..1, or null while it's not known yet.
  final double? progress;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: size,
    height: size,
    child: CircularProgressIndicator(
      value: progress == null || progress! <= 0 ? null : progress,
      strokeWidth: size > 24 ? 3 : 2.2,
      color: color,
      backgroundColor: color.withValues(alpha: 0.25),
    ),
  );
}

/// One of your partner's chat photos: while it's still uploading on their
/// phone or downloading here, a ring shows how far it is and it doesn't
/// open yet; once it's here, a tap opens it at once.
class _PhotoGate extends ConsumerWidget {
  const _PhotoGate({required this.message, required this.mine, required this.child, this.onOpen, this.onLongPress});

  final ChatMessage message;
  final bool mine;
  final Widget child;
  final VoidCallback? onOpen;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final m = message;
    // Yours: from this phone (or already loaded when you sent it).
    if (mine && !m.uploading) return GestureDetector(onTap: onOpen, onLongPress: onLongPress, child: child);
    return ValueListenableBuilder<int>(
      valueListenable: ChatMediaCache.changes,
      builder: (context, _, _) {
        final ready = !m.uploading && ChatMediaCache.isReady(m.mediaPath);
        final backend = ref.read(backendProvider);
        if (!ready && !m.uploading && !ChatMediaCache.isLoading(m.mediaPath)) {
          // Not on its way (a restart, older than the recent ones): now.
          // After a failed try this waits a little (no loop while offline).
          WidgetsBinding.instance.addPostFrameCallback((_) => ChatMediaCache.ensure(backend, m.mediaPath, photo: true));
        }
        final url = ref.read(imageUrlProvider(m.mediaPath));
        if (ready && !url.isLoading && url.value == null) {
          // Its address failed to load earlier (offline) and that's
          // remembered: look it up again now that the photo is here.
          WidgetsBinding.instance.addPostFrameCallback((_) => ref.invalidate(imageUrlProvider(m.mediaPath)));
        }
        // No connection, or the download failed: a download button (a tap
        // tries now; it also downloads by itself once online).
        final failed = !ready && !m.uploading && ChatMediaCache.waiting(m.mediaPath);
        return GestureDetector(
          onTap: ready
              ? onOpen
              : failed
              ? () => ChatMediaCache.ensure(backend, m.mediaPath, photo: true, force: true)
              : null,
          onLongPress: onLongPress,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Built afresh once it's here, so a photo that failed to load
              // while offline loads now (from the image cache).
              KeyedSubtree(key: ValueKey(ready), child: child),
              if (!ready) ...[
                const ColoredBox(color: Color(0x33000000)),
                Center(
                  child: failed ? const _DownloadBadge() : _MediaRing(progress: ChatMediaCache.progressOf(m.mediaPath)),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

/// A video's first frame (for a snap on its way out).
class _VideoFrame extends StatelessWidget {
  const _VideoFrame({required this.path});

  final String path;

  static final _frames = <String, Future<Uint8List?>>{};

  @override
  Widget build(BuildContext context) {
    // Full-size frames: keep only the last few.
    if (_frames.length > 8 && !_frames.containsKey(path)) _frames.clear();
    final frame = _frames.putIfAbsent(path, () async {
      try {
        return await VideoCompress.getByteThumbnail(path, quality: 60);
      } on Object catch (e) {
        debugPrint('video frame: $e');
        return null;
      }
    });
    return FutureBuilder<Uint8List?>(
      future: frame,
      builder: (context, snap) {
        final bytes = snap.data;
        return bytes == null
            ? const SizedBox(width: 200, height: 260, child: ColoredBox(color: Colors.black26))
            : Image.memory(bytes, fit: BoxFit.cover, gaplessPlayback: true);
      },
    );
  }
}

/// Room for your partner's small photo beside their messages.
const _gutter = 28.0;
const _gutterGap = 8.0;

class _TypingBubble extends StatelessWidget {
  const _TypingBubble({required this.name, required this.photo});

  final String name;
  final String? photo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Avatar(name: name, photo: photo, size: _gutter),
          const SizedBox(width: _gutterGap),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            decoration: BoxDecoration(
              color: ChatColors.raised(context),
              borderRadius: chatBubbleRadius(context, mine: false, first: true, last: true),
              border: Border.all(color: ChatColors.line(context)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < 3; i++)
                  Container(
                        width: 8,
                        height: 8,
                        margin: const EdgeInsets.symmetric(horizontal: 2.5),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: ChatColors.ring,
                          ),
                          shape: BoxShape.circle,
                        ),
                      )
                      .animate(onPlay: loopUnlessStill(context, reverse: true), delay: (i * 150).ms)
                      .moveY(begin: 0, end: -4, duration: 350.ms, curve: Curves.easeInOut),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 180.ms).slideY(begin: 0.2, end: 0, duration: 180.ms);
  }
}

class _Bubble extends StatefulWidget {
  const _Bubble({
    required this.message,
    required this.mine,
    required this.me,
    required this.name,
    required this.photo,
    required this.first,
    required this.tail,
    required this.seen,
    required this.onLongPress,
    required this.onSwipeReply,
    required this.onSwipeSave,
    required this.onOpenSnap,
    this.delivered = false,
    this.album,
    this.onLongPressPhoto,
    this.onSavePhoto,
  });

  /// Photos sent together ([message] is the first): shown as one grid.
  final List<ChatMessage>? album;

  /// Long-press on one photo of an [album]: that photo's actions.
  final void Function(ChatMessage photo, RenderBox at)? onLongPressPhoto;

  /// The download button in the full-screen photo viewer.
  final Future<void> Function(ChatMessage photo)? onSavePhoto;

  final ChatMessage message;
  final bool mine;
  final String? me;
  final String name;

  /// Your partner's photo, beside the last message of a run of theirs.
  final String? photo;

  /// First and last of a run of messages sent close together.
  final bool first;
  final bool tail;
  final bool seen;

  /// On their phone, not opened yet.
  final bool delivered;

  /// Told where the message is on the screen.
  final void Function(RenderBox at) onLongPress;

  /// Swipe left.
  final VoidCallback onSwipeReply;

  /// Swipe right: save / unsave. Null when the message can't be saved.
  final VoidCallback? onSwipeSave;
  final VoidCallback onOpenSnap;

  @override
  State<_Bubble> createState() => _BubbleState();
}

class _BubbleState extends State<_Bubble> {
  /// Saves the photo at a viewer index (same order as the paths shown).
  Future<void> Function(int i)? _saver(List<ChatMessage> photos) {
    final save = widget.onSavePhoto;
    return save == null ? null : (i) => save(photos[i]);
  }

  RenderBox get _box => context.findRenderObject()! as RenderBox;

  double _drag = 0;

  /// How far a swipe must go to count.
  static const _trigger = 50.0;
  static const _maxDrag = 70.0;

  @override
  Widget build(BuildContext context) {
    final m = widget.message;
    final album = widget.album;
    final all = album ?? [m];
    final mine = widget.mine;
    final dark = Theme.of(context).brightness == Brightness.dark;
    // Messenger-size photos: about two thirds of the screen.
    final photoWidth = chatPhotoMaxWidth(MediaQuery.sizeOf(context).width);
    // Every emoji on any photo of an album shows once, under the grid.
    final reactions = {for (final p in all) ...p.reactions.values};
    // Three emoji at most and nothing else: big, with no bubble.
    final emoji = m.type == MessageType.text && !m.isDeleted && m.replyTo == null && !m.isSaved
        ? chatEmojiCount(m.text)
        : 0;
    // Saved messages get a warm amber bubble (both sides) so they stand out.
    final saved = all.any((p) => p.isSaved) && !m.isDeleted;
    final onBrand = mine && !saved;
    final fg = onBrand ? Colors.white : context.cs.onSurface;
    final bubbleColor = saved ? (dark ? const Color(0xFF4A3712) : const Color(0xFFFFE6B3)) : ChatColors.raised(context);
    final radius = chatBubbleRadius(context, mine: mine, first: widget.first, last: widget.tail);
    // A picture on its own is its whole bubble; with words it sits inside one.
    final pictureRadius = m.text.isEmpty && m.replyTo == null && !saved
        ? radius
        : const BorderRadius.all(Radius.circular(17));
    final time = clockTime(m.createdAt, context.l10n);

    Widget content;
    if (m.isDeleted) {
      content = Text(
        context.l10n.chatDeletedMessage,
        style: TextStyle(color: fg.withValues(alpha: 0.7), fontStyle: FontStyle.italic),
      );
    } else if (album != null) {
      final paths = [for (final p in album) ?p.mediaPath];
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ChatPhotoGrid(
            count: album.length,
            width: photoWidth,
            shape: pictureRadius,
            tile: (context, i) => _PhotoGate(
              message: album[i],
              mine: mine,
              onOpen: () => openChatPhotos(
                context,
                paths,
                initial: paths.indexOf(album[i].mediaPath ?? ''),
                onSave: _saver([
                  for (final p in album)
                    if (p.mediaPath != null) p,
                ]),
              ),
              onLongPress: widget.onLongPressPhoto == null ? null : () => widget.onLongPressPhoto!(album[i], _box),
              child: _ChatPhoto(message: album[i]),
            ),
          ),
          if (m.text.isNotEmpty) ...[
            const SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 4),
              child: Text(
                m.text,
                textDirection: writtenDirection(m.text),
                style: context.tt.bodyLarge?.copyWith(color: fg),
              ),
            ),
          ],
        ],
      );
    } else {
      content = switch (m.type) {
        MessageType.text when emoji > 0 => Text(
          m.text,
          style: TextStyle(fontSize: const [0.0, 54.0, 46.0, 40.0][emoji], height: 1.2),
        ),
        MessageType.text => Text(
          m.text,
          textDirection: writtenDirection(m.text),
          style: context.tt.bodyLarge?.copyWith(color: fg, height: 1.35, fontWeight: FontWeight.w600),
        ),
        MessageType.voice => VoicePlayer(
          mediaPath: m.mediaPath,
          durationMs: m.durationMs,
          onDark: onBrand,
          color: inkOn(context, context.cc.accent),
          seed: m.id.hashCode,
          sending: m.uploading,
          // Theirs plays once it's on the phone (it downloads as it comes).
          waitForDownload: !mine,
          markPlayedId: mine || m.played ? null : m.id,
        ),
        MessageType.snap => _SnapTile(message: m, mine: mine, fg: fg, onTap: widget.onOpenSnap),
        MessageType.event => const SizedBox.shrink(),
        MessageType.photo => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: pictureRadius,
              // Its own shape (from the preview), like Messenger.
              child: SizedBox.fromSize(
                size: chatPhotoSize(m.thumb?.aspectRatio, photoWidth),
                child: _PhotoGate(
                  message: m,
                  mine: mine,
                  onOpen: m.mediaPath == null
                      ? null
                      : () => openChatPhotos(context, [m.mediaPath!], onSave: _saver([m])),
                  child: _ChatPhoto(message: m),
                ),
              ),
            ),
            if (m.text.isNotEmpty) ...[
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 0, 8, 4),
                child: Text(
                  m.text,
                  textDirection: writtenDirection(m.text),
                  style: context.tt.bodyLarge?.copyWith(color: fg),
                ),
              ),
            ],
          ],
        ),
      };
    }

    final photo = (m.type == MessageType.photo || album != null) && !m.isDeleted;
    // A photo on its own needs no frame around it: just the picture. With a
    // caption or a reply (text to sit on) or saved (the gold edge), it keeps
    // its bubble.
    final bare = emoji > 0 || (photo && m.text.isEmpty && m.replyTo == null && !saved);
    final inside = Padding(
      padding: emoji > 0
          ? const EdgeInsets.symmetric(horizontal: 4)
          : bare
          ? EdgeInsets.zero
          : photo
          ? const EdgeInsets.all(5)
          : m.type == MessageType.snap || m.type == MessageType.voice
          ? const EdgeInsetsDirectional.fromSTEB(9, 9, 14, 9)
          : const EdgeInsets.fromLTRB(15, 10, 15, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (m.replyTo case final r? when !m.isDeleted)
            Container(
              margin: const EdgeInsets.only(bottom: 7),
              decoration: BoxDecoration(
                color: (onBrand ? Colors.white : context.cc.accent).withValues(alpha: onBrand ? 0.18 : 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.fromLTRB(11, 6, 11, 7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    r.senderId == widget.me ? context.l10n.chatYou : widget.name,
                    style: context.tt.labelSmall?.copyWith(
                      color: onBrand ? Colors.white : inkOn(context, context.cc.accent),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    context.l10n.replyPreview(r.preview),
                    textDirection: writtenDirection(context.l10n.replyPreview(r.preview)),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.tt.bodySmall?.copyWith(color: fg.withValues(alpha: 0.85)),
                  ),
                ],
              ),
            ),
          content,
        ],
      ),
    );
    // Yours: the chat's sweep of colour. Theirs and saved ones: solid.
    final flow = onBrand && !bare;
    final bubble = ConstrainedBox(
      constraints: BoxConstraints(maxWidth: math.min(MediaQuery.sizeOf(context).width * 0.76, 460)),
      child: bare
          ? inside
          : DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: radius,
                color: flow ? null : bubbleColor,
                border: saved
                    ? Border.all(color: Brand.amber, width: 1.5)
                    : (flow ? null : Border.all(color: ChatColors.line(context))),
                boxShadow: dark
                    ? null
                    : [
                        BoxShadow(
                          color: mine ? const Color(0x2E6A3DF0) : const Color(0x126A3DF0),
                          blurRadius: 14,
                          offset: const Offset(0, 5),
                          spreadRadius: -4,
                        ),
                      ],
              ),
              child: flow ? ChatFlow(radius: radius, child: inside) : inside,
            ),
    );
    // Theirs sit beside their photo, shown at the end of a run.
    final indent = mine ? 0.0 : _gutter + _gutterGap;

    final canSave = widget.onSwipeSave != null;
    final swipeHint = _drag == 0
        ? null
        : Positioned.fill(
            child: Align(
              // The icon sits on the side the bubble moves away from.
              alignment: _drag > 0 ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd,
              child: Opacity(
                opacity: (_drag.abs() / _trigger).clamp(0.0, 1.0),
                child: Transform.scale(
                  scale: 0.7 + 0.3 * (_drag.abs() / _trigger).clamp(0.0, 1.0),
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: (_drag > 0 ? SoftTone.yellow : SoftTone.violet).fill(context),
                    ),
                    child: AppIcon(
                      _drag > 0 ? (saved ? AppIcons.bookmarkRemove : AppIcons.bookmarkAdd) : AppIcons.reply,
                      size: 19,
                      color: (_drag > 0 ? SoftTone.yellow : SoftTone.violet).ink(context),
                    ),
                  ),
                ),
              ),
            ),
          );

    return GestureDetector(
      onLongPress: () => widget.onLongPress(_box),
      onHorizontalDragUpdate: m.isDeleted
          ? null
          : (d) => setState(
              () =>
                  _drag = (_drag + (context.isRtl ? -d.delta.dx : d.delta.dx)).clamp(-_maxDrag, canSave ? _maxDrag : 0),
            ),
      onHorizontalDragEnd: m.isDeleted
          ? null
          : (_) {
              if (_drag > _trigger) {
                widget.onSwipeSave?.call();
              } else if (_drag < -_trigger) {
                widget.onSwipeReply();
              }
              setState(() => _drag = 0);
            },
      child: Stack(
        // Keep the bubble's own width rules (mine on the right).
        fit: StackFit.passthrough,
        children: [
          ?swipeHint,
          AnimatedContainer(
            duration: _drag == 0 ? 200.ms : Duration.zero,
            transform: Matrix4.translationValues(context.isRtl ? -_drag : _drag, 0, 0),
            padding: EdgeInsets.only(top: 2, bottom: widget.tail ? 10 : 2),
            child: Column(
              crossAxisAlignment: mine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (!mine) ...[
                      SizedBox(
                        width: _gutter,
                        child: widget.tail
                            ? Padding(
                                padding: EdgeInsets.only(bottom: reactions.isEmpty ? 0 : 14),
                                child: Avatar(name: widget.name, photo: widget.photo, size: _gutter),
                              )
                            : null,
                      ),
                      const SizedBox(width: _gutterGap),
                    ],
                    Flexible(
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: reactions.isEmpty ? 0 : 14),
                            child: bubble,
                          ),
                          if (reactions.isNotEmpty)
                            PositionedDirectional(
                              bottom: 0,
                              end: mine ? null : 6,
                              start: mine ? 6 : null,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                                decoration: BoxDecoration(
                                  color: ChatColors.raised(context),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(color: ChatColors.page(dark)[1], width: 1.5),
                                  boxShadow: const [
                                    BoxShadow(color: Color(0x1F2A1A66), blurRadius: 6, offset: Offset(0, 2)),
                                  ],
                                ),
                                child: Text(reactions.join(), style: const TextStyle(fontSize: 13, height: 1.2)),
                              ).animate().scale(duration: 250.ms, curve: Curves.easeOutBack),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (saved)
                  Padding(
                    padding: EdgeInsetsDirectional.only(top: 3, start: indent + 6, end: 6),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const AppIcon(AppIcons.bookmarkFilled, size: 12, color: Brand.amber),
                        const SizedBox(width: 3),
                        Text(
                          context.l10n.chatSaved,
                          style: context.tt.labelSmall?.copyWith(
                            color: dark ? Brand.amber : const Color(0xFFB26A00),
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                if (widget.tail)
                  Padding(
                    padding: EdgeInsetsDirectional.only(top: 4, start: indent + 6, end: 6),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          time,
                          style: context.tt.labelSmall?.copyWith(
                            color: context.cs.onSurface.withValues(alpha: 0.62),
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (mine && m.pending) ...[
                          const SizedBox(width: 3),
                          AppIcon(AppIcons.schedule, size: 11, color: context.cc.muted),
                        ] else if (mine && widget.seen) ...[
                          const SizedBox(width: 6),
                          Avatar(name: widget.name, photo: widget.photo, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            context.l10n.chatSeen,
                            style: context.tt.labelSmall?.copyWith(
                              color: inkOn(context, ChatColors.seenInk),
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ] else if (mine && widget.delivered) ...[
                          const SizedBox(width: 6),
                          AppIcon(AppIcons.check, size: 12, color: context.cs.onSurface.withValues(alpha: 0.6)),
                          const SizedBox(width: 3),
                          Text(
                            context.l10n.chatDelivered,
                            style: context.tt.labelSmall?.copyWith(
                              color: context.cs.onSurface.withValues(alpha: 0.62),
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Lavender round button in the header (back, call, pop-out).
class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({required this.icon, required this.tooltip, required this.onTap});

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: SoftTone.violet.fill(context),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(width: 42, height: 42, child: AppIcon(icon, size: 21, color: context.cs.primary)),
        ),
      ),
    );
  }
}

/// Pink "⏱ 24h" chip: the disappearing-messages setting.
class _TtlChip extends StatelessWidget {
  const _TtlChip({required this.ttl, required this.onTap, this.iconOnly = false});

  final ChatTtl ttl;
  final VoidCallback onTap;

  /// No room for the words.
  final bool iconOnly;

  @override
  Widget build(BuildContext context) {
    final ink = SoftTone.pink.ink(context);
    return Tooltip(
      message: context.l10n.chatTtlTip(ttl.labelIn(context.l10n)),
      child: Material(
        color: SoftTone.pink.fill(context),
        shape: const StadiumBorder(),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppIcon(ttl == ChatTtl.never ? AppIcons.timerOff : AppIcons.timer, size: 17, color: ink),
                if (!iconOnly) ...[
                  const SizedBox(width: 5),
                  Text(
                    ttl.shortIn(context.l10n),
                    style: context.tt.labelLarge?.copyWith(color: ink, fontWeight: FontWeight.w700),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The message being answered, above the message box.
class _ReplyingTo extends StatelessWidget {
  const _ReplyingTo({required this.title, required this.preview, required this.onCancel});

  final String title;
  final String preview;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(1, 1, 1, 6),
      padding: const EdgeInsetsDirectional.fromSTEB(12, 7, 2, 7),
      decoration: BoxDecoration(color: SoftTone.violet.fill(context), borderRadius: BorderRadius.circular(22)),
      child: Row(
        children: [
          AppIcon(AppIcons.reply, size: 19, color: context.cs.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.tt.labelMedium?.copyWith(color: context.cs.primary, fontWeight: FontWeight.w700),
                ),
                Text(
                  preview,
                  textDirection: writtenDirection(preview),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.tt.bodySmall,
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: context.l10n.chatCancelReply,
            icon: const AppIcon(AppIcons.close, size: 20),
            onPressed: onCancel,
          ),
        ],
      ),
    );
  }
}

/// Pink camera at the start of the composer: film a disappearing snap.
class _SnapButton extends StatelessWidget {
  const _SnapButton({required this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: context.l10n.chatSendSnapTip,
      child: Material(
        type: MaterialType.transparency,
        child: Ink(
          width: 46,
          height: 46,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: ChatColors.snap),
          ),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: const Center(child: SnapIcon(color: Colors.white)),
          ),
        ),
      ),
    );
  }
}

/// Plain icon button inside the composer pill.
class _ComposerIcon extends StatelessWidget {
  const _ComposerIcon({required this.tooltip, required this.onTap, required this.child});

  final String tooltip;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Opacity(
          opacity: onTap == null ? 0.4 : 1,
          child: SizedBox(width: 44, height: 46, child: Center(child: child)),
        ),
      ),
    );
  }
}

/// Violet circle: record a voice message, or send.
class _SendCircle extends StatelessWidget {
  const _SendCircle({required this.tooltip, required this.onTap, required this.child});

  final String tooltip;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Opacity(
        opacity: onTap == null ? 0.6 : 1,
        child: Material(
          type: MaterialType.transparency,
          child: Ink(
            width: 46,
            height: 46,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: ChatColors.action),
            ),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onTap,
              child: Center(child: child),
            ),
          ),
        ),
      ),
    );
  }
}

/// One thing to do with a message, in a sheet.
class _SheetRow extends StatelessWidget {
  const _SheetRow({
    required this.icon,
    required this.tone,
    required this.title,
    required this.onTap,
    this.subtitle,
    this.destructive = false,
  });

  final IconData icon;
  final SoftTone tone;
  final String title;
  final String? subtitle;
  final bool destructive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12),
      minTileHeight: 48,
      minVerticalPadding: 5,
      horizontalTitleGap: 11,
      leading: AppIcon(icon, size: 20, color: tone.ink(context), twoTone: true),
      title: Text(
        title,
        style: context.tt.titleSmall?.copyWith(
          fontWeight: FontWeight.w700,
          color: destructive ? tone.ink(context) : null,
        ),
      ),
      subtitle: subtitle == null
          ? null
          : Text(subtitle!, style: context.tt.bodySmall?.copyWith(color: context.cc.muted)),
      onTap: onTap,
    );
  }
}

/// "Sam asked for auto-delete: 7 days".
String _askedFor(AppLocalizations l10n, ChatTtl wanted, {required bool mine, required String name}) {
  if (wanted == ChatTtl.never) return mine ? l10n.chatEventYou('ttlAskOff') : l10n.chatEventThey('ttlAskOff', name);
  final choice = wanted.choiceIn(l10n);
  return mine ? l10n.chatTtlYouAsked(choice) : l10n.chatTtlTheyAsked(name, choice);
}

/// How long a call lasted, in words: "42 sec", "12 min 5 sec", "12 min",
/// "1 hr 2 min" (a clock-style "0:42" reads like the time of day).
String callLength(int ms, [AppLocalizations? l10n]) {
  final l = l10n ?? englishL10n;
  final d = Duration(milliseconds: ms);
  final h = d.inHours;
  final m = l.digits(d.inMinutes % 60);
  final s = l.digits(d.inSeconds % 60);
  if (h > 0) return d.inMinutes % 60 > 0 ? l.callLengthHrMin(l.digits(h), m) : l.callLengthHr(l.digits(h));
  if (d.inMinutes > 0) return d.inSeconds % 60 > 0 ? l.callLengthMinSec(m, s) : l.callLengthMin(m);
  return l.callLengthSec(s);
}

/// Shown at the top of the chat while older messages may remain: asks for
/// the next page once built.
class _LoadOlderMessages extends ConsumerStatefulWidget {
  const _LoadOlderMessages({super.key});

  @override
  ConsumerState<_LoadOlderMessages> createState() => _LoadOlderMessagesState();
}

class _LoadOlderMessagesState extends ConsumerState<_LoadOlderMessages> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final loaded = ref.read(messagesProvider).value?.length ?? 0;
      if (loaded >= ref.read(messagesWindowProvider)) ref.read(messagesWindowProvider.notifier).grow();
    });
  }

  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(vertical: 16),
    child: Center(child: AppLoader()),
  );
}
