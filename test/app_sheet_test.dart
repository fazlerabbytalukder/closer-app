import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/theme/app_theme.dart';
import 'package:closer_app/core/ui/soft_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('a sheet opened from a tab covers the dock', (tester) async {
    var dockTaps = 0;
    late BuildContext tab;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.build(Brightness.light, PairMode.couple),
        home: Column(
          children: [
            Expanded(
              child: Navigator(
                onGenerateRoute: (_) => MaterialPageRoute<void>(
                  builder: (context) {
                    tab = context;
                    return const SizedBox.expand();
                  },
                ),
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => dockTaps++,
              child: const SizedBox(height: 80, width: double.infinity),
            ),
          ],
        ),
      ),
    );

    final picked = showAppSheet<String>(
      tab,
      builder: (ctx) => SizedBox(
        height: 200,
        child: Center(
          child: TextButton(onPressed: () => Navigator.pop(ctx, 'yes'), child: const Text('Pick')),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final screen = tester.getSize(find.byType(MaterialApp));
    expect(tester.getBottomLeft(find.byType(BottomSheet)).dy, screen.height);
    await tester.tapAt(Offset(screen.width / 2, screen.height - 40));
    expect(dockTaps, 0);

    await tester.tap(find.text('Pick'));
    await tester.pumpAndSettle();
    expect(await picked, 'yes');
  });
}
