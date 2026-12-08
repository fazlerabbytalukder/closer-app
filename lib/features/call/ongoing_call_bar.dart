import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/features/call/call_screen.dart';
import 'package:material_ui/material_ui.dart';

/// A green bar across the top while a call goes on behind another page
/// ("Shawon · 2:15 · Tap to return"). Wraps the whole app (app.dart).
class OngoingCallBar extends StatelessWidget {
  const OngoingCallBar({required this.child, super.key});

  final Widget child;

  static const _green = Color(0xFF1E9E5A);

  @override
  Widget build(BuildContext context) {
    // The same tree with or without a call: only the bar's height changes.
    // Swapping the app's navigator in and out of a Column mid-transition
    // made a just-popped page come back.
    return ValueListenableBuilder(
      valueListenable: CallScreen.ongoing,
      builder: (context, call, _) {
        final top = MediaQuery.paddingOf(context).top;
        return Column(
          children: [
            if (call == null)
              const SizedBox.shrink()
            else
              Semantics(
                button: true,
                label:
                    'Call with ${call.name}, ${call.status}. Tap to return to the call.',
                child: Material(
                  color: _green,
                  child: InkWell(
                    onTap: CallScreen.bringBack,
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(16, top + 6, 16, 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const AppIcon(
                            AppIcons.callFilled,
                            color: Colors.white,
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              '${call.name} · ${call.status}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Tap to return',
                            style: TextStyle(
                              color: Colors.white70,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            // The page below no longer sits under the status bar.
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: call != null,
                child: child,
              ),
            ),
          ],
        );
      },
    );
  }
}
