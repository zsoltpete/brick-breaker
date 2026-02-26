import 'package:bloc/bloc.dart';
import '../../../core/constants/game_constants.dart';
import '../../../domain/entities/ball.dart';
import '../../../domain/entities/paddle.dart';
import '../../../domain/entities/power_up_type.dart';
import '../../../domain/use_cases/load_level_use_case.dart';
import '../../../domain/use_cases/save_completed_level_use_case.dart';
import '../../../domain/use_cases/save_high_score_use_case.dart';
import 'game_bloc_helpers.dart';
import 'game_event.dart';
import 'game_state.dart';

class GameBloc extends Bloc<GameEvent, GameState> {
  GameBloc({
    required LoadLevelUseCase loadLevelUseCase,
    required SaveHighScoreUseCase saveHighScoreUseCase,
    required SaveCompletedLevelUseCase saveCompletedLevelUseCase,
  })  : _loadLevelUseCase = loadLevelUseCase,
        _saveHighScoreUseCase = saveHighScoreUseCase,
        _saveCompletedLevelUseCase = saveCompletedLevelUseCase,
        super(GameState.initial()) {
    on<GameStarted>(_onGameStarted);
    on<GamePaused>(_onGamePaused);
    on<GameResumed>(_onGameResumed);
    on<BallLaunched>(_onBallLaunched);
    on<BallLost>(_onBallLost);
    on<BrickHit>(_onBrickHit);
    on<BrickHitsProcessed>(_onBrickHitsProcessed);
    on<PaddleMoved>(_onPaddleMoved);
    on<PowerUpCollected>(_onPowerUpCollected);
    on<GameReset>(_onGameReset);
  }

  final LoadLevelUseCase _loadLevelUseCase;
  final SaveHighScoreUseCase _saveHighScoreUseCase;
  final SaveCompletedLevelUseCase _saveCompletedLevelUseCase;
  int _nextBallId = 0;
  int _nextPowerUpId = 0;

  int _takeBallId() => _nextBallId++;
  int _takePowerUpId() => _nextPowerUpId++;

  Future<void> _onGameStarted(
    GameStarted event,
    Emitter<GameState> emit,
  ) async {
    emit(state.copyWith(status: GameStatus.loading));
    final level = await _loadLevelUseCase(event.levelId);
    final double paddleCenter = event.screenWidth / 2;
    final double paddleLeft =
        paddleCenter - GameConstants.paddleWidth / 2;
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
      balls: [GameBlocHelpers.buildBall(_takeBallId, paddleX: paddleCenter)],
      paddle: initialPaddle,
      activePowerUps: [],
      score: 0,
      lives: GameConstants.initialLives,
    ));
  }

  void _onBallLaunched(BallLaunched event, Emitter<GameState> emit) {
    if (state.status == GameStatus.ready) {
      emit(state.copyWith(status: GameStatus.playing));
    }
  }

  void _onGamePaused(GamePaused event, Emitter<GameState> emit) {
    if (state.status == GameStatus.playing ||
        state.status == GameStatus.ready) {
      emit(state.copyWith(
        prePauseStatus: state.status,
        status: GameStatus.paused,
      ));
    }
  }

  void _onGameResumed(GameResumed event, Emitter<GameState> emit) {
    if (state.status == GameStatus.paused) {
      // Restore the exact status that was active before the pause so that a
      // pause triggered in [ready] (before first ball launch) resumes to
      // [ready] rather than [playing].
      final GameStatus resumeStatus =
          state.prePauseStatus == GameStatus.ready
              ? GameStatus.ready
              : GameStatus.playing;
      emit(state.copyWith(status: resumeStatus));
    }
  }

  void _onBallLost(BallLost event, Emitter<GameState> emit) {
    final remaining = state.balls.where((b) => b.id != event.ballId).toList();
    if (remaining.isNotEmpty) {
      emit(state.copyWith(balls: remaining));
      return;
    }

    final newLives = state.lives - 1;
    if (newLives <= 0) {
      _saveHighScoreUseCase(state.score);
      emit(state.copyWith(status: GameStatus.gameOver, lives: 0));
    } else {
      final double screenCenter = event.screenWidth / 2;
      final double paddleLeft = screenCenter - GameConstants.paddleWidth / 2;
      emit(state.copyWith(
        status: GameStatus.ready,
        lives: newLives,
        paddle: state.paddle?.copyWith(x: paddleLeft),
        balls: [GameBlocHelpers.buildBall(_takeBallId, paddleX: screenCenter)],
      ));
    }
  }

  void _onBrickHit(BrickHit event, Emitter<GameState> emit) {
    final result = GameBlocHelpers.processBrickHits(
      bricks: state.bricks,
      brickIds: {event.brickId},
      existingPowerUps: state.activePowerUps,
      nextPowerUpId: _takePowerUpId,
    );
    emit(state.copyWith(
      bricks: result.bricks,
      score: state.score + result.scoreIncrease,
      activePowerUps: result.powerUps,
    ));
  }

  /// Processes all brick hits that occurred in one game frame as a single
  /// state emission, preventing the O(balls × bricks) onNewState cascade.
  /// Also detects level completion inline so we avoid polling from the game
  /// loop every frame.
  void _onBrickHitsProcessed(
    BrickHitsProcessed event,
    Emitter<GameState> emit,
  ) {
    final result = GameBlocHelpers.processBrickHits(
      bricks: state.bricks,
      brickIds: event.brickIds,
      existingPowerUps: state.activePowerUps,
      nextPowerUpId: _takePowerUpId,
    );

    final bool levelCleared = result.bricks.isNotEmpty &&
        result.bricks
            .where((b) => !b.isIndestructible)
            .every((b) => b.isDestroyed);

    if (levelCleared) {
      final int bonusScore =
          state.score + result.scoreIncrease + GameConstants.bonusPerLevel;
      _saveHighScoreUseCase(bonusScore);
      if (state.level != null) _saveCompletedLevelUseCase(state.level!.id);
      emit(state.copyWith(
        bricks: result.bricks,
        score: bonusScore,
        activePowerUps: result.powerUps,
        status: GameStatus.levelComplete,
      ));
      return;
    }

    emit(state.copyWith(
      bricks: result.bricks,
      score: state.score + result.scoreIncrease,
      activePowerUps: result.powerUps,
    ));
  }

  void _onPaddleMoved(PaddleMoved event, Emitter<GameState> emit) {
    final paddle = state.paddle;
    if (paddle == null) return;

    final Paddle updatedPaddle = paddle.copyWith(x: event.x);

    // In ready state the ball sits on the paddle, so keep ball[0].x in sync
    // with the new paddle centre so the syncer can reposition the preview ball.
    if (state.status == GameStatus.ready && state.balls.isNotEmpty) {
      final double newCenter = event.x;  // event.x is already the paddle centre
      final List<Ball> updatedBalls = [
        state.balls[0].copyWith(x: newCenter),
        ...state.balls.sublist(1),
      ];
      emit(state.copyWith(paddle: updatedPaddle, balls: updatedBalls));
      return;
    }

    emit(state.copyWith(paddle: updatedPaddle));
  }

  void _onPowerUpCollected(PowerUpCollected event, Emitter<GameState> emit) {
    final collected =
        state.activePowerUps.where((p) => p.id == event.powerUpId).firstOrNull;
    if (collected == null) return;
    if (state.balls.isEmpty) return;

    final remaining =
        state.activePowerUps.where((p) => p.id != event.powerUpId).toList();
    List<Ball> updatedBalls = state.balls;

    Paddle? updatedPaddle = state.paddle;

    if (collected.type == PowerUpType.multiBall) {
      updatedBalls = [
        ...state.balls,
        ...GameBlocHelpers.spawnExtraBalls(state.balls.first, _takeBallId),
      ];
    } else if (collected.type == PowerUpType.tripleBall) {
      updatedBalls = [
        ...state.balls,
        ...state.balls
            .expand((b) => GameBlocHelpers.spawnExtraBalls(b, _takeBallId)),
      ];
    } else if (collected.type == PowerUpType.slowBall) {
      updatedBalls = state.balls
          .map((b) => b.copyWith(
                velocityX: b.velocityX * GameConstants.slowBallSpeedMultiplier,
                velocityY: b.velocityY * GameConstants.slowBallSpeedMultiplier,
              ))
          .toList();
    } else if (collected.type == PowerUpType.narrowPaddle) {
      updatedPaddle = state.paddle?.copyWith(
        width: GameConstants.narrowPaddleWidth,
      );
    } else if (collected.type == PowerUpType.fastBall) {
      updatedBalls = state.balls
          .map((b) => b.copyWith(
                velocityX: b.velocityX * GameConstants.fastBallSpeedMultiplier,
                velocityY: b.velocityY * GameConstants.fastBallSpeedMultiplier,
              ))
          .toList();
    } else if (collected.type == PowerUpType.ghostBall) {
      updatedBalls = state.balls.map((b) => b.copyWith(isGhost: true)).toList();
    }

    emit(state.copyWith(
      activePowerUps: remaining,
      balls: updatedBalls,
      paddle: updatedPaddle,
      score: state.score + GameConstants.scorePerPowerUp,
    ));
  }

  void _onGameReset(GameReset event, Emitter<GameState> emit) {
    _nextBallId = 0;
    _nextPowerUpId = 0;
    emit(GameState.initial());
  }
}
