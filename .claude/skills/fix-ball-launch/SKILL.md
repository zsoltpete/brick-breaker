---
name: fix-ball-launch
description: Use when the ball doesn't launch at game start or after losing a life, or when investigating ball launch behavior bugs in BrickBreaker.
user-invokable: true
---

# Fix Ball Launch Behavior

Review and fix how the ball launches at game start and after losing a life.

**Expected behavior:** Ball launches automatically when the game enters `GameStatus.ready` – no tap required.

**Key files:**
- [lib/game/brick_breaker_game.dart](../../../lib/game/brick_breaker_game.dart) – `update()` method handles status transitions
- [lib/presentation/bloc/game/game_bloc.dart](../../../lib/presentation/bloc/game/game_bloc.dart) – `_onBallLost()` resets to `ready` state

**How auto-launch works:**
In `BrickBreakerGame.update()`, when status changes to `ready`, `_syncBricks()` is called immediately followed by `gameBloc.add(const BallLaunched())`. This triggers the `ready → playing` transition on the next frame, which calls `_spawnBalls()`.

**Check if broken:**
- If the ball doesn't launch automatically, verify that `gameBloc.add(const BallLaunched())` is called inside the `if (state.status == GameStatus.ready)` block in `update()`.
- If bricks haven't appeared yet when the ball spawns, add a one-frame delay: use a `Future.microtask` or a boolean flag.

**Regression test to run:**
```
flutter test test/presentation/bloc/game/game_bloc_test.dart
```
