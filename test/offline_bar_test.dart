import 'package:closer_app/core/services/chat_media_cache.dart';
import 'package:closer_app/core/ui/offline_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('shows after a few seconds offline, then "Back online" for a moment', (tester) async {
    ChatMediaCache.setOnline(online: true);
    await tester.pumpWidget(const MaterialApp(home: OfflineBar(child: Text('page'))));
    expect(find.textContaining('No internet'), findsNothing);

    ChatMediaCache.setOnline(online: false);
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('No internet'), findsNothing, reason: 'a quick blip does not flash the bar');
    await tester.pump(const Duration(seconds: 3));
    expect(find.textContaining('No internet'), findsOneWidget);
    expect(find.text('page'), findsOneWidget);

    ChatMediaCache.setOnline(online: true);
    await tester.pump();
    expect(find.text('Back online'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    expect(find.text('Back online'), findsNothing);
  });

  testWidgets('a short drop never shows anything', (tester) async {
    ChatMediaCache.setOnline(online: true);
    await tester.pumpWidget(const MaterialApp(home: OfflineBar(child: Text('page'))));
    ChatMediaCache.setOnline(online: false);
    await tester.pump(const Duration(seconds: 1));
    ChatMediaCache.setOnline(online: true);
    await tester.pump(const Duration(seconds: 5));
    expect(find.textContaining('No internet'), findsNothing);
    expect(find.text('Back online'), findsNothing);
  });
}
