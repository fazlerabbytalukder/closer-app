/// Text to show for a failed Cloud Functions call.
///
/// The functions send friendly messages for errors they expect ("That code
/// has expired."), so those are kept. When there is only a bare status like
/// `NOT_FOUND` (the function isn't deployed, a proxy failed, the SDK filled
/// it in), a sentence for the [code] is used instead.
String friendlyServerMessage(String code, String? message) {
  final m = message?.trim() ?? '';
  if (m.isNotEmpty && !_looksLikeRawCode(m, code)) return m;
  return switch (code) {
    'not-found' => 'This isn’t available right now. Please try again later.',
    'permission-denied' => 'You don’t have access to that.',
    'already-exists' => 'That’s already done.',
    'invalid-argument' || 'out-of-range' => 'That didn’t look right. Please check and try again.',
    'failed-precondition' || 'aborted' => 'That can’t be done right now. Please try again.',
    'resource-exhausted' => 'Too many tries. Please wait a moment and try again.',
    'cancelled' => 'That was cancelled. Please try again.',
    'unauthenticated' => 'Please sign in again.',
    'unavailable' || 'deadline-exceeded' => 'No connection. Please try again.',
    _ => 'Something went wrong. Please try again.',
  };
}

/// "NOT_FOUND", "not-found", "INTERNAL", or the code itself.
bool _looksLikeRawCode(String message, String code) {
  final m = message.toLowerCase().replaceAll('_', '-');
  return m == code.toLowerCase() || RegExp(r'^[A-Z][A-Z0-9_]*$').hasMatch(message);
}
