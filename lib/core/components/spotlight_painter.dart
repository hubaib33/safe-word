import 'package:flutter/material.dart';

class SpotlightPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.green.withOpacity(0.6),
          Colors.transparent,
        ],
        stops: const [0.3, 1.0],
      ).createShader(
          Rect.fromCircle(center: const Offset(100, 100), radius: 150));

    canvas.drawCircle(const Offset(100, 100), 150, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
