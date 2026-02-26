import 'package:bloc_test/bloc_test.dart';
import 'package:brick_breaker/domain/entities/ball.dart';
import 'package:brick_breaker/domain/entities/brick.dart';
import 'package:brick_breaker/domain/entities/level.dart';
import 'package:brick_breaker/domain/entities/paddle.dart';
import 'package:brick_breaker/domain/repositories/game_repository.dart';
import 'package:brick_breaker/domain/use_cases/load_level_use_case.dart';
import 'package:brick_breaker/domain/use_cases/save_completed_level_use_case.dart';
import 'package:brick_breaker/domain/use_cases/save_high_score_use_case.dart';
import 'package:brick_breaker/presentation/bloc/game/game_bloc.dart';
import 'package:brick_breaker/presentation/bloc/game/game_event.dart';
import 'package:brick_breaker/presentation/bloc/game/game_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGameRepository extends Mock implements GameRepository {}

void main() {
  late MockGameRepository mockRepo;
  late GameBloc bloc;

  const testLevel = Level(
    id: 1,
    bricks: [
      Brick(id: 0, row: 0, col: 0, health: 1, type: BrickType.normal),
    ],
  );

  setUp(() {
    mockRepo = MockGameRepository();
    when(() => mockRepo.loadLevel(any())).thenAnswer((_) async => testLevel);
    when(() => mockRepo.loadHighScore()).thenAnswer((_) async => 0);
    when(() => mockRepo.saveHighScore(any())).thenAnswer((_) async {});
    when(() => mockRepo.loadCompletedLevels()).thenAnswer((_) async => {});
    when(() => mockRepo.saveCompletedLevel(any())).thenAnswer((_) async {});

    bloc = GameBloc(
      loadLevelUseCase: LoadLevelUseCase(mockRepo),
      saveHighScoreUseCase: SaveHighScoreUseCase(mockRepo),
      saveCompletedLevelUseCase: SaveCompletedLevelUseCase(mockRepo),
    );
  });

  tearDown(() => bloc.close());

  group('GameBloc', () {
    test('initial state is GameState.initial()', () {
      expect(bloc.state, GameState.initial());
    });

    blocTest<GameBloc, GameState>(
      'given initial state, when GameStarted, then emits loading then ready',
      build: () => bloc,
      act: (b) => b.add(const GameStarted(levelId: 1, screenWidth: 400)),
      expect: () => [
        isA<GameState>().having((s) => s.status, 'status', GameStatus.loading),
        isA<GameState>().having((s) => s.status, 'status', GameStatus.ready),
      ],
    );

    blocTest<GameBloc, GameState>(
      'given playing state, when GamePaused, then emits paused',
      build: () => bloc,
      seed: () => GameState.initial().copyWith(status: GameStatus.playing),
      act: (b) => b.add(const GamePaused()),
      expect: () => [
        isA<GameState>().having((s) => s.status, 'status', GameStatus.paused),
      ],
    );

    blocTest<GameBloc, GameState>(
      'given paused state, when GameResumed, then emits playing',
      build: () => bloc,
      seed: () => GameState.initial().copyWith(status: GameStatus.paused),
      act: (b) => b.add(const GameResumed()),
      expect: () => [
        isA<GameState>().having((s) => s.status, 'status', GameStatus.playing),
      ],
    );

    blocTest<GameBloc, GameState>(
      'given 3 lives and single ball lost, when BallLost, then lives decreases to 2',
      build: () => bloc,
      seed: () => GameState.initial().copyWith(
        status: GameStatus.playing,
        lives: 3,
        balls: [],
      ),
      act: (b) => b.add(const BallLost(ballId: 0, screenWidth: 300)),
      expect: () => [
        isA<GameState>().having((s) => s.lives, 'lives', 2),
      ],
    );

    blocTest<GameBloc, GameState>(
      'given 1 life and ball lost, when BallLost, then status is gameOver',
      build: () => bloc,
      seed: () => GameState.initial().copyWith(
        status: GameStatus.playing,
        lives: 1,
        balls: [],
      ),
      act: (b) => b.add(const BallLost(ballId: 0, screenWidth: 300)),
      expect: () => [
        isA<GameState>().having((s) => s.status, 'status', GameStatus.gameOver),
      ],
    );

    blocTest<GameBloc, GameState>(
      'given brick with health 2, when BrickHit, then health decreases',
      build: () => bloc,
      seed: () => GameState.initial().copyWith(
        status: GameStatus.playing,
        bricks: [
          const Brick(id: 0, row: 0, col: 0, health: 2, type: BrickType.normal)
        ],
      ),
      act: (b) => b.add(const BrickHit(brickId: 0)),
      expect: () => [
        isA<GameState>().having(
          (s) => s.bricks.first.health,
          'brick health',
          1,
        ),
      ],
    );

    blocTest<GameBloc, GameState>(
      'given brick destroyed, when BrickHit, then score increases',
      build: () => bloc,
      seed: () => GameState.initial().copyWith(
        status: GameStatus.playing,
        score: 0,
        bricks: [
          const Brick(id: 0, row: 0, col: 0, health: 1, type: BrickType.normal)
        ],
      ),
      act: (b) => b.add(const BrickHit(brickId: 0)),
      expect: () => [
        isA<GameState>().having((s) => s.score, 'score', greaterThan(0)),
      ],
    );

    blocTest<GameBloc, GameState>(
      'given two bricks, when BrickHitsProcessed with both ids, then both health decreases in one emission',
      build: () => bloc,
      seed: () => GameState.initial().copyWith(
        status: GameStatus.playing,
        score: 0,
        bricks: [
          const Brick(id: 0, row: 0, col: 0, health: 2, type: BrickType.normal),
          const Brick(id: 1, row: 0, col: 1, health: 1, type: BrickType.normal),
        ],
      ),
      act: (b) => b.add(const BrickHitsProcessed(brickIds: {0, 1})),
      expect: () => [
        isA<GameState>().having(
          (s) => s.bricks.map((b) => b.health).toList(),
          'brick healths',
          [1, 0],
        ),
      ],
    );

    blocTest<GameBloc, GameState>(
      'given ready state with a ball, when PaddleMoved, then balls[0].x updates to new paddle center',
      build: () => bloc,
      seed: () => GameState.initial().copyWith(
        status: GameStatus.ready,
        balls: const [
          Ball(
            id: 0,
            x: 100,
            y: 0,
            velocityX: 0,
            velocityY: -320,
            radius: 8,
          ),
        ],
        paddle: const Paddle(x: 200, y: 0, width: 80, height: 14),
      ),
      act: (b) => b.add(const PaddleMoved(x: 300)),
      expect: () => [
        isA<GameState>().having(
          (s) => s.balls[0].x,
          'balls[0].x',
          300.0,
        ),
      ],
    );

    blocTest<GameBloc, GameState>(
      'given playing state with 2 lives and last ball lost, when BallLost fired, then status is ready and new ball x equals old paddle center',
      build: () => bloc,
      seed: () => GameState.initial().copyWith(
        status: GameStatus.playing,
        lives: 2,
        balls: const [
          Ball(
            id: 0,
            x: 0,
            y: 0,
            velocityX: 0,
            velocityY: -320,
            radius: 8,
          ),
        ],
        // paddle.x = 110 so that paddleCenter = paddle.x + width/2 = 110 + 40 = 150
        paddle: const Paddle(x: 110, y: 0, width: 80, height: 14),
      ),
      // screenWidth: 300 so screenCenter = 150, matching the balls[0].x assertion
      act: (b) => b.add(const BallLost(ballId: 0, screenWidth: 300)),
      expect: () => [
        isA<GameState>()
            .having((s) => s.status, 'status', GameStatus.ready)
            .having((s) => s.lives, 'lives', 1)
            .having((s) => s.balls[0].x, 'balls[0].x', 150.0),
      ],
    );

    blocTest<GameBloc, GameState>(
      'given ready state, when BallLaunched, then status transitions to playing',
      build: () => bloc,
      seed: () => GameState.initial().copyWith(status: GameStatus.ready),
      act: (b) => b.add(const BallLaunched()),
      expect: () => [
        isA<GameState>().having((s) => s.status, 'status', GameStatus.playing),
      ],
    );

  });
}
