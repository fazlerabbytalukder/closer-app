import 'package:closer_app/app/providers.dart';
import 'package:closer_app/app/update_gate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(({bool needed, String? url})? update) => ProviderScope(
  overrides: [updateNeededProvider.overrideWith((ref) => update == null ? const Stream.empty() : Stream.value(update))],
  child: const MaterialApp(home: UpdateGate(child: Text('the app'))),
);

void main() {
  testWidgets('a supported build (or not knowing yet) shows the app', (t) async {
    await t.pumpWidget(_app(null));
    await t.pump();
    expect(find.text('the app'), findsOneWidget);

    await t.pumpWidget(_app((needed: false, url: null)));
    await t.pump();
    expect(find.text('the app'), findsOneWidget);
  });

  testWidgets('too old a build only shows the update page', (t) async {
    await t.pumpWidget(_app((needed: true, url: null)));
    await t.pump();
    expect(find.text('the app'), findsNothing);
    expect(find.text('Time for an update'), findsOneWidget);
    expect(find.text('Update Duosy'), findsOneWidget);
  });
}
