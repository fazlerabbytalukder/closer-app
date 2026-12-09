import 'dart:io';
import 'dart:ui' as ui;

import 'package:closer_app/features/send/photo_framer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// A tall photo (like a phone screenshot) on disk.
Future<String> _tallPhoto() async {
  final recorder = ui.PictureRecorder();
  Canvas(recorder).drawRect(const Rect.fromLTWH(0, 0, 100, 200), Paint()..color = const Color(0xFF7C5CFC));
  final image = await recorder.endRecording().toImage(100, 200);
  final png = await image.toByteData(format: ui.ImageByteFormat.png);
  final file = File('${Directory.systemTemp.createTempSync('framer').path}/tall.png');
  await file.writeAsBytes(png!.buffer.asUint8List());
  return file.path;
}

/// The scale and offset the photo is drawn with.
(double, Offset) _placement(WidgetTester t) {
  final scale = t.widget<Transform>(
    find.descendant(of: find.byType(PhotoFramer), matching: find.byType(Transform)).last,
  );
  final move = t.widget<Transform>(
    find.descendant(of: find.byType(PhotoFramer), matching: find.byType(Transform)).first,
  );
  return (
    scale.transform.getMaxScaleOnAxis(),
    Offset(move.transform.getTranslation().x, move.transform.getTranslation().y),
  );
}

void main() {
  testWidgets('pinch and drag work on the photo inside a scrolling page', (t) async {
    final path = await t.runAsync(_tallPhoto);
    final scroll = ScrollController();
    await t.pumpWidget(
      MaterialApp(
        home: ListView(
          controller: scroll,
          children: [
            SizedBox.square(dimension: 300, child: PhotoFramer(path: path!)),
            const SizedBox(height: 2000),
          ],
        ),
      ),
    );
    for (
      var i = 0;
      i < 100 && t.widget<Transform>(find.byType(Transform).last).transform.getMaxScaleOnAxis() == 1;
      i++
    ) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await t.pump();
    }

    // Starts filling the square: a 1:2 photo is drawn at 2x "fits".
    expect(_placement(t).$1, closeTo(2, 0.01));

    // Pinch in: smaller, down to all of it showing.
    final centre = t.getCenter(find.byType(PhotoFramer));
    final a = await t.startGesture(centre + const Offset(-80, 0));
    final b = await t.startGesture(centre + const Offset(80, 0), pointer: 2);
    for (var i = 0; i < 10; i++) {
      await a.moveBy(const Offset(6, 0));
      await b.moveBy(const Offset(-6, 0));
      await t.pump();
    }
    await a.up();
    await b.up();
    await t.pump();
    expect(_placement(t).$1, lessThan(1.5), reason: 'pinched smaller');
    expect(scroll.offset, 0, reason: 'the page did not scroll');

    // Drag up on the photo: the photo moves, the page doesn't.
    await t.timedDrag(find.byType(PhotoFramer), const Offset(0, -120), const Duration(milliseconds: 400));
    await t.pump();
    expect(scroll.offset, 0);

    // Double-tap: back to filling the square.
    await t.tapAt(centre);
    await t.pump(const Duration(milliseconds: 100));
    await t.tapAt(centre);
    await t.pump();
    expect(_placement(t).$1, closeTo(2, 0.01));

    // Pinch out and drag: moves, but never leaves a gap at the edges.
    final c = await t.startGesture(centre + const Offset(-20, 0));
    final d = await t.startGesture(centre + const Offset(20, 0), pointer: 4);
    for (var i = 0; i < 10; i++) {
      await c.moveBy(const Offset(-8, 20));
      await d.moveBy(const Offset(8, 20));
      await t.pump();
    }
    await c.up();
    await d.up();
    await t.pump();
    final (scale, offset) = _placement(t);
    expect(scale, greaterThan(2));
    // Drawn 150 wide at scale 1 (300 square, 1:2): the edge stays outside the square.
    expect(offset.dx.abs(), lessThanOrEqualTo((150 * scale - 300) / 2 + 0.01));
    expect(offset.dy.abs(), lessThanOrEqualTo((300 * scale - 300) / 2 + 0.01));
    expect(offset.dy, greaterThan(0), reason: 'dragged down');
  });

  testWidgets('a quarter turn lays a tall photo on its side, filling the square', (t) async {
    final path = await t.runAsync(_tallPhoto);
    final key = GlobalKey<PhotoFramerState>();
    await t.pumpWidget(
      MaterialApp(
        home: Center(
          child: SizedBox.square(
            dimension: 300,
            child: PhotoFramer(key: key, path: path!),
          ),
        ),
      ),
    );
    for (var i = 0; i < 100 && _placement(t).$1 == 1; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await t.pump();
    }
    Size photo() => t.getSize(find.descendant(of: find.byType(PhotoFramer), matching: find.byType(RotatedBox)).last);
    expect(photo(), const Size(150, 300));

    key.currentState!.rotate();
    await t.pump();
    expect(photo(), const Size(300, 150), reason: 'on its side');
    expect(_placement(t).$1, closeTo(2, 0.01), reason: 'still fills the square');
    expect(_placement(t).$2, Offset.zero);

    for (var i = 0; i < 3; i++) {
      key.currentState!.rotate();
    }
    await t.pump();
    expect(photo(), const Size(150, 300), reason: 'four turns: back as it was');
  });

  testWidgets('a smaller square keeps the photo in the same place', (t) async {
    final path = await t.runAsync(_tallPhoto);
    Widget at(double side) => MaterialApp(
      home: Center(
        child: SizedBox.square(
          dimension: side,
          child: PhotoFramer(path: path!),
        ),
      ),
    );
    await t.pumpWidget(at(300));
    for (var i = 0; i < 100 && _placement(t).$1 == 1; i++) {
      await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
      await t.pump();
    }
    await t.timedDrag(find.byType(PhotoFramer), const Offset(0, -100), const Duration(milliseconds: 400));
    await t.pump();
    final before = _placement(t).$2;
    expect(before.dy, lessThan(-50));

    await t.pumpWidget(at(150));
    final (scale, after) = _placement(t);
    expect(after.dy, closeTo(before.dy / 2, 0.01));
    expect(scale, closeTo(2, 0.01));
  });
}
