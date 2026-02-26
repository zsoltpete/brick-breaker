# Architecture Decisions

## Why BLoC + Flame (not pure Flame state)
Flame components are purely visual/physics. All game state (lives, score, ball list, brick list, power-ups) lives in `GameBloc`. This makes logic fully testable without the game engine — BLoC tests run in ~ms without a Flutter widget tree.

## GameComponentSyncer – the BLoC/Flame bridge
`GameComponentSyncer` is called every frame from `BrickBreakerGame.update()`. It diffs current `GameState` against live Flame components and adds/removes accordingly. Components never own their lifecycle — they are purely reactive.

Key sync responsibilities:
- Add/remove `BallComponent` when `GameState.activeBalls` changes
- Add/remove `BrickComponent` when `GameState.bricks` changes
- Add/remove `PowerUpComponent` when `GameState.activePowerUps` changes
- Apply velocity overrides via `_applyVelocityOverrideIfChanged()` for `slowBall` effect

## Brick hit batching – prevents O(n²) BLoC emissions
`BrickBreakerGame` collects all brick hits in a frame into `_pendingBrickHits` and flushes them as a single `BrickHitsProcessed` event at end of `update()`. Without this, 5 balls × 10 bricks = 50 state emissions per frame.

## Paddle does not emit during play
`PaddleMoved` event is fired only in `ready` state. During `playing`, the component moves itself without notifying BLoC. This avoids 60 Hz BLoC state churn from finger tracking.

## Static Paint objects in components
`BrickComponent` caches `Paint` objects in `onLoad()`. `PowerUpComponent` uses `static final` Paints. No Paint allocation happens in `render()` — this is critical for 60 fps on mid-range phones.

## BlocConsumer guards in GamePage
`buildWhen` and `listenWhen` both check `prev.status != curr.status`. The widget tree only rebuilds on game status transitions (ready → playing → gameOver etc.), not on every score or ball position update.

## Dependency injection via constructors (no service locator)
All dependencies (repositories, use cases, BLoCs) are wired in `main.dart` and passed down via constructors or `BlocProvider`. There is no `GetIt` or similar. This keeps dependencies explicit and testable.

## Clean Architecture layer enforcement
- `domain/` — zero Flutter or Flame imports. Pure Dart + Equatable. Fully unit testable.
- `data/` — imports `domain` only. Implements repository interfaces.
- `presentation/` — imports `domain` + `data`. BLoCs contain no Flame code.
- `game/` — imports `domain` + `presentation/bloc`. Components contain no business logic.

## One-shot BLoC signals via double-emit + null reset
For actions that produce a single UI reaction (e.g. "Reset Progress" toast + LevelSelectionBloc refresh), the BLoC emits the signal value (`true`/`false`) then immediately emits `null` to clear it. `BlocListener.listenWhen` filters on `previous != current` so the listener only fires once. This avoids stale state re-triggering on subsequent unrelated emissions.

## Audio: procedural synthesis over files
No MP3/OGG. A single persistent SoLoud oscillator runs continuously with per-note pitch changes. Eliminates file licensing, reduces APK size, eliminates audio click artifacts from start/stop.
