import 'dart:async';

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/services/call_log.dart';
import 'package:closer_app/core/services/calls.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/components.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart' show Geolocator;
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:record/record.dart';

/// An audio call with the partner. Without [callId] it calls them; with it,
/// it joins the incoming call that was just accepted.
class CallScreen extends ConsumerStatefulWidget {
  const CallScreen({super.key, this.callId});

  final String? callId;

  /// The call on screen right now, if any (so a second accept or a "call"
  /// tap doesn't open another one). Kept on [CallRinger] too, so an
  /// "answered elsewhere" push doesn't stop the call this phone took.
  static String? get current => CallRinger.onScreen;
  static set current(String? id) => CallRinger.onScreen = id;
  static bool get isOpen => _open > 0;
  static int _open = 0;

  static final _hangUps = <String, VoidCallback>{};

  /// The call while you're elsewhere in the app (null when its screen is in
  /// front or there's no call): the bar at the top shows it.
  static final ongoing = ValueNotifier<({String name, String status})?>(null);

  static ModalRoute<void>? _route;

  /// A live call's screen is the page in front.
  static bool get inFront => isOpen && (_route?.isCurrent ?? false);

  /// Back to the call screen from wherever you went meanwhile.
  static void bringBack() {
    final route = _route;
    if (route == null || !route.isActive) return;
    // Pages above go; a dialog or sheet the user has open stays (it ends the
    // walk back), so a tap on the bar never throws away what's in it.
    route.navigator?.popUntil((r) => r == route || r is PopupRoute);
  }

  /// Starts a call from a Call button: back to a call that's on, the
  /// paywall when the pair doesn't have Plus (calls are part of it), else
  /// the call screen.
  static void start(BuildContext context, WidgetRef ref) {
    if (isOpen) return bringBack();
    if (!AppConfig.callsEnabled) return;
    if (!_mayCall(ref)) {
      unawaited(context.push('/paywall?from=calls'));
      return;
    }
    hapticSoft();
    unawaited(context.push('/call'));
  }

  /// False only when the pair is known not to have Plus (while it's still
  /// loading, the server decides).
  static bool _mayCall(WidgetRef ref) =>
      !AppConfig.monetizationEnabled || ref.read(pairProvider).value == null || ref.read(isPlusProvider);

  /// "Hang up" from outside the screen (the call notification). Does
  /// nothing when no screen on this phone has the call.
  static void requestHangUp(String callId) => _hangUps[callId]?.call();

  @override
  ConsumerState<CallScreen> createState() => _CallScreenState();
}

enum _Phase { starting, ringing, connecting, live, over }

/// Tells the call screen when another page covers it (you went to the chat
/// during a call). Registered on the root navigator (router.dart).
/// Pages only: a dialog or sheet over the call screen doesn't count as
/// leaving it.
final callRouteObserver = RouteObserver<PageRoute<dynamic>>();

class _CallScreenState extends ConsumerState<CallScreen> with WidgetsBindingObserver, RouteAware {
  /// Another page is on top: the call goes on, the top bar shows it.
  bool _covered = false;
  ModalRoute<void>? _myRoute;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _texts = context.l10n;
    final route = ModalRoute.of(context);
    if (route != null && _myRoute != route) {
      _myRoute = route;
      CallScreen._route = route;
      if (route is PageRoute) callRouteObserver.subscribe(this, route);
    }
  }

  @override
  void didPushNext() {
    _covered = true;
    _syncProximity();
    _publish();
  }

  @override
  void didPopNext() {
    _covered = false;
    // The call ended while another page was on top: now it's in front, close.
    if (_popWhenShown) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && (_myRoute?.isCurrent ?? false)) Navigator.of(context).pop();
      });
      return;
    }
    _syncProximity();
    _publish();
  }

  /// Ended while covered: closes itself once it's back in front. (Removing
  /// it from under the chat would leave go_router's history out of step, and
  /// go_router would build it again: a new call.)
  bool _popWhenShown = false;

  /// Counted in [CallScreen.isOpen] until it ends (not until it's disposed:
  /// an ended call left under the chat mustn't block a new one).
  bool _released = false;

  void _release() {
    if (_released) return;
    _released = true;
    CallScreen._open--;
    if (CallScreen._open == 0) CallScreen.current = null;
    if (CallScreen._route == _myRoute) CallScreen._route = null;
  }

  void _onWeak() {
    if (mounted) setState(() {});
  }

  void _onOutput() {
    if (!mounted) return;
    setState(() {});
    _syncProximity();
  }

  /// Phone / Speaker / Bluetooth / Headphones, when there's more than two.
  Future<void> _pickOutput() async {
    final now = _audio.output.value;
    final options = [
      AudioOutput.phone,
      AudioOutput.speaker,
      if (_audio.bluetoothSeen) AudioOutput.bluetooth,
      if (_audio.headphonesSeen) AudioOutput.headphones,
    ];
    final picked = await showAppSheet<AudioOutput>(
      context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final o in options)
              ListTile(
                minTileHeight: 48,
                leading: AppIcon(_outputIcon(o), size: 20),
                title: Text(_outputLabel(context, o)),
                trailing: o == now ? const AppIcon(AppIcons.check) : null,
                onTap: () => Navigator.of(context).pop(o),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (picked != null && mounted) unawaited(_audio.useOutput(picked));
  }

  /// Speaker on/off; with headphones or Bluetooth around, a choice.
  Widget _outputButton(bool over) {
    final now = _audio.output.value;
    final choice = _audio.bluetoothSeen || _audio.headphonesSeen;
    return _RoundAction(
      icon: !choice && now == AudioOutput.phone ? AppIcons.volumeUp : _outputIcon(now),
      label: choice ? _outputLabel(context, now) : context.l10n.clSpeaker,
      active: now != AudioOutput.phone,
      onTap: over
          ? null
          : choice
          ? () => unawaited(_pickOutput())
          : () => unawaited(_audio.useOutput(now == AudioOutput.speaker ? AudioOutput.phone : AudioOutput.speaker)),
    );
  }

  static IconData _outputIcon(AudioOutput o) => switch (o) {
    AudioOutput.phone => AppIcons.phoneInTalk,
    AudioOutput.speaker => AppIcons.volumeUp,
    AudioOutput.bluetooth => AppIcons.bluetoothAudio,
    AudioOutput.headphones => AppIcons.headphones,
  };

  static String _outputLabel(BuildContext context, AudioOutput o) => switch (o) {
    AudioOutput.phone => context.l10n.clPhone,
    AudioOutput.speaker => context.l10n.clSpeaker,
    AudioOutput.bluetooth => 'Bluetooth',
    AudioOutput.headphones => context.l10n.clHeadphones,
  };

  /// Keeps the top bar up to date (only while another page covers this one).
  void _publish() {
    // Only the newest call screen speaks for the bar.
    if (CallScreen._route != _myRoute && CallScreen._route != null) return;
    final show = _covered && mounted && _phase != _Phase.over && !_closing;
    final next = show ? (name: _name, status: _status) : null;
    if (CallScreen.ongoing.value != next) CallScreen.ongoing.value = next;
  }

  /// Leaves the call running and opens the chat on top.
  void _minimize() {
    if (_phase == _Phase.over) return;
    unawaited(GoRouter.of(context).push('/chat'));
  }

  final _audio = CallAudio();
  late final CloserBackend _backend;
  StreamSubscription<Call?>? _watch;
  Timer? _ringTimeout;
  Timer? _tick;

  /// [_beat] every minute while live.
  Timer? _alive;
  Timer? _dropTimer;
  Timer? _connectTimer;

  /// Answered but the partner's audio never arrived (their phone died
  /// right then): give up after this instead of "Connecting…" for ever.
  static const _connectGrace = Duration(seconds: 25);

  /// How long to wait for a dropped connection (theirs or ours) mid-call.
  static const _dropGrace = Duration(seconds: 15);

  _Phase _phase = _Phase.starting;
  bool _reconnecting = false;

  /// Call time left today when the call started (null: no limit).
  int? _limitMs;

  /// Shown from this much time left, so the end doesn't come out of nowhere.
  static const _limitWarning = Duration(minutes: 2);

  /// The partner's phone confirmed it rings (before that: "Calling…").
  bool _delivered = false;
  String? _callId;
  DateTime? _liveSince;
  String _overText = 'Call ended';
  bool _muted = false;

  /// Still "Calling…" a while after it started: their phone may be off.
  bool _slow = false;
  Timer? _slowTimer;
  bool _closing = false;

  /// The microphone is blocked: the screen stays with "Open settings"
  /// instead of closing by itself.
  bool _micBlocked = false;

  bool get _incoming => widget.callId != null;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _backend = ref.read(backendProvider);
    CallScreen._open++;
    CallScreen.current = widget.callId;
    if (widget.callId != null) CallScreen._hangUps[widget.callId!] = _externalHangUp;
    _audio.partnerHere.addListener(_onLink);
    _audio.online.addListener(_onLink);
    _audio.weak.addListener(_onWeak);
    _audio.partnerMuted.addListener(_onWeak);
    _audio.output.addListener(_onOutput);
    unawaited(_start());
  }

  String get _name {
    final pair = ref.read(pairProvider).value;
    final me = ref.read(authUidProvider).value;
    final nick = me == null ? null : pair?.nicknames[me];
    if (nick != null && nick.isNotEmpty) return nick;
    final n = ref.read(partnerProvider).value?.displayName ?? '';
    return n.isEmpty ? _texts.content('Your person') : n.split(' ').first;
  }

  Future<void> _start() async {
    // Calls are part of Plus: without it, the paywall instead (the server
    // refuses too). Answering is left to the server: the pair shares Plus.
    if (!_incoming && !CallScreen._mayCall(ref)) return _toPaywall();
    // The microphone first: without it there's no call.
    final recorder = AudioRecorder();
    final bool micOk;
    try {
      micOk = await recorder.hasPermission();
    } finally {
      unawaited(recorder.dispose());
    }
    if (!micOk) {
      // Not a "no": they couldn't take it (the caller sees "No answer").
      if (_incoming) unawaited(_backend.endCall(widget.callId!, failed: true).catchError((Object _) {}));
      _micBlocked = true;
      return await _finish('Turn on the microphone to call');
    }
    final CallJoin join;
    CallLog.step(_incoming ? 'answering ${widget.callId}' : 'starting a call');
    try {
      join = _incoming ? await _backend.answerCall(widget.callId!) : await _backend.startCall();
      CallLog.step('call ${join.callId}: server ok');
    } on Object catch (e, st) {
      // "Call already over" is normal (it stopped ringing meanwhile).
      if (e is CloserException) {
        CallLog.step('${_incoming ? 'answer' : 'start'} refused: ${e.message}');
      } else {
        CallLog.problem(_incoming ? 'answer' : 'start', e, st);
      }
      // No Plus (the pair hadn't loaded here yet): the paywall instead.
      if (!_incoming && e is LimitReachedException && e.limit == 'calls' && AppConfig.monetizationEnabled) {
        return _toPaywall();
      }
      if (_incoming) await CallRinger.stop(widget.callId!);
      return await _finish(switch (e) {
        CloserException(:final message) || LimitReachedException(:final message) => message,
        _ => 'Couldn’t connect the call',
      });
    }
    if (!mounted || _closing) {
      // Hung up before the call was even set up: nobody talked.
      unawaited(_backend.endCall(join.callId, failed: true).catchError((Object _) {}));
      return;
    }
    // Their call may be ringing here too: stop it (the server ignores the
    // decline this sends, the call is already picked up).
    if (join.answered) {
      await CallRinger.stop(join.callId);
      if (!mounted || _closing) {
        unawaited(_backend.endCall(join.callId, failed: true).catchError((Object _) {}));
        return;
      }
    }
    _callId = join.callId;
    _limitMs = join.limitMs;
    unawaited(CallOnThisPhone.set(join.callId));
    CallScreen.current = join.callId;
    CallScreen._hangUps[join.callId] = _externalHangUp;
    setState(() => _phase = _incoming || join.answered ? _Phase.connecting : _Phase.ringing);
    _syncProximity();
    if (_incoming || join.answered) {
      CallLog.step('call ${join.callId}: ${_incoming ? 'answered' : 'they were calling too: picked up'}');
      _startConnectTimer();
      if (join.answered) {
        await CallRinger.outgoing(join.callId, _name).catchError((Object e) => debugPrint('callkit: $e'));
      }
      await CallRinger.connected(join.callId);
      // Hung up meanwhile: don't join the audio after all.
      if (_closing || !mounted) return;
    } else {
      unawaited(CallRinger.outgoing(join.callId, _name).catchError((Object e) => debugPrint('callkit: $e')));
      // No ring confirmed after a while: say their phone may be off.
      _slowTimer = Timer(const Duration(seconds: 15), () {
        if (!mounted || _phase != _Phase.ringing || _delivered) return;
        setState(() => _slow = true);
        // The ringing push may be held back: an ordinary notification too.
        unawaited(_backend.nudgeCall(join.callId).catchError((Object e) => CallLog.problem('nudge', e)));
      });
      // Nobody picked up in time.
      _ringTimeout = Timer(Duration(milliseconds: join.ringMs), () {
        if (_phase == _Phase.ringing) unawaited(_ringOut());
      });
    }
    _watch = _backend.watchCall(join.callId).listen(_onCall);
    try {
      await _audio.join(join);
    } on Object catch (e) {
      CallLog.problem('agora join', e);
      unawaited(_hangUp());
      return await _finish('Couldn’t connect the call');
    }
  }

  void _onCall(Call? call) {
    if (call == null || _closing) return;
    if (call.ringingAt != null && !_delivered && _phase == _Phase.ringing) {
      _slowTimer?.cancel();
      setState(() {
        _delivered = true;
        _slow = false;
      });
      unawaited(_audio.ringback(on: true));
    }
    if (call.status == CallStatus.accepted && _phase == _Phase.ringing) {
      _ringTimeout?.cancel();
      unawaited(_audio.ringback(on: false));
      setState(() => _phase = _Phase.connecting);
      _startConnectTimer();
      unawaited(CallRinger.connected(call.id));
    }
    if (call.status.isOver) {
      final mine = call.callerId == ref.read(authUidProvider).value;
      unawaited(
        _finish(switch (call.status) {
          CallStatus.declined => mine ? context.l10n.clBusy(_name) : 'Call declined',
          CallStatus.missed when call.answeredAt != null => context.l10n.chatCallNotConnected,
          CallStatus.missed => mine ? 'No answer' : context.l10n.chatCallMissed,
          _ => 'Call ended',
        }),
      );
    }
  }

  /// The partner coming or going, or this phone losing / getting back its
  /// connection.
  void _onLink() {
    if (_phase == _Phase.over || _closing) return;
    final here = _audio.partnerHere.value;
    final online = _audio.online.value;
    if (here && _phase != _Phase.live) {
      _ringTimeout?.cancel();
      _connectTimer?.cancel();
      unawaited(_audio.ringback(on: false));
      setState(() {
        _phase = _Phase.live;
        _liveSince = DateTime.now();
      });
      _tick = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        final left = _timeLeft;
        if (left != null && left <= Duration.zero) {
          CallLog.step("call ${_callId ?? '-'}: today's call time is up");
          unawaited(_hangUp(text: 'Today’s call time is up'));
          return;
        }
        setState(() {});
      });
      _beat();
      _alive = Timer.periodic(const Duration(seconds: 60), (_) => _beat());
    }
    if (_phase != _Phase.live) return;
    if (here && online) {
      _dropTimer?.cancel();
      _dropTimer = null;
      if (_reconnecting) setState(() => _reconnecting = false);
      return;
    }
    // They hung up (their endCall may not have reached the server): end it.
    if (!here && online && _audio.partnerQuit) return unawaited(_hangUp());
    // Their phone or this one dropped out (crash, no network): wait a
    // little for the line to come back, then hang up instead of a call
    // that never ends.
    if (!_reconnecting) setState(() => _reconnecting = true);
    _dropTimer ??= Timer(_dropGrace, () {
      if (!(_audio.partnerHere.value && _audio.online.value)) {
        CallLog.step('line not back: hanging up (here=${_audio.partnerHere.value} online=${_audio.online.value})');
        unawaited(_hangUp());
      }
    });
  }

  void _startConnectTimer() {
    _connectTimer ??= Timer(_connectGrace, () {
      if (_phase == _Phase.connecting) {
        CallLog.problem('connect', const CallProblem('answered but no audio within the grace time'));
        unawaited(_hangUp(failed: true, text: 'Couldn’t connect the call'));
      }
    });
  }

  /// Screen off at the ear, unless on speaker or the call is over.
  /// Only while the call screen is in front: in another app the phone isn't
  /// at the ear, and a hand over the sensor mustn't blank the screen.
  void _syncProximity() {
    final inCall = _phase == _Phase.ringing || _phase == _Phase.connecting || _phase == _Phase.live;
    final inFront = WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed && !_covered;
    // Screen off at the ear only when the sound comes out of the earpiece.
    final atEar = _audio.output.value == AudioOutput.phone;
    unawaited(CallProximity.set(on: inCall && inFront && atEar && !_closing));
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _syncProximity();
    if (state == AppLifecycleState.resumed && _micBlocked) unawaited(_afterSettings());
  }

  /// Back from Settings with the microphone allowed: call again (your own
  /// call) or just close (an incoming one is over by now).
  Future<void> _afterSettings() async {
    final recorder = AudioRecorder();
    final bool ok;
    try {
      ok = await recorder.hasPermission(request: false);
    } finally {
      unawaited(recorder.dispose());
    }
    if (!ok || !mounted || !_micBlocked) return;
    _micBlocked = false;
    if (_incoming) {
      Navigator.of(context).maybePop();
    } else {
      unawaited(GoRouter.of(context).pushReplacement('/call'));
    }
  }

  /// Calls are part of Plus: this screen gives way to the paywall.
  void _toPaywall() {
    CallLog.step('call: no Plus, paywall');
    _closing = true;
    // After a frame (_start may run from initState), and make sure one
    // comes: after the server's answer nothing else may be drawing.
    WidgetsBinding.instance
      ..addPostFrameCallback((_) {
        if (mounted) unawaited(GoRouter.of(context).pushReplacement('/paywall?from=calls'));
      })
      ..ensureVisualUpdate();
  }

  void _externalHangUp() {
    if (!_closing) unawaited(_hangUp());
  }

  /// Nobody picked up in time. If they answered just as the ring ran out,
  /// the server says so and the call goes on ("Connecting…" comes with the
  /// call's update) instead of ending on "No answer".
  Future<void> _ringOut({int wait = 0}) async {
    final id = _callId;
    String? current;
    if (id != null) {
      try {
        current = await _backend.endUnanswered(id).timeout(const Duration(seconds: 8));
      } on Object catch (e) {
        CallLog.problem('endCall', e);
      }
    }
    if (!mounted || _closing) return;
    if (current == 'accepted' || _phase != _Phase.ringing) return;
    // They tapped Accept and their app is starting: give it a little longer.
    if (current == 'ringing' && wait < 2) {
      await Future<void>.delayed(const Duration(seconds: 15));
      if (!mounted || _closing || _phase != _Phase.ringing) return;
      await _ringOut(wait: wait + 1);
      return;
    }
    await _finish('No answer');
  }

  Future<void> _hangUp({bool timeout = false, bool failed = false, String? text}) async {
    final id = _callId;
    // Answered but never heard each other (End during "Connecting…"):
    // nobody talked, so it isn't a call with a length.
    final answered = _phase == _Phase.connecting || _phase == _Phase.live;
    final noTalk = failed || (answered && !_audio.heardPartner);
    if (id != null) {
      unawaited(
        _backend.endCall(id, timeout: timeout, failed: noTalk).catchError((Object e) => CallLog.problem('endCall', e)),
      );
    }
    await _finish(
      text ??
          switch (_phase) {
            _Phase.ringing => timeout ? 'No answer' : 'Call cancelled',
            _ => 'Call ended',
          },
    );
  }

  /// Live: tells the server this phone is still on the call.
  void _beat() => unawaited(_backend.markInCall(on: true).catchError((Object e) => CallLog.problem('in call', e)));

  void _stopBeat() {
    if (_alive == null) return;
    _alive?.cancel();
    _alive = null;
    unawaited(_backend.markInCall(on: false).catchError((Object e) => CallLog.problem('in call', e)));
  }

  /// Leaves the audio, shows how it ended for a moment, then closes.
  Future<void> _finish(String text) async {
    if (_closing) return;
    _closing = true;
    _stopBeat();
    CallLog.step('call ${_callId ?? widget.callId ?? '-'} over: $text (phase ${_phase.name})');
    _publish(); // the bar elsewhere goes away
    _ringTimeout?.cancel();
    _tick?.cancel();
    _dropTimer?.cancel();
    _connectTimer?.cancel();
    _slowTimer?.cancel();
    unawaited(_watch?.cancel());
    unawaited(_audio.ringback(on: false));
    unawaited(CallProximity.set(on: false));
    final id = _callId ?? widget.callId;
    if (id != null) unawaited(CallRinger.stop(id));
    unawaited(CallOnThisPhone.set(null));
    if (mounted) {
      setState(() {
        _phase = _Phase.over;
        _overText = text;
      });
    }
    await _audio.leave();
    // Blocked microphone: wait for the user (Open settings / Close).
    if (_micBlocked) return;
    await Future<void>.delayed(const Duration(milliseconds: 1300));
    if (!mounted) return;
    // Not maybePop: in the background no frame rebuilds the PopScope, so it
    // still says "can't pop" and the screen would stay on "Call ended".
    final route = ModalRoute.of(context);
    if (route == null) return;
    if (route.isCurrent) {
      Navigator.of(context).pop();
    } else if (route.isActive) {
      _popWhenShown = true;
      _release();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    callRouteObserver.unsubscribe(this);
    if (CallScreen._route == _myRoute) {
      CallScreen._route = null;
      CallScreen.ongoing.value = null;
    }
    CallScreen._hangUps.removeWhere((_, f) => f == _externalHangUp);
    _release();
    _audio.partnerHere.removeListener(_onLink);
    _audio.online.removeListener(_onLink);
    _audio.weak.removeListener(_onWeak);
    _audio.partnerMuted.removeListener(_onWeak);
    _audio.output.removeListener(_onOutput);
    _slowTimer?.cancel();
    _ringTimeout?.cancel();
    _tick?.cancel();
    _stopBeat();
    _dropTimer?.cancel();
    _connectTimer?.cancel();
    unawaited(_watch?.cancel());
    unawaited(CallProximity.set(on: false));
    // Closed some other way (never happens through the UI): still hang up.
    if (!_closing && _callId != null) {
      unawaited(_backend.endCall(_callId!, failed: !_audio.heardPartner).catchError((Object _) {}));
      unawaited(CallRinger.stop(_callId!));
    }
    unawaited(_audio.leave());
    super.dispose();
  }

  /// Kept for the call bar: it's updated while this page goes away too.
  AppLocalizations _texts = englishL10n;

  String get _status => _texts.content(switch (_phase) {
    _Phase.starting => _incoming ? 'Connecting…' : 'Calling…',
    _Phase.ringing => _delivered ? 'Ringing…' : 'Calling…',
    _Phase.connecting => 'Connecting…',
    _Phase.live => _reconnecting ? 'Reconnecting…' : _elapsed,
    _Phase.over => _overText,
  });

  /// Call time left today, counted from when the call went live (null: no limit).
  Duration? get _timeLeft {
    final limit = _limitMs;
    final since = _liveSince;
    if (limit == null || since == null) return null;
    return Duration(milliseconds: limit) - DateTime.now().difference(since);
  }

  String get _elapsed {
    final left = _timeLeft;
    if (left != null && left <= _limitWarning) {
      final s = left.isNegative ? 0 : left.inSeconds;
      return _texts.clLeft('${_texts.digits(s ~/ 60)}:${_texts.twoDigits(s % 60)}');
    }
    final d = DateTime.now().difference(_liveSince ?? DateTime.now());
    final m = d.inMinutes;
    final s = _texts.twoDigits(d.inSeconds % 60);
    return d.inHours > 0 ? '${_texts.digits(d.inHours)}:${_texts.twoDigits(m % 60)}:$s' : '${_texts.digits(m)}:$s';
  }

  @override
  Widget build(BuildContext context) {
    final partner = ref.watch(partnerProvider).value;
    final name = _name;
    final over = _phase == _Phase.over;
    // The bar elsewhere shows the latest status (ticks with the timer).
    if (_covered) WidgetsBinding.instance.addPostFrameCallback((_) => _publish());
    return PopScope(
      // Hang up with the red button; back keeps the call and goes to the chat.
      canPop: over,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !_micBlocked) _minimize();
      },
      child: StatusBarIcons.onDark(
        child: Scaffold(
          body: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Brand.heroStart, Brand.blue700],
              ),
            ),
            child: SafeArea(
              child: SizedBox.expand(
                child: Column(
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                        child: over
                            ? const SizedBox(height: 48)
                            : IconButton(
                                onPressed: _minimize,
                                tooltip: context.l10n.clGoChat,
                                icon: const AppIcon(AppIcons.keyboardArrowDown, color: Colors.white, size: 32),
                              ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Avatar(name: name, photo: partner?.photoUrl, size: 132, ring: Colors.white24),
                    const SizedBox(height: 22),
                    Text(
                      name,
                      style: context.tt.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _status,
                      style: context.tt.titleMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    // Still "Calling…" after a while: their phone may be off.
                    if (_phase == _Phase.ringing && _slow)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          context.l10n.clOffline(name),
                          style: context.tt.bodyMedium?.copyWith(color: Colors.white70),
                        ),
                      ),
                    // They muted: their silence is on purpose.
                    if (_phase == _Phase.live && _audio.partnerMuted.value)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const AppIcon(AppIcons.micOff, color: Colors.white, size: 16, twoTone: true),
                              const SizedBox(width: 6),
                              Text(
                                context.l10n.clMuted(name),
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                      ),
                    // Sound may break up: say whose network it is.
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      child: _phase == _Phase.live && !_reconnecting && _audio.weak.value != null
                          ? Padding(
                              key: const ValueKey('weak'),
                              padding: const EdgeInsets.only(top: 10),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.22),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const AppIcon(
                                      AppIcons.networkCheck,
                                      color: Color(0xFFFFD166),
                                      size: 16,
                                      twoTone: true,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      _audio.weak.value == WeakLink.you
                                          ? context.l10n.clWeakYou
                                          : context.l10n.clWeak(name),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : const SizedBox.shrink(key: ValueKey('ok')),
                    ),
                    if (_micBlocked) ...[
                      const SizedBox(height: 28),
                      FilledButton.icon(
                        onPressed: () => unawaited(Geolocator.openAppSettings()),
                        icon: const AppIcon(AppIcons.settings),
                        label: Text(context.l10n.clSettings),
                        style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Brand.blue700),
                      ),
                      const SizedBox(height: 8),
                      Text(context.l10n.clPath, style: context.tt.bodySmall?.copyWith(color: Colors.white70)),
                      TextButton(
                        onPressed: () => Navigator.of(context).maybePop(),
                        child: Text(context.l10n.commonClose, style: const TextStyle(color: Colors.white)),
                      ),
                    ],
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(32, 0, 32, 48),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _RoundAction(
                            icon: _muted ? AppIcons.micOff : AppIcons.micFilled,
                            label: _muted ? context.l10n.clUnmute : context.l10n.clMute,
                            active: _muted,
                            onTap: over
                                ? null
                                : () {
                                    setState(() => _muted = !_muted);
                                    unawaited(_audio.mute(on: _muted));
                                  },
                          ),
                          _RoundAction(
                            icon: AppIcons.callEnd,
                            label: context.l10n.clEnd,
                            color: const Color(0xFFE53950),
                            size: 76,
                            onTap: over ? null : _hangUp,
                          ),
                          _outputButton(over),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoundAction extends StatelessWidget {
  const _RoundAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
    this.color,
    this.size = 64,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool active;
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final bg = color ?? (active ? Colors.white : Colors.white.withValues(alpha: 0.18));
    final fg = color != null ? Colors.white : (active ? Brand.blue700 : Colors.white);
    return Semantics(
      button: true,
      label: label,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: bg,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onTap,
              child: SizedBox(
                width: size,
                height: size,
                child: AppIcon(icon, color: fg, size: size * 0.42),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: context.tt.labelMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
