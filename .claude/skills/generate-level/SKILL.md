---
name: generate-level
description: Generate a BrickBreaker level JSON file with a random layout for a given level number. Usage: /generate-level <level_number>.
user-invokable: true
---

# generate-level

Generate a BrickBreaker level JSON file with a random brick layout.

## Usage

```
/generate-level <level_number>
```

**Arguments** (from `$ARGUMENTS`): `<level_number>`

- `<level_number>` – integer ≥ 1 (must be > existing max level or match an existing level to overwrite)

## Grid constraints

- Columns: 0–9 (10 total), `GameConstants.brickColumns = 10`
- Active rows: **0–5 only** – rows 6–7 must remain empty (paddle space)
- All bricks use `"health": 1` and **no** `"type"` field (normal bricks only)
- No `"powerUp"` fields – clean layout (power-ups are added by the orchestrator separately)

## Random layout rules

- **Minimum 30 bricks**, maximum ~55 bricks
- Place bricks freely across rows 0–5 and cols 0–9
- Gaps and holes are **encouraged** – avoid solid filled rectangles
- The layout must look visually interesting: clusters, scattered sections, asymmetry
- Do NOT copy any existing level's layout – read existing JSONs first to ensure variety
- Emit bricks row by row, col ascending within each row

## Steps to execute

1. **Parse** `$ARGUMENTS`: first token = level number (integer).
   - If missing or invalid, print an error and stop.

2. **Read** existing levels in `assets/levels/` to avoid repeating a layout.

3. **Design** a random brick layout following the rules above. Be creative:
   - Consider leaving entire columns or rows empty for visual gaps
   - Consider diagonal-ish clusters, L-shapes, scattered islands
   - Aim for 30–50 bricks total

4. **Write** `assets/levels/level_<NN>.json` (zero-padded to 2 digits, e.g. `level_06.json`):
   ```json
   {
     "id": <level_number>,
     "backgroundId": <level_number - 1>,
     "bricks": [ ... ]
   }
   ```

5. **Update `GameConstants.availableLevels`** in
   `lib/core/constants/game_constants.dart` **only if** `<level_number>` is greater than
   the current value of `availableLevels`. Set it to `<level_number>`.

6. **Report** what was created: file path, brick count, and whether `availableLevels` was updated.