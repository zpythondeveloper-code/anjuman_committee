import 'dart:math';
import 'package:flutter/material.dart';

class ChristmasTreePainter extends CustomPainter {
  final double blink;
  final double rotateStar;

  ChristmasTreePainter(this.blink, this.rotateStar);

  @override
  void paint(Canvas canvas, Size size) {
    final treePaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.green.shade900,
          Colors.green.shade600,
          Colors.green.shade400,
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Offset.zero & size);

    Path layer(double topY, double bottomY) => Path()
      ..moveTo(size.width / 2, topY)
      ..lineTo(0, bottomY)
      ..lineTo(size.width, bottomY)
      ..close();

    canvas.drawPath(layer(0, size.height * 0.35), treePaint);
    canvas.drawPath(layer(40, size.height * 0.55), treePaint);
    canvas.drawPath(layer(80, size.height * 0.78), treePaint);

    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.42, size.height * 0.78,
          size.width * 0.16, size.height * 0.22),
      Paint()..color = Colors.brown,
    );

    // Rotating star
    canvas.save();
    canvas.translate(size.width / 2, -10);
    canvas.rotate(rotateStar * pi * 2);

    final starPaint = Paint()
      ..color = Colors.yellow.withOpacity(0.7 + blink * 0.3);

    canvas.drawCircle(const Offset(0, 0), 15, starPaint);
    canvas.restore();

    // Blinking lights
    final lightColors = [
      Colors.red,
      Colors.blue,
      Colors.yellow,
      Colors.orange,
      Colors.pink,
      Colors.white,
      Colors.cyan,
    ];

    for (int i = 0; i < 12; i++) {
      final paint = Paint()
        ..color =
        lightColors[i % lightColors.length].withOpacity(0.5 + blink * 0.5);

      canvas.drawCircle(
        Offset(size.width * (0.2 + (i % 3) * 0.3),
            size.height * (0.22 + (i * 0.06))),
        6,
        paint,
      );
    }

    // Garland curve
    final garland = Paint()
      ..color = Colors.yellow.withOpacity(0.6)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    Path garlandPath = Path();
    for (double y = 70; y < size.height * 0.75; y += 35) {
      garlandPath.moveTo(20, y);
      for (double x = 20; x < size.width - 20; x += 10) {
        garlandPath.lineTo(
          x,
          y + sin((x / 20) + (blink * 6)) * 6,
        );
      }
    }
    canvas.drawPath(garlandPath, garland);
  }

  @override
  bool shouldRepaint(covariant ChristmasTreePainter oldDelegate) => true;
}
