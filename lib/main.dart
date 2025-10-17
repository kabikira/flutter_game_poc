import 'package:flame/flame.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_game_poc/constants/key_constants.dart';
import 'package:flutter_game_poc/overlays/overlays_controller.dart';
import 'package:flutter_game_poc/walking_game.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Flame.device.fullScreen();
  runApp(
    MaterialApp(
      home: Scaffold(
        body: GameWidget(
          game: WalkingGame(),
          overlayBuilderMap: {
            KeyConstants.overlayKey: (BuildContext context, WalkingGame game) {
              return OverlayController(game: game);
            },
          },
        ),
      ),
    ),
  );
}
