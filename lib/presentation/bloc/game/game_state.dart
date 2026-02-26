import 'package:equatable/equatable.dart';
import '../../../domain/entities/ball.dart';
import '../../../domain/entities/brick.dart';
import '../../../domain/entities/level.dart';
import '../../../domain/entities/paddle.dart';
import '../../../domain/entities/power_up.dart';

// Sentinel used by copyWith to distinguish an explicitly passed null from
// an omitted parameter.
const Object _sentinel = Object();

enum GameStatus { initial, loading, ready, playing, paused, gameOver, levelComplete }

class GameState extends Equatable {
  const GameState({
    required this.status,
    required this.prePauseStatus,
    required this.level,
    required this.balls,
    required this.bricks,
    required this.paddle,
    required this.activePowerUps,
    required this.score,
    required this.lives,
    required this.highScore,
  });

  factory GameState.initial() {
    return const GameState(
      status: GameStatus.initial,
      prePauseStatus: GameStatus.initial,
      level: null,
      balls: [],
      bricks: [],
      paddle: null,
      activePowerUps: [],
      score: 0,
      lives: 3,
      highScore: 0,
    );
  }

  final GameStatus status;

  /// The status that was active immediately before the game was paused.
  /// Used by [_onGameResumed] to restore [ready] vs [playing] correctly.
  final GameStatus prePauseStatus;

  final Level? level;
  final List<Ball> balls;
  final List<Brick> bricks;
  final Paddle? paddle;
  final List<PowerUp> activePowerUps;
  final int score;
  final int lives;
  final int highScore;

  GameState copyWith({
    GameStatus? status,
    GameStatus? prePauseStatus,
    Object? level = _sentinel,
    List<Ball>? balls,
    List<Brick>? bricks,
    Object? paddle = _sentinel,
    List<PowerUp>? activePowerUps,
    int? score,
    int? lives,
    int? highScore,
  }) {
    return GameState(
      status: status ?? this.status,
      prePauseStatus: prePauseStatus ?? this.prePauseStatus,
      level: level == _sentinel ? this.level : level as Level?,
      balls: balls ?? this.balls,
      bricks: bricks ?? this.bricks,
      paddle: paddle == _sentinel ? this.paddle : paddle as Paddle?,
      activePowerUps: activePowerUps ?? this.activePowerUps,
      score: score ?? this.score,
      lives: lives ?? this.lives,
      highScore: highScore ?? this.highScore,
    );
  }

  @override
  List<Object?> get props => [
        status,
        prePauseStatus,
        level,
        balls,
        bricks,
        paddle,
        activePowerUps,
        score,
        lives,
        highScore,
      ];
}
