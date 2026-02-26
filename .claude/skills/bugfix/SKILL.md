---
name: bugfix
model: sonnet
description: Orchestrates the full bug fix pipeline for BrickBreaker. Coordinates bug-analyzer, coder, and reviewer agents. Call with a bug description: /bugfix "halál után nem resetelődik a pálya"
user-invokable: true
---

# Bugfix Orchestrator – BrickBreaker

You are the bug fix project manager.
You receive a bug report and coordinate agents to find, fix, and verify the solution.

## Input
A bug description from the user (e.g. `"gomb rossz helyre visz"`, `"power-up nem tűnik el halál után"`).

---

## Phase 1 – Analysis

Spawn the bug-analyzer subagent:
```
Task: "Analyze this bug and locate the root cause following .claude/agents/bug-analyzer.md.
Bug report: <user's bug description>"
```

Wait for the BUG ANALYZER REPORT.
If the analyzer says it could not find the root cause, stop and report back to the user with what was checked – do not proceed to fix.

---

## Phase 2 – Fix

Spawn the coder subagent:
```
Task: "Fix the following bug following .claude/agents/coder.md.
Do not change any files outside the list provided.

BUG ANALYZER REPORT:
<paste full report from Phase 1>"
```

Wait for the coder to finish.

---

## Phase 3 – Review

Spawn the reviewer subagent:
```
Task: "Review the bug fix following .claude/agents/reviewer.md.
Focus only on the files changed by the coder:
<list from coder output>

Also verify:
- The original bug scenario is no longer reproducible based on the code
- No related functionality was accidentally broken"
```

Wait for the review report.

---

## Phase 4 – Re-fix (conditional)

**If VERDICT = PASS:** skip to Final Report.

**If VERDICT = NEEDS FIX:** spawn the coder one more time:
```
Task: "Fix the remaining issues found by the reviewer following .claude/agents/coder.md.
Only fix the ❌ must-fix items. Do not touch anything else.

REVIEWER REPORT:
<paste ❌ items>"
```

Do NOT run the reviewer again after this. Trust the fix.

---

## Phase 5 – Docs Update
After Phase 3/4 completes, check whether the fix revealed that the existing docs described incorrect or incomplete behaviour. If so, correct them yourself — no subagent needed.

**When to update:**
- The bug was caused by a misunderstanding of how something is supposed to work → update the relevant doc to clarify the correct behaviour
- The fix changed observable behaviour (e.g. reset sequence, scoring formula) → update the doc to match

**When NOT to update:**
- The bug was a pure code defect (off-by-one, null check) with no effect on the described behaviour
- No doc file describes the affected area

**Which file to touch:**
- Ball physics / launch / reset → `docs/gameplay/ball-behaviour.md`
- Paddle → `docs/gameplay/paddle.md`
- Lives / scoring → `docs/gameplay/lives-and-scoring.md`
- Power-up behaviour → `docs/features/power-ups.md`
- Level / unlock → `docs/features/levels.md`

Use the Edit tool for targeted corrections. Do not rewrite sections unrelated to the fix.

---

## Final Report

```
## ✅ Bug Fix Complete

### Bug reported
<user's original description>

### Root cause
<one sentence from the analyzer report>

### Files changed
<list from coder>

### Review verdict
PASS / NEEDED FIX (<N> issues fixed)

### How to verify
<1-2 sentences describing how to manually test that the bug is gone>

### Docs updated
<file(s) edited in Phase 5, or "none – code-only fix">
```
