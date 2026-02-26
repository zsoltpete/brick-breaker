import 'package:bloc/bloc.dart';
import '../../../core/constants/game_constants.dart';
import '../../../domain/entities/ball.dart';
import '../../../domain/entities/paddle.dart';
import '../../../domain/entities/power_up_type.dart';
import '../../../domain/use_cases/load_level_use_case.dart';
import 'game_bloc_helpers.dart';
import 'game_event.dart';
import 'game_state.dart';

/// Top-level handler functions extracted from [GameBloc] to keep that file
/// under the 200-line limit mandated by CLAUDE.md.
///
/// Each function mirrors the signature of a BLoC event handler and is called
/// directly from the corresponding `on<Event>` registration in [GameBloc].

Future<void> handleGameStarted(
  GameStarted event,
  Emitter<GameState> emit,
  GameState state,
  LoadLevelUseCase loadLevelUseCase,
  int Function() takeBallId,
) async {
  emit(state.copyWith(status: GameStatus.loading));
  final level = await loadLevelUseCase(event.levelId);
  final double paddleCenter = event.screenWidth / 2;
  final double paddleLeft = paddleCenter - GameConstants.paddleWidth / 2;
  final Paddle initialPaddle = Paddle(
    x: paddleLeft,
    y: GameBlocHelpers.initialPaddle.y,
    width: GameConstants.paddleWidth,
    height: GameConstants.paddleHeight,
  );
  emit(state.copyWith(
    status: GameStatus.ready,
    level: level,
    bricks: level.bricks,
    balls: [GameBlocHelpers.buildBall(takeBallId, paddleX: paddleCenter)],
    paddle: initialPaddle,
    activePowerUps: [],
    score: 0,
    lives: GameConstants.initialLives,
  ));
}

void handlePowerUpCollected(
  PowerUpCollected event,
  Emitter<GameState> emit,
  GameState state,
  int Function() takeBallId,
) {
  final collected =
      state.activePowerUps.where((p) => p.id == event.powerUpId).firstOrNull;
  if (collected == null) return;
  if (state.balls.isEmpty) return;

  final remaining =
      state.activePowerUps.where((p) => p.id != event.powerUpId).toList();
  List<Ball> updatedBalls = state.balls;

  if (collected.type == PowerUpType.multiBall) {
    updatedBalls = [
      ...state.balls,
      ...GameBlocHelpers.spawnExtraBalls(state.balls.first, takeBallId),
    ];
  } else if (collected.type == PowerUpType.tripleBall) {
    updatedBalls = [
      ...state.balls,
      ...state.balls
          .expand((b) => GameBlocHelpers.spawnExtraBalls(b, takeBallId)),
    ];
  } else if (collected.type == PowerUpType.slowBall) {
    updatedBalls = state.balls
        .map((b) => b.copyWith(
              velocityX: b.velocityX * GameConstants.slowBallSpeedMultiplier,
              velocityY: b.velocityY * GameConstants.slowBallSpeedMultiplier,
            ))
        .toList();
  }

  emit(state.copyWith(
    activePowerUps: remaining,
    balls: updatedBalls,
    score: state.score + GameConstants.scorePerPowerUp,
  ));
}
