// Creates app_check.env.json with a personal App Check debug token.
//
//   dart run tool/app_check_token.dart
//
// Optional: the team token is already committed. Run this for a personal
// token instead (delete app_check.env.json first), then register it in
// Firebase Console > App Check > Apps > Manage debug tokens.
import 'dart:convert';
import 'dart:io';
import 'dart:math';

const _fileName = 'app_check.env.json';
const _key = 'CLOSER_APPCHECK_DEBUG_TOKEN';

void main() {
  final file = File(_fileName);
  if (file.existsSync()) {
    final token = (jsonDecode(file.readAsStringSync()) as Map<String, dynamic>)[_key];
    stdout.writeln('$_fileName already exists. Your debug token:\n\n  $token\n');
    _printNextSteps();
    return;
  }
  final token = _uuidV4();
  file.writeAsStringSync('${const JsonEncoder.withIndent('  ').convert({_key: token})}\n');
  stdout.writeln('Created $_fileName. Your debug token:\n\n  $token\n');
  _printNextSteps();
}

void _printNextSteps() {
  stdout
    ..writeln('Next:')
    ..writeln('1. Firebase Console > App Check > Apps > closer_app (android) > ⋮ > Manage debug tokens')
    ..writeln('2. Add debug token: name it after yourself and this computer, paste the token above, Save.')
    ..writeln('3. Run with: flutter run --dart-define-from-file=$_fileName');
}

/// Random (version 4) UUID from a cryptographically secure source.
String _uuidV4() {
  final rnd = Random.secure();
  final b = List<int>.generate(16, (_) => rnd.nextInt(256));
  b[6] = (b[6] & 0x0f) | 0x40;
  b[8] = (b[8] & 0x3f) | 0x80;
  final hex = b.map((x) => x.toRadixString(16).padLeft(2, '0')).join();
  return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}-'
      '${hex.substring(16, 20)}-${hex.substring(20)}';
}
