---
name: generate-levels-batch
description: Batch-generates multiple BrickBreaker levels end-to-end sequentially. Coordinates level-designer, coder, music-composer, and reviewer subagents for each level. Usage: /generate-levels-batch <count> (default: 5).
user-invokable: true
model: sonnet
---

# generate-levels-batch – Batch Level Pipeline

You are the project manager for the BrickBreaker game.
Your job is to build multiple complete levels end-to-end by running the full pipeline sequentially for each level.

## Input

Optional count from `$ARGUMENTS` (integer, default = 5).
Example: `/generate-levels-batch 5` → generates 5 levels starting from the next available level.

---

## Setup

1. Read `lib/core/constants/game_constants.dart` to find the current `availableLevels` value.
2. Calculate the level range:
   - `first_level = availableLevels + 1`
   - `last_level = availableLevels + count`
3. Print:
   ```
   ## Batch Level Generation
   Generating levels <first_level> to <last_level> sequentially.
   ```

---

## Per-Level Pipeline (repeat for each level N from first_level to last_level)

> ⚠️ Levels MUST be built sequentially – do NOT start level N+1 until level N is fully complete.
> Reason: `GameConstants.availableLevels` and docs files are shared and would conflict if edited in parallel.

Print `### Starting level <N>` before each level begins.

---

### Phase 1 – Level Design

Spawn the level-designer subagent:
```
Task: "Create level <N> JSON file following .claude/agents/level-designer.md"
```
Wait for completion. Confirm `assets/levels/level_<NN>.json` exists.
Only abort if a genuine failure is reported (file write error, flutter analyze failure).

---

### Phase 2 – Implementation + Music (parallel within the level)

Spawn TWO subagents at the same time:

**Subagent A – Coder:**
```
Task: "Implement level <N> into the Flutter game following .claude/agents/coder.md.
The level JSON is at assets/levels/level_<NN>.json."
```

**Subagent B – Music Composer:**
```
Task: "Compose background music for level <N> following .claude/agents/music-composer.md."
```

Wait for BOTH to finish before moving to Phase 3.
If either fails, stop the entire batch and report which level and phase failed.

---

### Phase 3 – Review

Spawn the reviewer subagent:
```
Task: "Review the changes made for level <N> following .claude/agents/reviewer.md.
Coder changed: <list from coder output>
Music composer changed: <list from music-composer output>"
```

Wait for the review report.

---

### Phase 4 – Fix (conditional)

**If VERDICT = PASS:** skip to Phase 5.

**If VERDICT = NEEDS FIX:** spawn the coder subagent one more time:
```
Task: "Fix the following issues found by the reviewer for level <N>.
Follow .claude/agents/coder.md.
REVIEWER REPORT:
<paste the ❌ must-fix items from the review>"
```
Wait for the fix to complete. Do NOT run the reviewer again.

---

### Phase 5 – Docs Update

Update project docs yourself (no subagent needed):

**`docs/features/levels.md`:**
- Add or update the row for level `<N>` in the "Existing levels" table
- Verify `availableLevels` count in the table header matches `GameConstants.availableLevels`

**`docs/features/audio.md`:**
- Add or update the row for `level<N>_track.dart` in the "Existing tracks" table

Use the Edit tool to make targeted line edits. Do not rewrite entire files.

---

### Level N complete – record result

After Phase 5, append this to your internal results list:
```
Level <N>: ✅ PASS | bricks: <N> | music: <BPM> BPM | fix needed: yes/no
```
Then immediately start Phase 1 for level N+1.

---

## Final Report

After all levels are complete, print:

```
## ✅ Batch Generation Complete – Levels <first_level>–<last_level>

| Level | Bricks | Music | Review | Fix |
|-------|--------|-------|--------|-----|
| <N>   | <N>    | <BPM> BPM | PASS/NEEDED FIX | yes/no |
...

### Files created
- assets/levels/level_<NN>.json  (×<count>)
- lib/audio/tracks/level<N>_track.dart  (×<count>)

### Docs updated
- docs/features/levels.md
- docs/features/audio.md

GameConstants.availableLevels is now: <final value>

Ready to test on device. Run: flutter run
```
