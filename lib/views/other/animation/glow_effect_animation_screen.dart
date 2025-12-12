import 'dart:ui';
import 'package:flutter/material.dart';

class GlowEffectAnimationScreen extends StatelessWidget {
  final Widget child;
  const GlowEffectAnimationScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: ColorFiltered(
              colorFilter: const ColorFilter.matrix([
                1.0, 0,   0,   0, 0,// red
                0,   1.0, 0,   0, 0,// green
                0,   0,   1.0, 0, 0,// blue
                0,   0,   0,   1, 0,
              ]),
              child: child,
            ),
          ),
        ),
        child,
      ],
    );
  }
}
