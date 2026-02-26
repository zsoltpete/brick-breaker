import 'dart:math';
import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';
import '../../audio/sfx_engine.dart';
import '../../core/constants/game_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../presentation/bloc/game/game_bloc.dart';
import '../../presentation/bloc/game/game_event.dart';
import '../../presentation/bloc/game/game_state.dart';
import '../brick_breaker_game.dart';
import 'brick_component.dart';
import 'paddle_component.dart';

class BallComponent extends CircleComponent
    with CollisionCallbacks, HasGameReference, FlameBlocReader<GameBloc, GameState> {
  BallComponent({
    required this.ballId,
    required Vector2 startPosition,
    required Vector2 screenSize,
    Vector2? initialVelocity,
  })  : _initialVelocity = initialVelocity,
        _screenSize = screenSize,
        super(
          radius: GameConstants.ballRadius,
          paint: Paint()
            ..color = AppColors.ball
            ..filterQuality = FilterQuality.none,
          position: startPosition,
        );

  final int ballId;
  final Vector2 _screenSize;
  final Vector2? _initialVelocity;

  late Vector2 _velocity;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _velocity = _initialVelocity?.clone() ?? Vector2(0, -GameConstants.initialBallSpeed);
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (!isMounted) return;
    if (bloc.state.status != GameStatus.playing) return;

    position += _velocity * dt;
    _handleWallBounce();

    if (position.y > _screenSize.y) {
      HapticFeedback.heavyImpact();
      SfxEngine.instance.playBallLost();
      bloc.add(BallLost(ballId: ballId, screenWidth: _screenSize.x));
      removeFromParent();
    }
  }

  void setVelocity(Vector2 velocity) => _velocity = velocity;

  void setPosition(double x, double y) {
    position.x = x;
    position.y = y;
  }

  void _handleWallBounce() {
    if (position.x <= 0) {
      position.x = 0;
      _velocity.x = _velocity.x.abs();
    } else if (position.x + radius * 2 >= _screenSize.x) {
      position.x = _screenSize.x - radius * 2;
      _velocity.x = -_velocity.x.abs();
    }
    if (position.y <= 0) {
      position.y = 0;
      _velocity.y = _velocity.y.abs();
    }
  }

  @override
  void onCollisionStart(
    Set<Vector2> intersectionPoints,
    PositionComponent other,
  ) {
    super.onCollisionStart(intersectionPoints, other);

    if (other is PaddleComponent) {
      _bouncePaddle(other);
    } else if (other is BrickComponent) {
      _bounceBrick(other);
    }
  }

  void _bouncePaddle(PaddleComponent paddle) {
    final ballCenter = position.x + radius;
    final paddleCenter = paddle.position.x + paddle.size.x / 2;
    final offset = (ballCenter - paddleCenter) / (paddle.size.x / 2);
    final angle = offset * (pi / 3); // max ±60°

    final speed = _velocity.length;
    _velocity
      ..x = speed * sin(angle)
      ..y = -speed * cos(angle).abs();
  }

  bool get _isGhost {
    if (!isMounted) return false;
    final ballState =
        bloc.state.balls.where((b) => b.id == ballId).firstOrNull;
    return ballState?.isGhost ?? false;
  }

  void _bounceBrick(BrickComponent brick) {
    // Guard: skip ghost-hitbox collisions after the brick was already destroyed.
    if (brick.isDestroyed) return;
    // Ghost ball passes through bricks without bouncing; brick is still hit.
    if (!_isGhost) {
      _velocity.y = -_velocity.y;
    }
    (game as BrickBreakerGame).queueBrickHit(brick.brickId);
  }
}
