# Paddle

## Controls
- Paddle follows horizontal finger position via `onPanUpdate`
- Position is clamped: `paddle.x` stays within `[paddleHalfWidth, screenWidth - paddleHalfWidth]`
- No velocity smoothing — position is set directly to finger x

## Event emission
- `PaddleMoved` event is fired **only in `ready` state** (not during `playing`)
- This prevents 60 Hz BLoC emissions during active gameplay
- During gameplay the paddle component moves itself; the BLoC does not track real-time position

## Size
- Default width: `GameConstants.paddleWidth` (defined in `game_constants.dart`)
- Height: `GameConstants.paddleHeight`
- Pixel art style: single-color rectangle with `FilterQuality.none`

## Planned size changes (not yet implemented)
When `widePaddle` / `narrowPaddle` power-ups are added:
- `PaddleSizeChanged` event should update `GameState.paddle.width`
- `GameComponentSyncer` syncs new width to `PaddleComponent`
- Width must reset to default on `BallLost` and level clear
