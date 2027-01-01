import 'dart:async';

import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/services/chat_media_cache.dart';
import 'package:closer_app/core/ui/app_icon.dart';
import 'package:closer_app/core/ui/status_bar.dart';
import 'package:material_ui/material_ui.dart';

/// A thin bar across the top while the phone has no connection, so an empty
/// chat reads as "no internet" and not as "they sent nothing". It shows after
/// a few seconds offline (a quick network switch doesn't flash it) and says
/// "Back online" for a moment when the connection returns. Wraps the whole
/// app (app.dart).
class OfflineBar extends StatefulWidget {
  const OfflineBar({required this.child, super.key});

  final Widget child;

  static const _offlineDelay = Duration(seconds: 3);
  static const _backFor = Duration(seconds: 2);

  @override
  State<OfflineBar> createState() => _OfflineBarState();
}

enum _Shown { none, offline, back }

class _OfflineBarState extends State<OfflineBar> {
  _Shown _shown = _Shown.none;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    ChatMediaCache.watchNetwork();
    ChatMediaCache.online.addListener(_changed);
    _changed();
  }

  @override
  void dispose() {
    ChatMediaCache.online.removeListener(_changed);
    _timer?.cancel();
    super.dispose();
  }

  void _changed() {
    _timer?.cancel();
    if (!ChatMediaCache.online.value) {
      _timer = Timer(OfflineBar._offlineDelay, () => _show(_Shown.offline));
    } else if (_shown == _Shown.offline) {
      _show(_Shown.back);
      _timer = Timer(OfflineBar._backFor, () => _show(_Shown.none));
    } else {
      _show(_Shown.none);
    }
  }

  void _show(_Shown s) {
    if (mounted && s != _shown) setState(() => _shown = s);
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final offline = _shown == _Shown.offline;
    // The same tree whether or not the bar shows (see OngoingCallBar).
    return Column(
      children: [
        if (_shown == _Shown.none)
          const SizedBox.shrink()
        else
          Semantics(
            liveRegion: true,
            child: StatusBarIcons.onDark(
              child: Material(
                color: offline ? const Color(0xFF4A4458) : const Color(0xFF1E9E5A),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(16, top + 6, 16, 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppIcon(offline ? AppIcons.cloudOff : AppIcons.cloudDone, color: Colors.white, size: 16),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          offline ? context.l10n.uiOffline : context.l10n.uiOnline,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        Expanded(
          child: MediaQuery.removePadding(context: context, removeTop: _shown != _Shown.none, child: widget.child),
        ),
      ],
    );
  }
}
