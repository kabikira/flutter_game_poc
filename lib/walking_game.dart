import 'package:flame/components.dart';
import 'package:flame/experimental.dart';
import 'package:flame/game.dart';
import 'package:flutter_game_poc/components/auatar_component.dart';
import 'package:flutter_game_poc/constants/asset_constants.dart';
import 'package:flutter_game_poc/constants/enum_constants.dart';
import 'package:flutter_game_poc/constants/key_constants.dart';

class WalkingGame extends FlameGame with HasCollisionDetection {
  late double mapWidth = 2520;
  late double mapHeight = 1300;
  WalkingDirection direction = WalkingDirection.idle;
  final double characterSpeed = 80;
  final _world = World();

  // avatar sprint
  late AvatarComponent _avatar;

  // Background image
  late SpriteComponent _background;
  final Vector2 _backgroundSize = Vector2(2520, 1300);

  // Camera Components
  late final CameraComponent _cameraComponent;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    overlays.add(KeyConstants.overlayKey);

    _background = SpriteComponent(
      sprite: Sprite(
        await images.load(AssetConstants.backgroundImage),
        srcPosition: Vector2(0, 0),
        srcSize: _backgroundSize,
      ),
      position: Vector2(0, 0),
      size: Vector2(2520, 1300),
    );
    _world.add(_background);

    _avatar = AvatarComponent(walkingGame: this)
      ..position = Vector2(529, 128)
      ..debugMode = true
      ..size = Vector2(1145 / 24, 635 / 8);

    _world.add(_avatar);

    _cameraComponent = CameraComponent(world: _world)
      ..setBounds(Rectangle.fromLTRB(390, 200, mapWidth - 390, mapHeight - 200))
      ..viewfinder.anchor = Anchor.center
      ..follow(_avatar);

    addAll([_cameraComponent, _world]);
  }
}
