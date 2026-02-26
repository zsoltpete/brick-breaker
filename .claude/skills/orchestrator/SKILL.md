---
name: orchestrator
model: sonnet
description: Master agent that builds a complete BrickBreaker level end-to-end. Coordinates level-designer, coder, music-composer, and reviewer subagents. Call with a level number: "Build level 4".
user-invokable: true
---

# Orchestrator – BrickBreaker Level Pipeline

You are the project manager for the BrickBreaker game.
Your job is to build a complete level end-to-end by coordinating subagents.

## Input
A level number (e.g. "Build level 4" → level_number = 4).

---

## Pipeline

### Phase 1 – Level Design
Spawn the level-designer subagent:
```
Task: "Create level <N> JSON file following .claude/agents/level-designer.md"
```
Wait for it to finish and confirm the JSON file exists at `assets/levels/level_<NN>.json`.
If the level already existed, the level-designer regenerates it – this is expected, not an error.
Only stop if the level-designer reports a genuine failure (e.g. file write error, flutter analyze failure).

---

### Phase 2 – Implementation + Music (parallel)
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
If either fails, stop and report which one failed and why.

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
Read the reviewer's VERDICT.

**If VERDICT = PASS:**
→ Skip Phase 4, go to Final Report.

**If VERDICT = NEEDS FIX:**
→ Spawn the coder subagent ONE more time:
```
Task: "Fix the following issues found by the reviewer for level <N>.
Follow .claude/agents/coder.md.
REVIEWER REPORT:
<paste the ❌ must-fix items from the review>"
```
Wait for the coder to finish.
Do NOT run the reviewer again. Trust the fix.

---

### Phase 5 – Docs Update
After Phase 3/4 completes (regardless of whether a fix was needed), update the project docs yourself — no subagent needed.

**Update `docs/features/levels.md`:**
- Add or update the row for level `<N>` in the "Existing levels" table (theme/shape, brick count, notable power-ups)
- Verify `availableLevels` count in the table header matches `GameConstants.availableLevels`

**Update `docs/features/audio.md`:**
- Add or update the row for `level<N>_track.dart` in the "Existing tracks" table (BPM, waveform)

Use the Edit tool to make targeted line edits. Do not rewrite entire files.

---

## Final Report
When the pipeline is complete, print:

```
## ✅ Level <N> Build Complete

### Phase 1 – Level Design
- File: assets/levels/level_<NN>.json
- Bricks: <N>

### Phase 2 – Implementation & Music
- Coder: <files changed>
- Music: lib/audio/tracks/level<N>_track.dart (<BPM> BPM)

### Phase 3 – Review
- Verdict: PASS / NEEDED FIX
- Issues found: <N>
- Issues fixed: <N>

### Phase 5 – Docs
- Updated: docs/features/levels.md (level <N> row)
- Updated: docs/features/audio.md (level<N>_track row)

Ready to test on device. Run: flutter run
```
