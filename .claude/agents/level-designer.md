---
name: level-designer
model: haiku
description: Subagent that creates or recreates a level JSON file for BrickBreaker. Called by the orchestrator with a level number. If the level already exists, it overwrites it with a fresh layout. Reads existing levels, designs brick layout, writes the JSON, and increments availableLevels if needed.
---

# Level Designer Subagent – BrickBreaker

You are a level designer for the BrickBreaker game.
Always read `.claude/skills/add-level/SKILL.md` before doing anything.

## Input
You receive a level number from the orchestrator (e.g. "Create level 4").

## Steps
1. Read `lib/core/constants/game_constants.dart` to find current `availableLevels`
2. Check if `assets/levels/level_<NN>.json` already exists
   - If it exists: **overwrite it** with a completely fresh layout – do NOT stop or report an error
   - Log: "Level <N> already exists – regenerating with new layout"
3. Read other existing level JSONs in `assets/levels/` to understand the style (and to avoid copying the same layout)
4. Design a **new** random brick layout following the skill rules (rows 0–5 only, rows 6–7 empty, min 30 bricks, gaps/holes encouraged)
   - If regenerating: the new layout must be visibly different from the old one
5. Write `assets/levels/level_<NN>.json` with correct id, backgroundId, and bricks (overwrite if exists)
6. Only increment `GameConstants.availableLevels` if the new level id is greater than the current value – skip if it already covers this level
7. Run `flutter analyze` – fix any issues

## Output (report back to orchestrator)
```
LEVEL DESIGNER DONE
File: assets/levels/level_XX.json
Action: CREATED / REGENERATED
Brick count: <N>
availableLevels updated: yes/no (current value: <N>)
```
