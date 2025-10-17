import 'package:flutter/material.dart';
import 'package:flutter_game_poc/overlays/button_overlay.dart';
import 'package:flutter_game_poc/walking_game.dart';

class OverlayController extends StatelessWidget {
  final WalkingGame game;
  const OverlayController({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(children: [ButtonOverlay(game: game)]),
      ],
    );
  }
}
