import 'package:closer_app/core/data/firebase/server_errors.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('friendlyServerMessage', () {
    test('keeps the friendly messages the functions send', () {
      expect(
        friendlyServerMessage(
          'failed-precondition',
          'That code has expired. Ask for a new one.',
        ),
        'That code has expired. Ask for a new one.',
      );
    });

    test('replaces a bare status with a sentence', () {
      expect(
        friendlyServerMessage('not-found', 'NOT_FOUND'),
        'This isn’t available right now. Please try again later.',
      );
      expect(
        friendlyServerMessage('internal', 'INTERNAL'),
        'Something went wrong. Please try again.',
      );
      expect(
        friendlyServerMessage('permission-denied', 'permission-denied'),
        'You don’t have access to that.',
      );
    });

    test('fills in a missing message', () {
      expect(
        friendlyServerMessage('unavailable', null),
        'No connection. Please try again.',
      );
      expect(
        friendlyServerMessage('aborted', '  '),
        'That can’t be done right now. Please try again.',
      );
      expect(
        friendlyServerMessage('some-new-code', null),
        'Something went wrong. Please try again.',
      );
    });
  });

  group('describeError', () {
    test('shows our own messages and hides anything else', () {
      expect(
        describeError(const CloserException('That code has expired.')),
        'That code has expired.',
      );
      expect(
        describeError(
          const LimitReachedException(
            'sends',
            'You’ve used today’s free sends.',
          ),
        ),
        'You’ve used today’s free sends.',
      );
      expect(
        describeError(StateError('Bad state: null check')),
        'Something went wrong. Please try again.',
      );
    });
  });
}
