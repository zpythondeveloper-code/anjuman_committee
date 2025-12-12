import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import '../../core/helper/custom_painter/christmas_tree_painter.dart';
import '../../core/helper/custom_painter/snowfall_painter.dart';

class ChristmasTreeAnimated extends StatefulWidget {
  const ChristmasTreeAnimated({super.key});

  @override
  State<ChristmasTreeAnimated> createState() => _ChristmasTreeAnimatedState();
}

class _ChristmasTreeAnimatedState extends State<ChristmasTreeAnimated>
    with TickerProviderStateMixin {
  late AnimationController blinkController;
  late AnimationController starController;

  final player = AudioPlayer();
  final List<Snowflake> flakes = List.generate(
    90,
    (i) => Snowflake(50 + i * 4, (i * 15).toDouble(), 1 + (i % 5) * 0.8),
  );

  @override
  void initState() {
    super.initState();
    blinkController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    starController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();

    _playMusic();
    _snowLoop();
  }

  Future<void> _playMusic() async {
    await player.setReleaseMode(ReleaseMode.loop);
    //await player.play(AssetSource("audio/christmas_music.mp3"));
    await player.play(AssetSource("sounds/Jingle_Bells.mp3"));
  }

  void _snowLoop() async {
    while (mounted) {
      setState(() {
        for (var flake in flakes) {
          flake.x -= flake.speed * 0.8; // RIGHT → LEFT
          flake.y += flake.speed;

          if (flake.x < 0) flake.x = 300;
          if (flake.y > 400) flake.y = 0;
        }
      });
      await Future.delayed(const Duration(milliseconds: 30));
    }
  }

  @override
  void dispose() {
    blinkController.dispose();
    starController.dispose();
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Snow Layer
        CustomPaint(
          painter: SnowfallPainter(flakes),
          size: const Size(250, 350),
        ),

        // Tree
        AnimatedBuilder(
          animation: blinkController,
          builder: (_, __) {
            return CustomPaint(
              painter: ChristmasTreePainter(blinkController.value,starController.value),
              size: const Size(250, 350),
            );
          },
        ),
      ],
    );
  }
}
