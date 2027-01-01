import 'dart:math' as math;

import 'package:closer_app/core/l10n/l10n.dart';
import 'package:closer_app/core/models/models.dart';
import 'package:closer_app/core/ui/plant_drawings.dart';
import 'package:material_ui/material_ui.dart';

/// The shared plant, drawn in code so it scales and animates smoothly. It's
/// the same drawing as on the home-screen widget.
/// Stage 0 = seed in a pot … stage 8 = big plant in full bloom.
class PlantArt extends StatelessWidget {
  const PlantArt({required this.stage, super.key, this.health = PlantHealth.healthy, this.size = 160, this.sway = 0});

  final int stage;
  final PlantHealth health;
  final double size;

  /// -1..1, used for a gentle idle sway animation.
  final double sway;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: health == PlantHealth.wilted
          ? context.l10n.plantArtWilted(context.l10n.digits(stage))
          : context.l10n.plantArt(context.l10n.digits(stage)),
      image: true,
      child: CustomPaint(
        size: Size.square(size),
        painter: _PlantPainter(stage.clamp(0, 8), health == PlantHealth.wilted, sway),
      ),
    );
  }
}

class _PlantPainter extends CustomPainter {
  _PlantPainter(this.stage, this.wilted, this.sway);

  final int stage;
  final bool wilted;
  final double sway;

  @override
  void paint(Canvas canvas, Size size) {
    final drawing = plantDrawing(stage, wilted: wilted);
    canvas
      ..save()
      ..scale(size.width / 120, size.height / 120)
      ..drawPath(_pathOf(plantShadow), Paint()..color = const Color(0x22000000))
      ..save();
    if (sway != 0) {
      // Leans over from the soil (y = 73): the top moves the most.
      canvas
        ..translate(0, 73)
        ..skew(-sway * 0.06, 0)
        ..translate(0, -73);
    }
    for (final l in drawing.plant) {
      _draw(canvas, l);
    }
    canvas.restore();
    for (final l in drawing.pot) {
      _draw(canvas, l);
    }
    for (final l in drawing.seed) {
      _draw(canvas, l);
    }
    canvas.restore();
  }

  void _draw(Canvas canvas, PlantLayer layer) {
    final paint = Paint()..color = layer.color;
    if (layer.stroke > 0) {
      paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = layer.stroke
        ..strokeCap = StrokeCap.round;
    }
    canvas.save();
    if (layer.leaf case (final x, final y, final angle, final sx, final sy)) {
      canvas
        ..translate(x, y)
        ..rotate(angle * math.pi / 180)
        ..scale(sx, sy);
    }
    canvas
      ..drawPath(_pathOf(layer.path), paint)
      ..restore();
  }

  @override
  bool shouldRepaint(_PlantPainter old) => old.stage != stage || old.wilted != wilted || old.sway != sway;
}

final _paths = <String, Path>{};
final _token = RegExp('([MLQCaZ])([^MLQCaZ]*)');
final _number = RegExp(r'-?\d+(?:\.\d+)?');

/// Reads the few path commands the plant drawings use. An `a` is always the
/// first or second half of an oval.
Path _pathOf(String data) => _paths.putIfAbsent(data, () {
  final path = Path();
  var at = Offset.zero;
  for (final m in _token.allMatches(data)) {
    final n = [for (final v in _number.allMatches(m[2]!)) double.parse(v[0]!)];
    switch (m[1]) {
      case 'M':
        path.moveTo(n[0], n[1]);
        at = Offset(n[0], n[1]);
      case 'L':
        path.lineTo(n[0], n[1]);
        at = Offset(n[0], n[1]);
      case 'Q':
        path.quadraticBezierTo(n[0], n[1], n[2], n[3]);
        at = Offset(n[2], n[3]);
      case 'C':
        for (var i = 0; i < n.length; i += 6) {
          path.cubicTo(n[i], n[i + 1], n[i + 2], n[i + 3], n[i + 4], n[i + 5]);
        }
        at = Offset(n[n.length - 2], n[n.length - 1]);
      case 'a':
        at += Offset(n[5], n[6]);
        path.arcToPoint(at, radius: Radius.elliptical(n[0], n[1]), clockwise: false);
      case 'Z':
        path.close();
    }
  }
  return path;
});
