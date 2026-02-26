---
name: perf-review
description: Use when investigating frame drops, stuttering, or performance issues in BrickBreaker. Triggers on: performance, fps, frame drop, stutter, lag, slow, profiling, optimize.
user-invokable: true
---

# Performance Review – BrickBreaker

Run this review when you notice frame drops or stuttering. Check each area below.

---

## Known hotspots

### HIGH – `_syncBalls` + `_syncPowerUps` called every frame

**File:** [lib/game/brick_breaker_game.dart](../../../lib/game/brick_breaker_game.dart)

Both methods call `.whereType<T>()` on `_provider.children` **every frame**. During gameplay this is O(n_children) × 60fps. Currently n is small (< 20), so it's acceptable. If performance degrades as children grow:

**Fix:** Track a dirty flag – only run sync when `gameBloc.state` reference changes:
```dart
GameState? _lastSyncedState;

void _syncBalls(GameState state) {
  if (state == _lastSyncedState) return;
  // ... sync logic
}
```

---

### HIGH – `HapticFeedback` called from the game loop thread

**Files:**
- [lib/game/components/brick_component.dart](../../../lib/game/components/brick_component.dart) – `onNewState`
- [lib/game/components/ball_component.dart](../../../lib/game/components/ball_component.dart) – `update`

`HapticFeedback` triggers a platform channel call. In Flutter, Flame runs on the UI thread so this is technically safe, but platform channel calls add non-deterministic latency. If haptic causes noticeable stuttering, wrap in a post-frame callback:

```dart
WidgetsBinding.instance.addPostFrameCallback((_) {
  HapticFeedback.lightImpact();
});
```

Or check `SettingsBloc.isVibrationEnabled` before calling (also avoids unnecessary calls).

---

### MEDIUM – O(n²) brick state lookup in `onNewState`

**File:** [lib/game/components/brick_component.dart](../../../lib/game/components/brick_component.dart)

```dart
// Called on ALL 36 BrickComponents every time ANY brick is hit:
final updated = state.bricks.where((b) => b.id == brickId).firstOrNull;
```

With 36 bricks this is 36 × 36 = 1296 comparisons per hit. At 60fps it's negligible, but at high brick counts it compounds.

**Fix:** Pass `state.bricks` as a `Map<int, Brick>` instead of a `List<Brick>`. Requires changing `GameState.bricks` type or building a lookup map once in GamePage.

---

### MEDIUM – `_checkLevelCleared` runs on every status change

**File:** [lib/game/brick_breaker_game.dart](../../../lib/game/brick_breaker_game.dart)

Iterates all bricks on every status transition. Move this check to `GameBloc._onBrickHit` (only runs when a brick is hit):

```dart
void _onBrickHit(BrickHit event, Emitter<GameState> emit) {
  // ... existing logic ...
  final allCleared = updatedBricks
      .where((b) => !b.isIndestructible)
      .every((b) => b.isDestroyed);
  if (allCleared) {
    emit(state.copyWith(status: GameStatus.levelComplete, ...));
  }
}
```

This removes the Flame-side polling loop entirely.

---

### LOW – `Paint` objects

Verify all `Paint` instances are cached (not created inside `render()`). Currently:
- `BrickComponent._dotPaint` – cached in `onLoad`
- `PowerUpComponent._dotPaint` – static cached
- `BrickParticleComponent` – creates Paint per particle (expected, particles are short-lived)

---

### LOW – Ball count explosion

`tripleBall` power-up multiplies ball count by 3 per collection. 3 balls → 9 → 27 → ... Each ball runs collision detection every frame. Consider capping `state.balls.length` at a reasonable maximum (e.g. 12) in `GameBloc._onPowerUpCollected`.

---

## How to profile

```bash
flutter run --profile
```

Then open DevTools → Performance tab. Look for:
- Long frames in the flame chart (> 16ms = drop below 60fps)
- Repeated allocations in the heap (GC pressure)
- Platform channel calls correlating with frame drops
