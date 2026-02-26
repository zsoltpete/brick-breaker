import '../../../core/constants/game_constants.dart';
import '../../../domain/entities/ball.dart';
import '../../../domain/entities/brick.dart';
import '../../../domain/entities/paddle.dart';
import '../../../domain/entities/power_up.dart';

/// Stateless helper functions for [GameBloc].
///
/// Extracted here to keep [GameBloc] under the 200-line file limit.
/// Helpers that need to allocate IDs receive a [nextId] callback that
/// returns the next unique id and advances the counter in the BLoC.
class GameBlocHelpers {
  const GameBlocHelpers._();

  // ---------------------------------------------------------------------------
  // Ball construction
  // ---------------------------------------------------------------------------

  /// Builds the canonical first / respawn ball with zero x-velocity.
  ///
  /// [paddleX] is the centre x of the paddle at spawn time. When provided the
  /// ball entity is placed at that x so the syncer can position the visual
  /// component directly above the paddle without needing screen-size arithmetic
  /// inside the BLoC.  Defaults to 0 when omitted (layout resolved by the
  /// syncer using screen-size fallback).
  static Ball buildBall(int Function() nextId, {double paddleX = 0}) {
    return Ball(
      id: nextId(),
      x: paddleX,
      y: 0,
      velocityX: 0,
      velocityY: -GameConstants.initialBallSpeed,
      radius: GameConstants.ballRadius,
    );
  }

  /// The default paddle placed at the origin; layout is handled by the game
  /// component, so x/y of 0 are fine here.
  static const Paddle initialPaddle = Paddle(
    x: 0,
    y: 0,
    width: GameConstants.paddleWidth,
    height: GameConstants.paddleHeight,
  );

  // ---------------------------------------------------------------------------
  // Multi-ball spawning
  // ---------------------------------------------------------------------------

  /// Spawns two extra balls branching off [origin] using the ratio constants
  /// defined in [GameConstants].
  static List<Ball> spawnExtraBalls(Ball origin, int Function() nextId) {
    return [
      origin.copyWith(
        id: nextId(),
        velocityX: GameConstants.initialBallSpeed *
            GameConstants.multiBallVelocityXRatio,
        velocityY: -GameConstants.initialBallSpeed *
            GameConstants.multiBallVelocityYRatio,
      ),
      origin.copyWith(
        id: nextId(),
        velocityX: -GameConstants.initialBallSpeed *
            GameConstants.multiBallVelocityXRatio,
        velocityY: -GameConstants.initialBallSpeed *
            GameConstants.multiBallVelocityYRatio,
      ),
    ];
  }

  // ---------------------------------------------------------------------------
  // Power-up construction
  // ---------------------------------------------------------------------------

  /// Creates a [PowerUp] entity positioned at the destroyed [brick]'s cell.
  static PowerUp createPowerUp(Brick brick, int Function() nextId) {
    return PowerUp(
      id: nextId(),
      type: brick.powerUpType!,
      x: brick.col *
              (GameConstants.brickWidth + GameConstants.brickPadding) +
          GameConstants.brickWidth / 2,
      y: GameConstants.brickTopOffset +
          brick.row *
              (GameConstants.brickHeight + GameConstants.brickPadding),
    );
  }

  // ---------------------------------------------------------------------------
  // Brick-hit processing
  // ---------------------------------------------------------------------------

  /// Applies one hit to each brick in [brickIds] against [bricks] and
  /// accumulates [scoreIncrease] and any spawned [powerUps].
  ///
  /// Returns a [BrickHitResult] with the updated state slices.
  static BrickHitResult processBrickHits({
    required List<Brick> bricks,
    required Set<int> brickIds,
    required List<PowerUp> existingPowerUps,
    required int Function() nextPowerUpId,
  }) {
    List<Brick> updatedBricks = bricks;
    int scoreIncrease = 0;
    final powerUps = List.of(existingPowerUps);

    for (final brickId in brickIds) {
      updatedBricks = updatedBricks.map((b) {
        if (b.id == brickId) return b.hit();
        return b;
      }).toList();

      final hitBrick = updatedBricks.firstWhere((b) => b.id == brickId);
      if (hitBrick.isDestroyed) {
        scoreIncrease += GameConstants.scorePerBrick;
        if (hitBrick.powerUpType != null) {
          powerUps.add(createPowerUp(hitBrick, nextPowerUpId));
        }
      }
    }

    return BrickHitResult(
      bricks: updatedBricks,
      scoreIncrease: scoreIncrease,
      powerUps: powerUps,
    );
  }
}

/// Value object returned by [GameBlocHelpers.processBrickHits].
class BrickHitResult {
  const BrickHitResult({
    required this.bricks,
    required this.scoreIncrease,
    required this.powerUps,
  });

  final List<Brick> bricks;
  final int scoreIncrease;
  final List<PowerUp> powerUps;
}
