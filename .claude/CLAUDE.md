# BrickBreaker – Project Rules for Claude Code

## Project Overview
Pixel art Brick Breaker game built with **Flutter + Flame** for iOS & Android.
Power-ups: Multi-ball. Visual style: Pixel art / retro. Input: Touch, portrait mode.

---

## Architecture

### Clean Architecture – strict layer separation

```
lib/
├── core/           # Shared utilities, constants, theme
├── domain/         # Entities, repository interfaces, use cases (NO Flutter deps)
├── data/           # Repository implementations, data sources, models
├── presentation/   # BLoC, pages, widgets (Flutter UI)
└── game/           # Flame game engine components
```

### Dependency rules
- `domain` → NO imports from `data`, `presentation`, or `game`
- `data` → may import `domain` only
- `presentation` → may import `domain` and `data`
- `game` → may import `domain` and `presentation/bloc`
- Dependency injection via constructor parameters (no service locators)

---

## State Management: BLoC

- Use `flutter_bloc` + `flame_bloc` for all state
- Every feature gets its own BLoC: `GameBloc`, `SettingsBloc`
- Events are immutable, named as past-tense actions: `GameStarted`, `BallLost`, `PowerUpCollected`
- States are immutable data classes extending `Equatable`
- BLoCs contain NO UI code and NO Flame-specific code
- Game component state changes go through BLoC events, not direct mutation

### BLoC structure per feature
```
presentation/bloc/<feature>/
  <feature>_bloc.dart
  <feature>_event.dart
  <feature>_state.dart
```

---

## Test-First / TDD

- **Write tests BEFORE implementation** for all domain and BLoC logic
- Test file mirrors source file path under `test/`
- Every public method in `domain/` and `presentation/bloc/` must have tests
- Use `bloc_test` for BLoC testing, `mocktail` for mocking
- Flame component tests go in `test/game/`

### Test naming
```dart
// Given-When-Then format
test('given full health, when ball lost, then health decreases by 1', () { ... });
```

### Minimum coverage targets
- Domain entities & use cases: 100%
- BLoC: 100%
- Data repositories: 80%
- Flame components: 60%

---

## Flame Game Components

- All game objects extend `FlameComponent` or its subclasses
- Components are pure visual/physics; state lives in BLoC
- Use `HasCollisionDetection` mixin for collision handling
- Particle effects use Flame's built-in `ParticleSystemComponent`
- Components communicate state changes via `GameBloc` events

### Component naming
- `BallComponent` – the ball(s)
- `PaddleComponent` – the player paddle
- `BrickComponent` – individual bricks
- `PowerUpComponent` – falling power-up items
- `BrickParticleComponent` – brick destruction particles

---

## Domain Entities

Entities are pure Dart classes with `Equatable`, no Flutter or Flame imports:
- `Ball` – position, velocity, radius
- `Brick` – position, size, health, type, power-up type
- `Paddle` – position, width
- `PowerUp` – type enum, position
- `Level` – brick grid, background id
- `GameConfig` – lives, ball speed, paddle width

---

## Coding Standards

- Dart naming: `camelCase` variables/methods, `PascalCase` classes, `snake_case` files
- All classes, methods, and fields must have explicit types (no `var` in class scope)
- Use `const` constructors wherever possible
- Prefer `final` fields; avoid mutable state outside BLoC
- Max file length: 200 lines – split into smaller files if exceeded
- No `print()` – use `debugPrint()` in debug mode only
- No magic numbers – define constants in `core/constants/`

---

## Project-Specific Rules

### Pixel Art Rendering
- Disable anti-aliasing for pixel-perfect rendering: `Paint()..filterQuality = FilterQuality.none`
- Use nearest-neighbor scaling for all sprites
- Sprites live in `assets/images/` as PNG with transparent backgrounds
- Tile size: 16×16 px base unit

### Touch Controls
- Paddle follows horizontal finger position (drag/pan gesture)
- Ball launches on first tap if in `ready` state
- Settings and pause accessible via on-screen buttons only (no swipe gestures that conflict with gameplay)

### Audio
- Use `flutter_soloud` for all music (procedural chiptune synthesis) and `SfxEngine` for sound effects
- Music is represented as `const Track` data structures (see `lib/audio/tracks/`) – no MP3/OGG music files
- SFX can use short waveform bursts via `SfxEngine`
- All audio is controlled via `SettingsBloc` (mute/unmute) → `MusicEngine.instance.setEnabled(bool)` + `SfxEngine.instance.setEnabled(bool)`
- Audio singletons: `MusicEngine.instance`, `SfxEngine.instance` – init in `main()` before `runApp()`

### Levels
- Level definitions stored as JSON in `assets/levels/`
- Level schema: `{ "id": int, "bricks": [{ "row": int, "col": int, "health": int, "type": string }] }`
- Load levels via `LoadLevelUseCase`

### Power-Up: Multi-ball
- Triggered by collecting `PowerUpType.multiBall`
- Spawns 2 additional `BallComponent` instances
- Extra balls are tracked in `GameState.activeBalls`
- Game continues as long as ≥1 ball is active

---

## Git Conventions
- Branch: `feature/<name>`, `fix/<name>`, `refactor/<name>`
- Commit: conventional commits – `feat:`, `fix:`, `test:`, `refactor:`, `chore:`
- Never commit generated files or assets not owned by the project

---

## File: analysis_options.yaml
Linting based on `flutter_lints` with these additional rules enabled:
- `prefer_const_constructors`
- `prefer_final_fields`
- `avoid_dynamic_calls`
- `always_declare_return_types`
