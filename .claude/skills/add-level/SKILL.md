---
name: add-level
description: Use when adding a new level to BrickBreaker. Covers JSON creation, brick layout, power-up placement rules, and updating the availableLevels constant. Triggers on: new level, add level, create level, third level, pálya.
user-invokable: true
---

# Add a New Level

Follow these steps **in order** every time a new level is added.

---

## Step 1 – Determine the next level id

Read `lib/core/constants/game_constants.dart` and find `availableLevels`.
**New level id = current `availableLevels` + 1.**

---

## Step 2 – Design the brick layout

Design a **random** brick layout using the 10-column grid (cols 0–9, rows 0–5).
Rows 6–7 must remain empty.

Rules:
- `health: 1` on all bricks
- **Minimum 30 bricks**, maximum ~55 bricks
- Gaps and holes are encouraged – avoid solid filled rectangles
- Read existing level JSONs in `assets/levels/` first to ensure visual variety

---

## Step 3 – Place power-ups according to the tier rules

### Tier table

The rule is about **types** (how many distinct power-up types appear).
**Quantity** of bricks carrying each type: minimum **15%**, maximum **30%** of total brick count.
Round to the nearest whole number; distribute evenly across the types for that level.

```
group 0 (levels 1–3):  1 positive type,  0 negative types
group 1 (levels 4–6):  2 positive types, 0 negative types
group 2 (levels 7+):   2 positive types, 1 negative type  ← no reset, continues forever
```

For level N ≥ 7, the specific types cycle every 3 levels:
`position = (N - 7) % 3`

| position | positive types              | negative type   |
|----------|-----------------------------|-----------------|
| 0        | `tripleBall` + `slowBall`   | `narrowPaddle`  |
| 1        | `multiBall` + `tripleBall`  | `fastBall`      |
| 2        | `slowBall` + `multiBall`    | `ghostBall`     |

Examples: level 7 → pos 0, level 8 → pos 1, level 9 → pos 2, level 10 → pos 0, level 11 → pos 1 …

For levels 1–6 use the original fixed assignments:
- Level 1 → `tripleBall`
- Level 2 → `multiBall`
- Level 3 → `slowBall`
- Level 4 → `tripleBall` + `slowBall`
- Level 5 → `multiBall` + `tripleBall`
- Level 6 → `slowBall` + `multiBall`

### Available power-up types

**Positive:**
| Type | JSON value |
|------|-----------|
| Triple ball | `"tripleBall"` |
| Multi ball | `"multiBall"` |
| Slow ball | `"slowBall"` |

**Negative (level 7+):**
| Type | JSON value |
|------|-----------|
| Narrow paddle | `"narrowPaddle"` |
| Fast ball | `"fastBall"` |
| Ghost ball | `"ghostBall"` |

### Placement rules
- Place power-up bricks on **middle-column bricks** (cols 3–6) only
- Spread them across different rows – never two power-up bricks on the same row
- No duplicate power-up types in the same level

### Reset rule (important – inform the reviewer)
> Paddle-size power-ups (`widePaddle`, `narrowPaddle`) **must reset to default size when the ball is lost.**
> This is a gameplay rule, not enforced in the JSON – flag it in the output so the reviewer can verify it is implemented correctly in the game code.

---

## Step 4 – Create the JSON file

**File:** `assets/levels/level_XX.json` (XX = zero-padded id, e.g. `level_06.json`)

```json
{
  "id": <levelId>,
  "backgroundId": <levelId - 1>,
  "bricks": [
    { "row": 0, "col": 2, "health": 1 },
    { "row": 0, "col": 4, "health": 1, "powerUp": "tripleBall" },
    { "row": 2, "col": 5, "health": 1, "powerUp": "slowBall" }
  ]
}
```

---

## Step 5 – Increment `availableLevels`

**File:** `lib/core/constants/game_constants.dart`

```dart
static const int availableLevels = <old + 1>;
```

---

## Step 6 – Run tests

```
flutter test test/domain/ test/presentation/
```

All tests must pass. No other code changes are needed.

---

## Checklist

- [ ] `assets/levels/level_XX.json` created with correct id and brick layout
- [ ] Layout is random, rows 0–5 only, minimum 30 bricks
- [ ] Power-ups placed according to tier table
- [ ] Power-up brick count is 15–30% of total brick count
- [ ] No two power-ups on the same row
- [ ] No duplicate power-up types in the same level
- [ ] Paddle-size reset rule flagged in output
- [ ] `GameConstants.availableLevels` incremented
- [ ] All tests pass

---

## Unlock rule (automatic)
Level N is only playable after level N-1 is completed. This is handled by `LevelSelectionBloc` – no code change needed.
See `.claude/commands/level-unlock-system.md` for architecture details.
