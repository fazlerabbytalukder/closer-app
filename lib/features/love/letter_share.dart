import 'dart:async';
import 'dart:math' as math;

import 'package:closer_app/app/providers.dart';
import 'package:closer_app/core/config.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/actions.dart';
import 'package:closer_app/core/ui/app_credit.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:closer_app/features/love/letters_screens.dart';
import 'package:closer_app/features/send/send_screen.dart' show captureToFile;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

/// Shows the picture of an opened letter as it would be posted, and hands it
/// to the phone's share sheet. A letter is private, so what goes out is
/// seen first.
Future<void> showLetterShare(BuildContext context, {required Capsule capsule, required String signature}) =>
    showAppSheet<void>(
      context,
      builder: (_) => _LetterShare(capsule: capsule, signature: signature),
    );

class _LetterShare extends ConsumerStatefulWidget {
  const _LetterShare({required this.capsule, required this.signature});

  final Capsule capsule;
  final String signature;

  @override
  ConsumerState<_LetterShare> createState() => _LetterShareState();
}

class _LetterShareState extends ConsumerState<_LetterShare> {
  final _picture = GlobalKey();
  bool _busy = false;

  Future<void> _share() async {
    final post = ref.read(pairModeProvider).post;
    setState(() => _busy = true);
    final done = await runAction(context, () async {
      // A very long letter is drawn less sharp: phones can't make a picture
      // taller than this.
      final height = _picture.currentContext!.size!.height;
      final path = await captureToFile(_picture, pixelRatio: math.min(2.5, 4096 / height));
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(path)],
          text:
              'A letter that waited for its day $post\n'
              'Duosy is an app for couples and best friends: write a letter now, and it opens on the day you choose. '
              'Try it with your person: ${AppConfig.siteUrl}',
        ),
      );
    });
    if (!mounted) return;
    setState(() => _busy = false);
    if (done) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    // Not before the words are there.
    final ready = ref.watch(capsuleContentProvider(widget.capsule)).hasValue;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Share this letter', textAlign: TextAlign.center, style: context.tt.titleMedium),
          const SizedBox(height: 4),
          Text(
            'This is the picture people will see',
            textAlign: TextAlign.center,
            style: context.tt.bodyMedium?.copyWith(color: context.cc.muted),
          ),
          const SizedBox(height: 14),
          Flexible(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: SingleChildScrollView(
                child: RepaintBoundary(
                  key: _picture,
                  // To the edges, no see-through corners: some apps make
                  // those black.
                  child: ColoredBox(
                    color: const Color(0xFFFF9CCB),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          LetterPaper(capsule: widget.capsule, signature: widget.signature, edge: Colors.white),
                          const SizedBox(height: 24),
                          const AppCredit(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          PillButton(
            label: 'Share',
            icon: AppIcons.iosShare,
            loading: _busy,
            onPressed: ready ? () => unawaited(_share()) : null,
          ),
        ],
      ),
    );
  }
}
