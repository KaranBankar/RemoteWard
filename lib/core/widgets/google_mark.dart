import 'dart:math' as math;

import 'package:flutter/material.dart';

class GoogleMark extends StatelessWidget {
  const GoogleMark({super.key, this.size = 20});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _GoogleLogoPainter()),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  static const _blue = Color(0xFF4285F4);
  static const _red = Color(0xFFEA4335);
  static const _yellow = Color(0xFFFBBC05);
  static const _green = Color(0xFF34A853);

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = size.width * 0.21;
    final rect = Rect.fromLTWH(
      stroke / 2,
      stroke / 2,
      size.width - stroke,
      size.height - stroke,
    );

    Paint arcPaint(Color color) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.butt;

    canvas.drawArc(
      rect,
      -math.pi * 0.82,
      math.pi * 0.56,
      false,
      arcPaint(_red),
    );
    canvas.drawArc(
      rect,
      math.pi * 0.72,
      math.pi * 0.48,
      false,
      arcPaint(_yellow),
    );
    canvas.drawArc(
      rect,
      math.pi * 0.18,
      math.pi * 0.56,
      false,
      arcPaint(_green),
    );
    canvas.drawArc(
      rect,
      -math.pi * 0.04,
      math.pi * 0.24,
      false,
      arcPaint(_blue),
    );

    final barPaint = Paint()
      ..color = _blue
      ..style = PaintingStyle.fill;
    final barHeight = stroke * 0.96;
    canvas.drawRect(
      Rect.fromLTWH(
        size.width * 0.51,
        (size.height - barHeight) / 2,
        size.width * 0.49,
        barHeight,
      ),
      barPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
