import 'dart:ui';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame_bloc/flame_bloc.dart';
import '../core/theme/app_colors.dart';
import '../presentation/bloc/game/game_bloc.dart';
import '../presentation/bloc/game/game_event.dart';
import '../presentation/bloc/game/game_state.dart';
import 'components/brick_particle_component.dart';
import 'components/paddle_component.dart';
import 'game_component_syncer.dart';

class BrickBreakerGame extends FlameGame
    with HasCollisionDetection, PanDetector, TapCallbacks {
  BrickBreakerGame({required this.gameBloc});

  final GameBloc gameBloc;

  // All game components must live under _provider so they can access the BLoC.
  late FlameBlocProvider<GameBloc, GameState> _provider;
  late PaddleComponent _paddle;
  late GameComponentSyncer _syncer;
  GameStatus _lastStatus = GameStatus.initial;

  // Brick hits collected during one update() cycle; flushed as a single BLoC
  // event at the end of the frame to avoid the O(balls × bricks) onNewState
  // cascade that causes lag with many balls on screen.
  final Set<int> _pendingBrickHits = {};

  /// Called by BallComponent instead of bloc.add(BrickHit) directly.
  void queueBrickHit(int brickId) => _pendingBrickHits.add(brickId);

  @override
  Color backgroundColor() => AppColors.background;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    _paddle = PaddleComponent(screenSize: size);
    _provider = FlameBlocProvider<GameBloc, GameState>.value(
      value: gameBloc,
      children: [_paddle],
    );
    await add(_provider);

    _syncer = GameComponentSyncer(
      provider: _provider,
      screenSize: size,
    );
  }

  @override
  void update(double dt) {
    super.update(dt);
    final state = gameBloc.state;

    // Handle status transitions FIRST so clearGameComponents runs before
    // syncBalls on the same frame, avoiding stale components being re-synced.
    if (state.status != _lastStatus) {
      final previousStatus = _lastStatus;
      _lastStatus = state.status;

      if (state.status == GameStatus.initial) {
        _syncer.clearGameComponents();
        _syncer.spawnedBallIds.clear();
        _syncer.lastKnownBallVelocities.clear();
      }

      if (state.status == GameStatus.ready) {
        _syncer.clearGameComponents();
        _syncer.spawnedBallIds.clear();
        _syncer.lastKnownBallVelocities.clear();
        _syncer.syncBricks(state);
        _paddle.moveTo(size.x / 2);
      }

      if (state.status == GameStatus.playing &&
          previousStatus == GameStatus.ready) {
        // Ball spawning is handled by _syncer.syncBalls below.
      }
    }

    // Always sync balls and power-ups – they can change during playing
    // without a status transition (e.g. power-up collected).
    _syncer.syncBalls(state);
    _syncer.syncPowerUps(state);

    // Flush all brick hits that were registered this frame as a single BLoC
    // event → one state emission per frame regardless of ball count.
    if (_pendingBrickHits.isNotEmpty) {
      gameBloc.add(BrickHitsProcessed(brickIds: Set.of(_pendingBrickHits)));
      _pendingBrickHits.clear();
    }
  }

  void spawnBrickParticles(Vector2 position) {
    _provider.add(BrickParticleComponent(origin: position));
  }

  @override
  void onPanUpdate(DragUpdateInfo info) {
    _paddle.moveTo(info.eventPosition.global.x);
  }

  @override
  void onTapUp(TapUpEvent event) {
    if (gameBloc.state.status == GameStatus.ready) {
      gameBloc.add(const BallLaunched());
    }
  }

  @override
  void onPanEnd(DragEndInfo info) {
    if (gameBloc.state.status == GameStatus.ready) {
      gameBloc.add(const BallLaunched());
    }
  }
}
