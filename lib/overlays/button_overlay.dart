import 'package:flutter/material.dart';
import 'package:flutter_game_poc/constants/enum_constants.dart';
import 'package:flutter_game_poc/overlays/widegets/direction_button.dart';
import 'package:flutter_game_poc/walking_game.dart';

class ButtonOverlay extends StatelessWidget {
  final WalkingGame game;
  const ButtonOverlay({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: Column(
        children: [
          Expanded(child: Container()),
          Row(
            children: [
              Expanded(child: Container()),
              DirectionButton(
                iconData: Icons.arrow_drop_up,
                onPressed: () {
                  game.direction = WalkingDirection.up;
                },
              ),
              const SizedBox(height: 50, width: 50),
            ],
          ),
          Row(
            children: [
              Expanded(child: Container()),
              DirectionButton(
                iconData: Icons.arrow_left,
                onPressed: () {
                  game.direction = WalkingDirection.left;
                },
              ),
              DirectionButton(
                iconData: Icons.pause,
                onPressed: () {
                  game.direction = WalkingDirection.idle;
                },
              ),
              DirectionButton(
                iconData: Icons.arrow_right,
                onPressed: () {
                  game.direction = WalkingDirection.right;
                },
              ),
            ],
          ),
          Row(
            children: [
              Expanded(child: Container()),
              DirectionButton(
                iconData: Icons.arrow_drop_down,
                onPressed: () {
                  game.direction = WalkingDirection.down;
                },
              ),
              const SizedBox(height: 50, width: 50),
            ],
          ),
        ],
      ),
    );
  }
}
