import 'dart:io';

import 'package:closer_app/core/ui/plant_drawings.dart';
import 'package:flutter_test/flutter_test.dart';

/// Every shape of a widget drawing as "path|colour|line width|placement".
List<String> _fromXml(String name) {
  final xml = File('android/app/src/main/res/drawable/$name.xml').readAsStringSync();
  String? attr(String tag, String key) => RegExp('android:$key="([^"]*)"').firstMatch(tag)?[1];
  final out = <String>[];
  var leaf = '';
  for (final m in RegExp('<(/?)(group|path)([^>]*)>').allMatches(xml)) {
    final tag = m[3]!;
    if (m[2] == 'group') {
      leaf = m[1] == '/'
          ? ''
          : [
              for (final k in ['translateX', 'translateY', 'rotation', 'scaleX', 'scaleY']) double.parse(attr(tag, k)!),
            ].join(',');
    } else {
      final color = (attr(tag, 'fillColor') ?? attr(tag, 'strokeColor'))!.substring(1).padLeft(8, 'F');
      out.add('${attr(tag, 'pathData')}|$color|${double.parse(attr(tag, 'strokeWidth') ?? '0')}|$leaf');
    }
  }
  return out;
}

String _line(PlantLayer l) {
  final leaf = switch (l.leaf) {
    null => '',
    (final x, final y, final angle, final sx, final sy) => [x, y, angle, sx, sy].join(','),
  };
  final color = l.color.toARGB32().toRadixString(16).toUpperCase().padLeft(8, '0');
  return '${l.path}|$color|${l.stroke}|$leaf';
}

void main() {
  test('the plant in the app is the same drawing as on the widget', () {
    for (final wilted in [false, true]) {
      for (var stage = 0; stage <= 8; stage++) {
        final d = plantDrawing(stage, wilted: wilted);
        final name = 'plant_${wilted ? 'wilted' : 'stage'}_$stage';
        expect(
          ['$plantShadow|22000000|0.0|', ...d.plant.map(_line), ...d.pot.map(_line), ...d.seed.map(_line)],
          _fromXml(name),
          reason: name,
        );
      }
    }
  });
}
