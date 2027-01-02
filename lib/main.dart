import 'package:closer_app/app/startup_app.dart';
import 'package:material_ui/material_ui.dart';

/// Backend selection:
///   flutter run                                      → real Firebase (default)
///   flutter run --dart-define=CLOSER_BACKEND=local   → on-device demo
///
/// `main(['bubble'])` is the chat head (Android bubble, see
/// ChatBubbleActivity): it shows only the chat after startup.
void main(List<String> args) {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(StartupApp(bubble: args.contains('bubble')));
}
