import 'package:closer_app/core/data/closer_backend.dart';
import 'package:closer_app/core/data/firebase/fcm_background.dart';
import 'package:closer_app/core/data/firebase/firebase_backend.dart';
import 'package:closer_app/core/data/local/local_backend.dart';
import 'package:closer_app/core/services/crash_reporting.dart';

/// The real Firebase project is the default. `--dart-define=CLOSER_BACKEND=local`
/// runs the on-device demo instead; `--dart-define=CLOSER_EMULATOR_HOST=<host>`
/// points Firebase at the local Emulator Suite (see firebase_setup.dart).
const backendKind = String.fromEnvironment('CLOSER_BACKEND', defaultValue: 'firebase');

/// Creates and initialises the configured backend. For Firebase this also
/// registers the FCM background handler before opening the initialized app.
Future<CloserBackend> createBackend() => _startup.load();

final _startup = BackendInitializer(
  create: () => backendKind == 'local' ? LocalBackend() : FirebaseBackend(),
  initializeReporting: initCrashReporting,
  initializeMessaging: initFirebaseMessaging,
);

/// Retains the backend and successful steps when startup is retried. An
/// outstanding load is shared, including after a caller stops waiting for it.
class BackendInitializer {
  BackendInitializer({required this.create, required this.initializeReporting, required this.initializeMessaging});

  final CloserBackend Function() create;
  final Future<void> Function() initializeReporting;
  final Future<void> Function() initializeMessaging;
  CloserBackend? _backend;
  Future<CloserBackend>? _pending;
  bool _backendReady = false;
  bool _reportingReady = false;
  bool _messagingReady = false;

  Future<CloserBackend> load() => _pending ??= _load();

  Future<CloserBackend> _load() async {
    try {
      return await _initialize();
    } on Object {
      _pending = null;
      rethrow;
    }
  }

  Future<CloserBackend> _initialize() async {
    final backend = _backend ??= create();
    if (!_backendReady) {
      await backend.init();
      _backendReady = true;
    }
    if (!backend.isSimulated) {
      if (!_reportingReady) {
        await initializeReporting();
        _reportingReady = true;
      }
      if (!_messagingReady) {
        await initializeMessaging();
        _messagingReady = true;
      }
    }
    return backend;
  }
}
