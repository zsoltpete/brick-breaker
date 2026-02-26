import 'package:equatable/equatable.dart';

sealed class GameEvent extends Equatable {
  const GameEvent();

  @override
  List<Object?> get props => [];
}

final class GameStarted extends GameEvent {
  const GameStarted({required this.levelId, required this.screenWidth});
  final int levelId;
  final double screenWidth;

  @override
  List<Object?> get props => [levelId, screenWidth];
}

final class GamePaused extends GameEvent {
  const GamePaused();
}

final class GameResumed extends GameEvent {
  const GameResumed();
}

final class BallLost extends GameEvent {
  const BallLost({required this.ballId, required this.screenWidth});
  final int ballId;
  final double screenWidth;

  @override
  List<Object?> get props => [ballId, screenWidth];
}

final class BrickHit extends GameEvent {
  const BrickHit({required this.brickId});
  final int brickId;

  @override
  List<Object?> get props => [brickId];
}

/// Batched version of BrickHit – all brick hits that occurred in one game
/// frame are collected into a single Set and emitted as one event. This
/// prevents the O(balls × bricks) onNewState cascade that causes lag with
/// many balls on screen.
final class BrickHitsProcessed extends GameEvent {
  const BrickHitsProcessed({required this.brickIds});
  final Set<int> brickIds;

  @override
  List<Object?> get props => [brickIds];
}

final class PaddleMoved extends GameEvent {
  const PaddleMoved({required this.x});
  final double x;

  @override
  List<Object?> get props => [x];
}

final class PowerUpCollected extends GameEvent {
  const PowerUpCollected({required this.powerUpId});
  final int powerUpId;

  @override
  List<Object?> get props => [powerUpId];
}

final class BallLaunched extends GameEvent {
  const BallLaunched();
}

final class GameReset extends GameEvent {
  const GameReset();
}
