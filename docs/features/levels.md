# Levels

## JSON schema
```json
{
  "id": 1,
  "bricks": [
    { "row": 0, "col": 0, "health": 1, "type": "normal" },
    { "row": 0, "col": 1, "health": 2, "type": "powerUp", "powerUpType": "tripleBall" }
  ]
}
```
Files live in `assets/levels/level_NN.json` (zero-padded two digits).

**Brick types:** `"normal"` | `"powerUp"` | `"indestructible"`
**Health:** 1 = one hit (red), 2 = two hits (orange), 3+ = three+ hits (yellow). `"indestructible"` ignores health.

## Unlock system
- Level 1 is always unlocked
- Level N is unlocked when level N−1 has been completed
- Completed levels stored as comma-separated ints in SharedPreferences key `completed_levels`
- `GameBloc._onLevelCleared` calls `saveCompletedLevelUseCase` (fire-and-forget)
- `LevelSelectionBloc.isUnlocked(id)` = `id == 1 || completedLevels.contains(id - 1)`

For full unlock system details see `.claude/skills/level-unlock-system/SKILL.md`.

## Cheat codes
Cheat codes can be entered via the **ENTER CHEAT CODE** button on the Settings page; valid codes mark a preset set of levels as completed instantly. Codes are defined in `GameConstants.cheatCodes` (`Map<String, Set<int>>`); add a new entry there to introduce a new code without touching any other file.

## Adding a new level
1. Create `assets/levels/level_NN.json`
2. Increment `GameConstants.availableLevels` in `lib/core/constants/game_constants.dart`
3. Compose music track in `lib/audio/tracks/level<N>_track.dart`
4. Register track in `GamePage._trackForLevel(int id)`

Use `/orchestrator` or `/generate-level <shape> <N>` to automate steps 1–3.

## Existing levels
| # | Theme / shape | Bricks | Notable power-ups |
|---|--------------|--------|-------------------|
| 1 | Diamond/wave | 44 | tripleBall |
| 2 | (see JSON) | — | — |
| 3 | (see JSON) | — | — |
| 4 | "4" digit | 17 | tripleBall, slowBall |
| 5 | "5" digit | 23 | multiBall (×4), tripleBall (×1) — power-up on every row |
| 6 | Random diagonal cascade | 42 | slowBall (×4), multiBall (×3) |
| 7 | Random scattered clusters | 46 | tripleBall (×3), slowBall (×3), narrowPaddle (×1) |
| 8 | Random scattered gaps | 53 | multiBall (×3), tripleBall (×3), fastBall (×2) |
| 9 | Random scattered pattern | 35 | slowBall (×2), multiBall (×2), ghostBall (×2) |
| 10 | Random diagonal/checkered | 39 | tripleBall (×2), slowBall (×2), narrowPaddle (×2) |

`GameConstants.availableLevels = 10`, `GameConstants.maxLevels = 10` (0 slots remain – max reached).

## Tier-based power-up guidelines (from level-designer rules)
| Level tier | Positive power-ups | Negative power-ups |
|------------|-------------------|-------------------|
| 1–3 (easy) | multiBall, tripleBall | none |
| 4–6 (mid) | multiBall, tripleBall, widePaddle | slowBall |
| 7–10 (hard) | all positives | narrowPaddle, fastBall |

Indestructible bricks recommended at ≥level 3 to create obstacles.
