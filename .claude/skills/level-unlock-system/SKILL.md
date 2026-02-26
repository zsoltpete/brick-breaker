---
name: level-unlock-system
description: Reference documentation for the BrickBreaker level unlock system. Explains the unlock rules, architecture, persistence, and how to add new levels.
---

# Level Unlock System

## Rule
A level can only be started if **all previous levels have been completed**.
- Level 1 is always unlocked.
- Level N (N > 1) is unlocked only when level N-1 is in the `completedLevels` set.

## Architecture

### Domain layer
- `GameRepository` interface: `loadCompletedLevels()` → `Future<Set<int>>`, `saveCompletedLevel(int levelId)` → `Future<void>`
- `LoadCompletedLevelsUseCase` – wraps `loadCompletedLevels()`
- `SaveCompletedLevelUseCase` – wraps `saveCompletedLevel()`

### Persistence
- `GameRepositoryImpl` stores completed levels as a comma-separated string in SharedPreferences under key `'completed_levels'`  (e.g. `"1,2,3"`).

### State – `LevelSelectionBloc`
- Event: `LevelSelectionLoaded`
- State: `LevelSelectionState { status, completedLevels, totalLevels }`
  - `isUnlocked(id)` → `id == 1 || completedLevels.contains(id - 1)`
  - `isCompleted(id)` → `completedLevels.contains(id)`
- Provided globally in `main.dart` with `totalLevels: GameConstants.availableLevels`

### Saving completion
`GameBloc._onLevelCleared` calls `_saveCompletedLevelUseCase(state.level!.id)` (fire-and-forget) alongside the high-score save.

### UI
- `LevelsPage` – grid (2 columns) of `_LevelTile` widgets
  - Locked tile: grey border + `[LOCK]` label, tap disabled
  - Unlocked tile: cyan border + `PLAY` label
  - Completed tile: yellow border + `[DONE]` label
- Reload on return from game: `Navigator.push(...).then((_) => bloc.add(LevelSelectionLoaded()))`
- Opened from `MenuPage` via the `LEVELS` button (secondary style)

## Adding a new level
1. Create `assets/levels/level_XX.json` with the next id.
2. Increment `GameConstants.availableLevels` in `game_constants.dart`.
3. Write a level JSON test if the shape is complex.
4. No other code changes needed – the unlock chain is automatic.
