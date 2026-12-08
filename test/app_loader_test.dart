import 'dart:io';

import 'package:closer_app/core/ui/loader.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('the loader draws, says "Loading", and keeps its 2:1 shape', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: Center(child: AppLoader(size: 40)))));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
    expect(tester.getSize(find.byType(AppLoader)), const Size(40, 20));
  });

  testWidgets('reduce motion: the loader holds still', (tester) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(disableAnimations: true),
        child: MaterialApp(home: Scaffold(body: LoadingBlock(label: 'Getting your code…'))),
      ),
    );
    // Nothing left animating: it settles.
    await tester.pumpAndSettle();
    expect(find.text('Getting your code…'), findsOneWidget);
  });

  test('no stock spinner is left: busy states use AppLoader (progress rings keep a value)', () {
    final bad = <String>[];
    for (final f in Directory('lib').listSync(recursive: true).whereType<File>()) {
      if (!f.path.endsWith('.dart')) continue;
      final src = f.readAsStringSync();
      for (final m in RegExp(r'CircularProgressIndicator\(([^()]|\([^()]*\))*\)').allMatches(src)) {
        if (!m[0]!.contains('value:')) bad.add('${f.path}: ${m[0]}');
      }
    }
    expect(bad, isEmpty);
  });
}
