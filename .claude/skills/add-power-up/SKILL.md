---
name: add-power-up
description: Use when adding a new power-up type to the BrickBreaker game. Provides a complete step-by-step checklist covering domain, theme, data, visuals, game logic, and level JSON. Triggers on: power-up, powerup, new effect, multiBall, tripleBall.
user-invokable: true
---

# Add a New Power-Up Type

Follow these steps **in order** every time a new power-up is added.

---

## 1. Domain – add the type

**File:** `lib/domain/entities/power_up_type.dart`

```dart
enum PowerUpType {
  multiBall,
  tripleBall,
  myNewPowerUp,   // ← add here
}
```

---

## 2. Theme – add a color

**File:** `lib/core/theme/app_colors.dart`

```dart
static const Color powerUpMyNewPowerUp = Color(0xFFXXXXXX); // choose a unique color
```

---

## 3. Data – parse from JSON

**File:** `lib/data/models/level_model.dart` → `_parsePowerUp()`

```dart
case 'myNewPowerUp':
  return PowerUpType.myNewPowerUp;
```

---

## 4. Visual – icon on brick and falling pickup

Both components use `switch` statements that must be exhaustive:

### `lib/game/components/brick_component.dart`

Add to **both** `_symbolForPowerUp` and `_iconColorForPowerUp`:

```dart
case PowerUpType.myNewPowerUp:
  return '×N';   // symbol shown on the brick

case PowerUpType.myNewPowerUp:
  return AppColors.powerUpMyNewPowerUp;
```

### `lib/game/components/power_up_component.dart`

Add to **both** `_colorForType` and `_symbolForType`:

```dart
case PowerUpType.myNewPowerUp:
  return AppColors.powerUpMyNewPowerUp;

case PowerUpType.myNewPowerUp:
  return '×N';   // symbol shown on the falling pickup
```

---

## 5. Game logic – implement the effect

**File:** `lib/presentation/bloc/game/game_bloc.dart` → `_onPowerUpCollected()`

```dart
} else if (collected.type == PowerUpType.myNewPowerUp) {
  // implement effect here
  // e.g. for ball-related: modify state.balls
  // e.g. for paddle: emit paddle.copyWith(width: ...)
}
```

---

## 6. Haptic feedback

Add `HapticFeedback` in the right component when the effect fires:
- Ball-related effects → usually automatic (ball spawn handled by `_syncBalls`)
- Paddle changes → in `paddle_component.dart`

See the `add-haptic-button` skill for intensity guide.

---

## 7. Add to a level

**File:** `assets/levels/level_XX.json`

```json
{ "row": 2, "col": 5, "health": 1, "powerUp": "myNewPowerUp" }
```

---

## Checklist

- [ ] `PowerUpType` enum updated
- [ ] Color added to `AppColors`
- [ ] JSON parser updated in `LevelModel`
- [ ] `brick_component.dart` symbol + color switch cases added
- [ ] `power_up_component.dart` color + symbol switch cases added
- [ ] `game_bloc.dart` effect logic added
- [ ] Added to at least one level JSON
