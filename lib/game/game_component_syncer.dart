import 'package:flame/components.dart';
import 'package:flame_bloc/flame_bloc.dart';
import '../core/constants/game_constants.dart';
import '../domain/entities/ball.dart';
import '../presentation/bloc/game/game_bloc.dart';
import '../presentation/bloc/game/game_state.dart';
import 'components/ball_component.dart';
import 'components/brick_component.dart';
import 'components/power_up_component.dart';

/// Manages the synchronisation between [GameState] and Flame components.
///
/// Extracted from [BrickBreakerGame] to keep that file under the 200-line
/// limit. [BrickBreakerGame] owns this object via composition and delegates
/// sync calls to it each frame.
class GameComponentSyncer {
  GameComponentSyncer({
    required this.provider,
    required this.screenSize,
  });

  final FlameBlocProvider<GameBloc, GameState> provider;
  final Vector2 screenSize;

  final Set<int> spawnedBallIds = {};
  final Map<int, Vector2> lastKnownBallVelocities = {};

  // ---------------------------------------------------------------------------
  // Balls
  // ---------------------------------------------------------------------------

  void syncBalls(GameState state) {
    if (state.status == GameStatus.ready) {
      _syncReadyBall(state);
      return;
    }

    if (state.status != GameStatus.playing) return;

    for (final ball in state.balls) {
      if (!spawnedBallIds.contains(ball.id)) {
        _spawnBall(ball, isReady: false);
      } else {
        _applyVelocityOverrideIfChanged(ball);
      }
    }

    // Clean up IDs for balls that no longer exist in state.
    spawnedBallIds.retainAll(state.balls.map((b) => b.id).toSet());
    lastKnownBallVelocities.removeWhere(
      (id, _) => !spawnedBallIds.contains(id),
    );
  }

  /// Handles the single preview ball shown while [GameStatus.ready].
  ///
  /// The ball sits stationary above the paddle and tracks it as the player
  /// drags. If no component exists yet for this ball id it is spawned with
  /// [Vector2.zero()] velocity so it does not move. If the component already
  /// exists its x position is updated to follow [state.balls[0].x] and its y
  /// is kept at paddle-top minus the spawn gap.
  void _syncReadyBall(GameState state) {
    if (state.balls.isEmpty) return;

    final Ball readyBall = state.balls[0];
    final double targetY = screenSize.y -
        GameConstants.paddleBottomOffset -
        GameConstants.ballSpawnOffsetAbovePaddle;

    if (!spawnedBallIds.contains(readyBall.id)) {
      _spawnBall(readyBall, isReady: true);
      return;
    }

    // Component already spawned – slide it to follow the paddle.
    final BallComponent? component = provider.children
        .whereType<BallComponent>()
        .where((c) => c.ballId == readyBall.id)
        .firstOrNull;
    if (component != null) {
      component.setPosition(readyBall.x - GameConstants.ballRadius, targetY);
    }
  }

  /// Spawns a new [BallComponent] for [ball].
  ///
  /// When [isReady] is true the ball is the stationary preview ball sitting on
  /// top of the paddle. It is given [Vector2.zero()] as its initial velocity so
  /// [BallComponent.update] does not move it (the physics guard also prevents
  /// motion outside [GameStatus.playing]).
  ///
  /// When [isReady] is false (i.e. status == playing) extra balls burst from an
  /// existing ball's position. The first ball in a playing round uses [ball.x]
  /// (set by the BLoC to the paddle centre at launch time) for x, and the
  /// fixed paddle-top y.
  void _spawnBall(Ball ball, {required bool isReady}) {
    spawnedBallIds.add(ball.id);
    // For a ready ball the component is given Vector2.zero() as its initial
    // velocity. Store zero here so that when the game transitions to playing
    // and the entity has a non-zero velocity, the mismatch is detected and
    // setVelocity is called to actually launch the ball.
    lastKnownBallVelocities[ball.id] =
        isReady ? Vector2.zero() : Vector2(ball.velocityX, ball.velocityY);

    final Vector2 initialVelocity =
        isReady ? Vector2.zero() : Vector2(ball.velocityX, ball.velocityY);

    // For ready/respawn ball use ball.x (paddle centre set by BLoC).
    // For mid-game extra balls burst from an existing ball's position.
    Vector2 spawnPos;
    if (isReady) {
      spawnPos = Vector2(
        ball.x - GameConstants.ballRadius,
        screenSize.y -
            GameConstants.paddleBottomOffset -
            GameConstants.ballSpawnOffsetAbovePaddle,
      );
    } else {
      final BallComponent? existingBall =
          provider.children.whereType<BallComponent>().firstOrNull;
      spawnPos = existingBall != null
          ? existingBall.position.clone()
          : Vector2(
              ball.x - GameConstants.ballRadius,
              screenSize.y -
                  GameConstants.paddleBottomOffset -
                  GameConstants.ballSpawnOffsetAbovePaddle,
            );
    }

    provider.add(BallComponent(
      ballId: ball.id,
      startPosition: spawnPos,
      initialVelocity: initialVelocity,
      screenSize: screenSize,
    ));
  }

  /// Applies a velocity override to a live [BallComponent] only when the BLoC
  /// has changed the ball's velocity (e.g. slowBall power-up).
  void _applyVelocityOverrideIfChanged(Ball ball) {
    final stateVelocity = Vector2(ball.velocityX, ball.velocityY);
    final lastVelocity = lastKnownBallVelocities[ball.id];

    final bool changed = lastVelocity == null ||
        lastVelocity.x != stateVelocity.x ||
        lastVelocity.y != stateVelocity.y;

    if (!changed) return;

    lastKnownBallVelocities[ball.id] = stateVelocity.clone();

    final component = provider.children
        .whereType<BallComponent>()
        .where((c) => c.ballId == ball.id)
        .firstOrNull;
    component?.setVelocity(stateVelocity);
  }

  // ---------------------------------------------------------------------------
  // Bricks
  // ---------------------------------------------------------------------------

  void syncBricks(GameState state) {
    final List<BrickComponent> existing =
        provider.children.whereType<BrickComponent>().toList();
    if (existing.isNotEmpty) {
      provider.removeAll(existing);
    }

    for (final brick in state.bricks) {
      if (!brick.isDestroyed) {
        provider.add(BrickComponent(brickId: brick.id, brick: brick));
      }
    }
  }

  // ---------------------------------------------------------------------------
  // Power-ups
  // ---------------------------------------------------------------------------

  void syncPowerUps(GameState state) {
    if (state.status != GameStatus.playing) return;

    final existingIds = provider.children
        .whereType<PowerUpComponent>()
        .map((c) => c.powerUpId)
        .toSet();

    for (final pu in state.activePowerUps) {
      if (!existingIds.contains(pu.id)) {
        provider.add(PowerUpComponent(powerUp: pu));
      }
    }
  }

  // ---------------------------------------------------------------------------
  // Cleanup
  // ---------------------------------------------------------------------------

  void clearGameComponents() {
    provider.children
        .whereType<BrickComponent>()
        .toList()
        .forEach((c) => c.removeFromParent());
    provider.children
        .whereType<BallComponent>()
        .toList()
        .forEach((c) => c.removeFromParent());
    provider.children
        .whereType<PowerUpComponent>()
        .toList()
        .forEach((c) => c.removeFromParent());
  }

}
