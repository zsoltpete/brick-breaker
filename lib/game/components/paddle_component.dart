import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flame_bloc/flame_bloc.dart';
import 'package:flutter/painting.dart';
import '../../core/constants/game_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../presentation/bloc/game/game_bloc.dart';
import '../../presentation/bloc/game/game_event.dart';
import '../../presentation/bloc/game/game_state.dart';

class PaddleComponent extends RectangleComponent
    with
        CollisionCallbacks,
        FlameBlocListenable<GameBloc, GameState> {
  PaddleComponent({required Vector2 screenSize})
      : _screenSize = screenSize,
        super(
          size: Vector2(GameConstants.paddleWidth, GameConstants.paddleHeight),
          paint: Paint()
            ..color = AppColors.paddle
            ..filterQuality = FilterQuality.none,
        );

  final Vector2 _screenSize;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    position = Vector2(
      _screenSize.x / 2 - GameConstants.paddleWidth / 2,
      _screenSize.y - GameConstants.paddleBottomOffset,
    );
    add(RectangleHitbox());
  }

  void moveTo(double screenX) {
    if (!isMounted) return;
    final halfWidth = size.x / 2;
    final double clampedX =
        screenX.clamp(halfWidth, _screenSize.x - halfWidth);
    position.x = clampedX - halfWidth;
    // Only emit PaddleMoved in the ready state so the BLoC can keep the ball
    // centred above the paddle before launch.  During playing, ball collision
    // reads paddle position directly from the Flame component — emitting here
    // at 60-120 Hz would trigger unnecessary onNewState cascades.
    if (bloc.state.status == GameStatus.ready) {
      bloc.add(PaddleMoved(x: clampedX));
    }
  }

  @override
  void onNewState(GameState state) {
    // Position is managed in real-time by moveTo(), which updates position.x
    // synchronously before firing the PaddleMoved event. Syncing position back
    // from state here would cause jitter: onNewState fires asynchronously
    // (via the BLoC stream) so it carries a stale paddle.x from a previous
    // event, snapping the paddle back to an older position while the user is
    // still dragging.
  }
}
