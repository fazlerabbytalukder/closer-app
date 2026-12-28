import 'dart:ui';

/// One shape of a plant drawing, on a 120 × 120 canvas: a filled path, or a
/// line when `stroke` isn't 0. A `leaf` is placed as (x, y, degrees, scale x,
/// scale y).
typedef PlantLayer = ({String path, Color color, double stroke, (double, double, double, double, double)? leaf});

/// The plant drawings, shape for shape the same as the home-screen widget's
/// (`android/app/src/main/res/drawable/plant_stage_*.xml` and
/// `plant_wilted_*.xml`). test/plant_art_test.dart checks that they match.
///
/// `plant` is behind the pot, `pot` in front of it; `seed` lies on the soil.
({List<PlantLayer> plant, List<PlantLayer> pot, List<PlantLayer> seed}) plantDrawing(
  int stage, {
  required bool wilted,
}) => (
  plant: (wilted ? _wilted : _healthy)[stage],
  pot: wilted ? _wiltedPot : _healthyPot,
  seed: stage == 0 ? _seed : const [],
);

const plantShadow = 'M30,114 a30,4 0 1,0 60,0 a30,4 0 1,0 -60,0 Z';

const _leafShape = 'M0,0 C5,-9 17,-10 24,-1 C17,6 6,6 0,0 Z';
const _veinShape = 'M1,0 C8,-2 15,-2 22,-1';

PlantLayer _fill(int color, String path) => (path: path, color: Color(color), stroke: 0, leaf: null);

PlantLayer _line(int color, double stroke, String path) =>
    (path: path, color: Color(color), stroke: stroke, leaf: null);

List<PlantLayer> _leaf(double x, double y, double angle, double sx, double sy, {bool wilted = false}) => [
  (path: _leafShape, color: Color(wilted ? 0xFFB3A55C : 0xFF5DBB63), stroke: 0, leaf: (x, y, angle, sx, sy)),
  (path: _veinShape, color: Color(wilted ? 0xFF8F8445 : 0xFF3F9A4A), stroke: 1.2, leaf: (x, y, angle, sx, sy)),
];

final List<List<PlantLayer>> _healthy = [
  [],
  [_line(0xFF4A9E52, 3.5, 'M60,73 Q60.4,66.5 62.0,60'), ..._leaf(62, 60, -20, 0.45, 0.45)],
  [_line(0xFF4A9E52, 3.5, 'M60,73 Q60.4,62.5 62.0,52'), ..._leaf(61.3, 56, -20, 0.6, 0.6)],
  [
    _line(0xFF4A9E52, 3.5, 'M60,73 Q60.4,58.5 62.0,44'),
    ..._leaf(60.4, 60, -20, 0.75, 0.75),
    ..._leaf(60.4, 57, 20, -0.64, 0.64),
    ..._leaf(61.5, 48, 20, -0.55, 0.55),
  ],
  [
    _line(0xFF4A9E52, 3.5, 'M60,73 Q60.4,54.5 62.0,36'),
    ..._leaf(60.2, 62, -20, 0.85, 0.85),
    ..._leaf(60.2, 59, 20, -0.72, 0.72),
    ..._leaf(60.8, 50, 20, -0.7, 0.7),
    ..._leaf(61.6, 40, -20, 0.5, 0.5),
    _fill(0xFF5DBB63, 'M58.5,34.0 a3.5,3.5 0 1,0 7.0,0 a3.5,3.5 0 1,0 -7.0,0 Z'),
  ],
  [
    _line(0xFF4A9E52, 3.5, 'M60,73 Q60.4,51.5 62.0,30'),
    ..._leaf(60.1, 62, -20, 0.95, 0.95),
    ..._leaf(60.1, 59, 20, -0.81, 0.81),
    ..._leaf(60.5, 52, 20, -0.8, 0.8),
    ..._leaf(61, 42, -20, 0.65, 0.65),
    ..._leaf(61.6, 34, 20, -0.45, 0.45),
    _fill(0xFF5DBB63, 'M58.5,28.0 a3.5,3.5 0 1,0 7.0,0 a3.5,3.5 0 1,0 -7.0,0 Z'),
  ],
  [
    _line(0xFF4A9E52, 3.5, 'M60,73 Q60.4,49.5 62.0,26'),
    ..._leaf(60.1, 62, -20, 1, 1),
    ..._leaf(60.1, 59, 20, -0.85, 0.85),
    ..._leaf(60.4, 52, 20, -0.85, 0.85),
    ..._leaf(60.9, 42, -20, 0.7, 0.7),
    ..._leaf(61.5, 32, 20, -0.5, 0.5),
    _fill(0xFFFF8FA6, 'M57.0,22.0 a5.0,5.0 0 1,0 10.0,0 a5.0,5.0 0 1,0 -10.0,0 Z'),
    _fill(0xFF5DBB63, 'M57,24 Q62,29 67,24 Q62,26 57,24 Z'),
  ],
  [
    _line(0xFF4A9E52, 3.5, 'M60,73 Q60.4,47.5 62.0,22'),
    ..._leaf(60.1, 63, -20, 1.05, 1.05),
    ..._leaf(60.1, 60, 20, -0.89, 0.89),
    ..._leaf(60.3, 53, 20, -0.9, 0.9),
    ..._leaf(60.7, 43, -20, 0.75, 0.75),
    ..._leaf(61.2, 34, 20, -0.55, 0.55),
    _fill(0xFFFF8FA6, 'M56.9,10.0 a5.1,5.1 0 1,0 10.2,0 a5.1,5.1 0 1,0 -10.2,0 Z'),
    _fill(0xFFFF8FA6, 'M62.6,14.1 a5.1,5.1 0 1,0 10.2,0 a5.1,5.1 0 1,0 -10.2,0 Z'),
    _fill(0xFFFF8FA6, 'M60.4,20.9 a5.1,5.1 0 1,0 10.2,0 a5.1,5.1 0 1,0 -10.2,0 Z'),
    _fill(0xFFFF8FA6, 'M53.4,20.9 a5.1,5.1 0 1,0 10.2,0 a5.1,5.1 0 1,0 -10.2,0 Z'),
    _fill(0xFFFF8FA6, 'M51.2,14.1 a5.1,5.1 0 1,0 10.2,0 a5.1,5.1 0 1,0 -10.2,0 Z'),
    _fill(0xFFFFD45C, 'M57.5,16.0 a4.5,4.5 0 1,0 9.0,0 a4.5,4.5 0 1,0 -9.0,0 Z'),
  ],
  [
    _line(0xFF4A9E52, 3.5, 'M60,73 Q60.4,46.5 62.0,20'),
    ..._leaf(60.1, 63, -20, 1.1, 1.1),
    ..._leaf(60.1, 60, 20, -0.94, 0.94),
    ..._leaf(60.3, 53, 20, -0.95, 0.95),
    ..._leaf(60.6, 43, -20, 0.8, 0.8),
    ..._leaf(61.1, 34, 20, -0.6, 0.6),
    _fill(0xFFFF8FA6, 'M56.0,6.0 a6.0,6.0 0 1,0 11.9,0 a6.0,6.0 0 1,0 -11.9,0 Z'),
    _fill(0xFFFF8FA6, 'M62.7,10.8 a6.0,6.0 0 1,0 11.9,0 a6.0,6.0 0 1,0 -11.9,0 Z'),
    _fill(0xFFFF8FA6, 'M60.2,18.7 a6.0,6.0 0 1,0 11.9,0 a6.0,6.0 0 1,0 -11.9,0 Z'),
    _fill(0xFFFF8FA6, 'M51.9,18.7 a6.0,6.0 0 1,0 11.9,0 a6.0,6.0 0 1,0 -11.9,0 Z'),
    _fill(0xFFFF8FA6, 'M49.4,10.8 a6.0,6.0 0 1,0 11.9,0 a6.0,6.0 0 1,0 -11.9,0 Z'),
    _fill(0xFFFFD45C, 'M56.8,13.0 a5.2,5.2 0 1,0 10.5,0 a5.2,5.2 0 1,0 -10.5,0 Z'),
    _line(0xFF4A9E52, 2.5, 'M61,34 Q50,30 45,24'),
    _line(0xFF4A9E52, 2.5, 'M62,40 Q74,38 79,30'),
    _fill(0xFFFF8FA6, 'M40.8,17.0 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFFF8FA6, 'M45.5,20.5 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFFF8FA6, 'M43.7,26.0 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFFF8FA6, 'M37.8,26.0 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFFF8FA6, 'M36.0,20.5 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFFFD45C, 'M41.2,22.0 a3.8,3.8 0 1,0 7.5,0 a3.8,3.8 0 1,0 -7.5,0 Z'),
    _fill(0xFFFF8FA6, 'M74.8,23.0 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFFF8FA6, 'M79.5,26.5 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFFF8FA6, 'M77.7,32.0 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFFF8FA6, 'M71.8,32.0 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFFF8FA6, 'M70.0,26.5 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFFFD45C, 'M75.2,28.0 a3.8,3.8 0 1,0 7.5,0 a3.8,3.8 0 1,0 -7.5,0 Z'),
  ],
];

final List<List<PlantLayer>> _wilted = [
  [],
  [_line(0xFF9C8F4E, 3.5, 'M60,73 Q61.8,68.5 69.0,64'), ..._leaf(69, 64, 35, 0.45, 0.45, wilted: true)],
  [_line(0xFF9C8F4E, 3.5, 'M60,73 Q61.8,64.5 69.0,56'), ..._leaf(69, 56, 35, 0.6, 0.6, wilted: true)],
  [
    _line(0xFF9C8F4E, 3.5, 'M60,73 Q61.8,60.5 69.0,48'),
    ..._leaf(62.4, 60, 35, 0.75, 0.75, wilted: true),
    ..._leaf(62.4, 57, -35, -0.64, 0.64, wilted: true),
    ..._leaf(69, 48, -35, -0.55, 0.55, wilted: true),
  ],
  [
    _line(0xFF9C8F4E, 3.5, 'M60,73 Q61.8,56.5 69.0,40'),
    ..._leaf(61, 62, 35, 0.85, 0.85, wilted: true),
    ..._leaf(61, 59, -35, -0.72, 0.72, wilted: true),
    ..._leaf(64.4, 50, -35, -0.7, 0.7, wilted: true),
    ..._leaf(69, 40, 35, 0.5, 0.5, wilted: true),
    _fill(0xFFB3A55C, 'M65.5,38.0 a3.5,3.5 0 1,0 7.0,0 a3.5,3.5 0 1,0 -7.0,0 Z'),
  ],
  [
    _line(0xFF9C8F4E, 3.5, 'M60,73 Q61.8,53.5 69.0,34'),
    ..._leaf(60.7, 62, 35, 0.95, 0.95, wilted: true),
    ..._leaf(60.7, 59, -35, -0.81, 0.81, wilted: true),
    ..._leaf(62.6, 52, -35, -0.8, 0.8, wilted: true),
    ..._leaf(65.7, 42, 35, 0.65, 0.65, wilted: true),
    ..._leaf(69, 34, -35, -0.45, 0.45, wilted: true),
    _fill(0xFFB3A55C, 'M65.5,32.0 a3.5,3.5 0 1,0 7.0,0 a3.5,3.5 0 1,0 -7.0,0 Z'),
  ],
  [
    _line(0xFF9C8F4E, 3.5, 'M60,73 Q61.8,51.5 69.0,30'),
    ..._leaf(60.6, 62, 35, 1, 1, wilted: true),
    ..._leaf(60.6, 59, -35, -0.85, 0.85, wilted: true),
    ..._leaf(62.1, 52, -35, -0.85, 0.85, wilted: true),
    ..._leaf(64.7, 42, 35, 0.7, 0.7, wilted: true),
    ..._leaf(68.2, 32, -35, -0.5, 0.5, wilted: true),
    _fill(0xFFD9AAB4, 'M64.0,26.0 a5.0,5.0 0 1,0 10.0,0 a5.0,5.0 0 1,0 -10.0,0 Z'),
    _fill(0xFFB3A55C, 'M64,28 Q69,33 74,28 Q69,30 64,28 Z'),
  ],
  [
    _line(0xFF9C8F4E, 3.5, 'M60,73 Q61.8,49.5 69.0,26'),
    ..._leaf(60.4, 63, 35, 1.05, 1.05, wilted: true),
    ..._leaf(60.4, 60, -35, -0.89, 0.89, wilted: true),
    ..._leaf(61.6, 53, -35, -0.9, 0.9, wilted: true),
    ..._leaf(63.7, 43, 35, 0.75, 0.75, wilted: true),
    ..._leaf(66.2, 34, -35, -0.55, 0.55, wilted: true),
    _fill(0xFFD9AAB4, 'M63.9,14.0 a5.1,5.1 0 1,0 10.2,0 a5.1,5.1 0 1,0 -10.2,0 Z'),
    _fill(0xFFD9AAB4, 'M69.6,18.1 a5.1,5.1 0 1,0 10.2,0 a5.1,5.1 0 1,0 -10.2,0 Z'),
    _fill(0xFFD9AAB4, 'M67.4,24.9 a5.1,5.1 0 1,0 10.2,0 a5.1,5.1 0 1,0 -10.2,0 Z'),
    _fill(0xFFD9AAB4, 'M60.4,24.9 a5.1,5.1 0 1,0 10.2,0 a5.1,5.1 0 1,0 -10.2,0 Z'),
    _fill(0xFFD9AAB4, 'M58.2,18.1 a5.1,5.1 0 1,0 10.2,0 a5.1,5.1 0 1,0 -10.2,0 Z'),
    _fill(0xFFE0C27A, 'M64.5,20.0 a4.5,4.5 0 1,0 9.0,0 a4.5,4.5 0 1,0 -9.0,0 Z'),
  ],
  [
    _line(0xFF9C8F4E, 3.5, 'M60,73 Q61.8,48.5 69.0,24'),
    ..._leaf(60.4, 63, 35, 1.1, 1.1, wilted: true),
    ..._leaf(60.4, 60, -35, -0.94, 0.94, wilted: true),
    ..._leaf(61.5, 53, -35, -0.95, 0.95, wilted: true),
    ..._leaf(63.4, 43, 35, 0.8, 0.8, wilted: true),
    ..._leaf(65.7, 34, -35, -0.6, 0.6, wilted: true),
    _fill(0xFFD9AAB4, 'M63.0,10.0 a6.0,6.0 0 1,0 11.9,0 a6.0,6.0 0 1,0 -11.9,0 Z'),
    _fill(0xFFD9AAB4, 'M69.7,14.8 a6.0,6.0 0 1,0 11.9,0 a6.0,6.0 0 1,0 -11.9,0 Z'),
    _fill(0xFFD9AAB4, 'M67.2,22.7 a6.0,6.0 0 1,0 11.9,0 a6.0,6.0 0 1,0 -11.9,0 Z'),
    _fill(0xFFD9AAB4, 'M58.9,22.7 a6.0,6.0 0 1,0 11.9,0 a6.0,6.0 0 1,0 -11.9,0 Z'),
    _fill(0xFFD9AAB4, 'M56.4,14.8 a6.0,6.0 0 1,0 11.9,0 a6.0,6.0 0 1,0 -11.9,0 Z'),
    _fill(0xFFE0C27A, 'M63.8,17.0 a5.2,5.2 0 1,0 10.5,0 a5.2,5.2 0 1,0 -10.5,0 Z'),
    _line(0xFF9C8F4E, 2.5, 'M68,38 Q57,34 52,28'),
    _line(0xFF9C8F4E, 2.5, 'M69,44 Q81,42 86,34'),
    _fill(0xFFD9AAB4, 'M47.8,21.0 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFD9AAB4, 'M52.5,24.5 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFD9AAB4, 'M50.7,30.0 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFD9AAB4, 'M44.8,30.0 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFD9AAB4, 'M43.0,24.5 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFE0C27A, 'M48.2,26.0 a3.8,3.8 0 1,0 7.5,0 a3.8,3.8 0 1,0 -7.5,0 Z'),
    _fill(0xFFD9AAB4, 'M81.8,27.0 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFD9AAB4, 'M86.5,30.5 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFD9AAB4, 'M84.7,36.0 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFD9AAB4, 'M78.8,36.0 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFD9AAB4, 'M77.0,30.5 a4.2,4.2 0 1,0 8.5,0 a4.2,4.2 0 1,0 -8.5,0 Z'),
    _fill(0xFFE0C27A, 'M82.2,32.0 a3.8,3.8 0 1,0 7.5,0 a3.8,3.8 0 1,0 -7.5,0 Z'),
  ],
];

final List<PlantLayer> _healthyPot = [
  _fill(0xFFD9774B, 'M31,78 L89,78 L81,112 Q80,115 77,115 L43,115 Q40,115 39,112 Z'),
  _fill(0xFFC4643A, 'M33,86 L87,86 L86,90 L34,90 Z'),
  _fill(0xFFE8895C, 'M27,70 L93,70 Q95,70 95,72 L95,78 Q95,80 93,80 L27,80 Q25,80 25,78 L25,72 Q25,70 27,70 Z'),
  _fill(0xFF6B4A3A, 'M30,70 Q60,64 90,70 Z'),
  _fill(0xFF5A3326, 'M48.2,96.0 a1.8,1.8 0 1,0 3.6,0 a1.8,1.8 0 1,0 -3.6,0 Z'),
  _fill(0xFF5A3326, 'M68.2,96.0 a1.8,1.8 0 1,0 3.6,0 a1.8,1.8 0 1,0 -3.6,0 Z'),
  _line(0xFF5A3326, 1.6, 'M55,101 Q60,105 65,101'),
  _fill(0x66FF8FA6, 'M42.5,101.0 a2.5,2.5 0 1,0 5.0,0 a2.5,2.5 0 1,0 -5.0,0 Z'),
  _fill(0x66FF8FA6, 'M72.5,101.0 a2.5,2.5 0 1,0 5.0,0 a2.5,2.5 0 1,0 -5.0,0 Z'),
];

final List<PlantLayer> _wiltedPot = [
  _fill(0xFFD9774B, 'M31,78 L89,78 L81,112 Q80,115 77,115 L43,115 Q40,115 39,112 Z'),
  _fill(0xFFC4643A, 'M33,86 L87,86 L86,90 L34,90 Z'),
  _fill(0xFFE8895C, 'M27,70 L93,70 Q95,70 95,72 L95,78 Q95,80 93,80 L27,80 Q25,80 25,78 L25,72 Q25,70 27,70 Z'),
  _fill(0xFF8A6A55, 'M30,70 Q60,64 90,70 Z'),
  _fill(0xFF5A3326, 'M48.2,96.0 a1.8,1.8 0 1,0 3.6,0 a1.8,1.8 0 1,0 -3.6,0 Z'),
  _fill(0xFF5A3326, 'M68.2,96.0 a1.8,1.8 0 1,0 3.6,0 a1.8,1.8 0 1,0 -3.6,0 Z'),
  _line(0xFF5A3326, 1.6, 'M55,104 Q60,100 65,104'),
];

final List<PlantLayer> _seed = [
  _fill(0xFFA0703F, 'M54,68 Q60,58 66,68 Q60,71 54,68 Z'),
  _line(0xFF7A5230, 1, 'M60,62 L60,67'),
];
