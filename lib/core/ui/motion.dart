import 'package:flutter/widgets.dart';

/// `onPlay` for a looping decoration (a bobbing mascot, a pulsing heart):
/// it loops, unless the phone asks for no animations (Accessibility →
/// Remove animations), where it rests at its start instead.
void Function(AnimationController) loopUnlessStill(BuildContext context, {bool reverse = false}) {
  final still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
  return (c) {
    if (still) {
      c
        ..stop()
        ..value = 0;
    } else {
      c.repeat(reverse: reverse);
    }
  };
}
