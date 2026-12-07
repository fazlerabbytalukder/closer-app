import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// The chosen photo in its square frame, the way it lands on the widget:
/// pinch to make it bigger or smaller, drag to move it, double-tap to switch
/// between filling the square and showing all of it, [PhotoFramerState.rotate]
/// for a quarter turn. While a finger is down a thirds grid helps line it up
/// (it can't be sent: sending needs a tap elsewhere). What's on screen is
/// what's sent (the frame is captured).
///
/// Zoomed out past the edges, the rest of the square is the same photo,
/// blurred, so the widget never shows empty bars.
class PhotoFramer extends StatefulWidget {
  const PhotoFramer({required this.path, super.key});

  final String path;

  @override
  State<PhotoFramer> createState() => PhotoFramerState();
}

class PhotoFramerState extends State<PhotoFramer> {
  /// Width / height of the file, once it has loaded.
  double? _loaded;

  /// Quarter turns clockwise.
  int _turns = 0;

  /// Width / height as shown (a quarter turn swaps them).
  double? get _aspect {
    final a = _loaded;
    return a == null || _turns.isEven ? a : 1 / a;
  }

  /// The photo is being moved or pinched: show the grid.
  bool _touching = false;
  ImageStream? _stream;
  ImageStreamListener? _listener;

  /// 1 = the whole photo fits in the square; [_fill] = it covers the square.
  double _scale = 1;

  /// The photo's centre from the square's centre, in logical pixels.
  Offset _offset = Offset.zero;
  bool _placed = false;

  /// The square's side [_offset] was set for: if it changes, the photo
  /// keeps its place.
  double? _side;

  /// A quick tap that didn't move, and when the last one ended (double-tap).
  double _moved = 0;
  DateTime _downAt = DateTime(0);
  DateTime? _lastTap;

  double _startScale = 1;
  Offset _startOffset = Offset.zero;
  Offset _startFocal = Offset.zero;

  static const _maxZoom = 5.0;

  late final FileImage _image = FileImage(File(widget.path));

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_stream != null) return;
    _stream = _image.resolve(createLocalImageConfiguration(context));
    _listener = ImageStreamListener((info, _) {
      if (!mounted) return;
      setState(() => _loaded = info.image.width / info.image.height);
    });
    _stream!.addListener(_listener!);
  }

  @override
  void dispose() {
    if (_listener != null) _stream?.removeListener(_listener!);
    super.dispose();
  }

  /// How much bigger than "fits" the photo is when it just covers the square.
  double get _fill {
    final a = _aspect ?? 1;
    return a >= 1 ? a : 1 / a;
  }

  /// The photo at scale 1 (fits inside a square of [side]).
  Size _fitted(double side) {
    final a = _aspect ?? 1;
    return a >= 1 ? Size(side, side / a) : Size(side * a, side);
  }

  /// Keeps the photo from sliding off: a side bigger than the square can't
  /// show a gap on that side; a smaller one stays centred.
  Offset _clamp(Offset o, double scale, double side) {
    final shown = _fitted(side) * scale;
    final maxX = math.max<double>(0, (shown.width - side) / 2);
    final maxY = math.max<double>(0, (shown.height - side) / 2);
    return Offset(o.dx.clamp(-maxX, maxX), o.dy.clamp(-maxY, maxY));
  }

  /// A quarter turn clockwise; starts filling the square again.
  void rotate() {
    unawaited(HapticFeedback.selectionClick());
    setState(() {
      _turns = (_turns + 1) % 4;
      _scale = _fill;
      _offset = Offset.zero;
    });
  }

  void _toggle(double side) {
    unawaited(HapticFeedback.lightImpact());
    setState(() {
      _scale = (_scale - _fill).abs() < 0.01 ? 1 : _fill;
      _offset = _clamp(Offset.zero, _scale, side);
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final side = c.maxWidth;
        final was = _side;
        if (was != null && was != side && was > 0) _offset = _offset * (side / was);
        _side = side;
        if (_aspect != null && !_placed) {
          // Starts filling the square, as before.
          _placed = true;
          _scale = _fill;
        }
        final fitted = _fitted(side);
        return RawGestureDetector(
          behavior: HitTestBehavior.opaque,
          gestures: {
            _EagerScaleRecognizer: GestureRecognizerFactoryWithHandlers<_EagerScaleRecognizer>(
              _EagerScaleRecognizer.new,
              (r) => r
                ..onStart = (d) {
                  _moved = 0;
                  _downAt = DateTime.now();
                  _startScale = _scale;
                  _startOffset = _offset;
                  _startFocal = d.localFocalPoint - Offset(side / 2, side / 2);
                }
                ..onEnd = (d) {
                  if (d.pointerCount == 0) setState(() => _touching = false);
                  final quick = DateTime.now().difference(_downAt) < const Duration(milliseconds: 250);
                  if (!quick || _moved > 12 || d.pointerCount > 0) {
                    _lastTap = null;
                    return;
                  }
                  final now = DateTime.now();
                  if (_lastTap != null && now.difference(_lastTap!) < const Duration(milliseconds: 350)) {
                    _lastTap = null;
                    _toggle(side);
                  } else {
                    _lastTap = now;
                  }
                }
                ..onUpdate = (d) => setState(() {
                  _moved += d.focalPointDelta.distance;
                  // Not for a tap (double-tap would flash it).
                  _touching = _moved > 12 || d.pointerCount > 1;
                  final scale = (_startScale * d.scale).clamp(1.0, _fill * _maxZoom);
                  // The point of the photo under the fingers stays under them.
                  final focal = d.localFocalPoint - Offset(side / 2, side / 2);
                  final o = focal - (_startFocal - _startOffset) * (scale / _startScale);
                  _scale = scale;
                  _offset = _clamp(o, scale, side);
                }),
            ),
          },
          child: ClipRect(
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Behind a zoomed-out photo: itself, blurred.
                ImageFiltered(
                  imageFilter: ui.ImageFilter.blur(sigmaX: 24, sigmaY: 24, tileMode: TileMode.clamp),
                  child: RotatedBox(
                    quarterTurns: _turns,
                    child: Image(image: _image, fit: BoxFit.cover),
                  ),
                ),
                Center(
                  child: Transform.translate(
                    offset: _offset,
                    child: Transform.scale(
                      scale: _scale,
                      child: SizedBox.fromSize(
                        size: fitted,
                        child: RotatedBox(
                          quarterTurns: _turns,
                          child: Image(image: _image, fit: BoxFit.fill),
                        ),
                      ),
                    ),
                  ),
                ),
                if (_touching) const IgnorePointer(child: CustomPaint(painter: _ThirdsGrid())),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// A pinch / drag on the photo is the photo's: it wins straight away, so
/// the page doesn't scroll instead (scroll from outside the photo).
class _EagerScaleRecognizer extends ScaleGestureRecognizer {
  _EagerScaleRecognizer() : super(dragStartBehavior: DragStartBehavior.down);

  @override
  void addAllowedPointer(PointerDownEvent event) {
    super.addAllowedPointer(event);
    resolve(GestureDisposition.accepted);
  }
}

/// Lines at the thirds, to line the photo up.
class _ThirdsGrid extends CustomPainter {
  const _ThirdsGrid();

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()
      ..color = const Color(0x99FFFFFF)
      ..strokeWidth = 1;
    for (var i = 1; i < 3; i++) {
      final x = size.width * i / 3;
      final y = size.height * i / 3;
      canvas
        ..drawLine(Offset(x, 0), Offset(x, size.height), line)
        ..drawLine(Offset(0, y), Offset(size.width, y), line);
    }
  }

  @override
  bool shouldRepaint(_ThirdsGrid old) => false;
}
