import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Snowflake {
  double x;
  double y;
  double speed;

  Snowflake(this.x, this.y, this.speed);
}

class SnowfallPainter extends CustomPainter {
  final List<Snowflake> snowFakes;

  SnowfallPainter(this.snowFakes);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.8);
    for (var flake in snowFakes) {
      canvas.drawCircle(Offset(flake.x, flake.y), 2, paint);
    }
  }

  @override
  bool shouldRepaint(covariant SnowfallPainter oldDelegate) => true;
}
