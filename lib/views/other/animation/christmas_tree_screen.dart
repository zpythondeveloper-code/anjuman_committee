import 'package:flutter/material.dart';

import '../../../widget/animated_widget/christmas_tree_animated.dart';
import 'glow_effect_animation_screen.dart';

class ChristmasTreeScreen extends StatelessWidget {
  const ChristmasTreeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: GlowEffectAnimationScreen(child: const ChristmasTreeAnimated()),
      ),
    );
  }
}
