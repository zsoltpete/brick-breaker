---
name: performance
description: Repeatable performance audit pipeline for BrickBreaker. Scans the codebase for real frame-rate hotspots, fixes CRITICAL/HIGH issues, and reviews the result. Run after every major feature to catch regressions. Triggers on: performance, lag, fps, stutter, frame drop, optimize, lassú, lagol.
user-invokable: true
---

# Performance Audit Pipeline – BrickBreaker

Run this command after any major feature to verify no performance regression was introduced.
The pipeline is fully automated: analyze → fix (if needed) → review.

---

## Phase 1 – Analyze

Spawn the performance-analyzer subagent:
```
Task: "Scan the BrickBreaker codebase for performance hotspots following
.claude/agents/performance-analyzer.md"
```

Wait for the PERFORMANCE ANALYZER REPORT.

**If VERDICT = CLEAN:**
→ Skip Phase 2 and Phase 3. Go straight to Final Report.

**If VERDICT = ISSUES FOUND:**
→ Proceed to Phase 2.

---

## Phase 2 – Fix

Spawn the coder subagent with the analyzer report:
```
Task: "Fix the CRITICAL and HIGH performance issues listed below.
Follow .claude/agents/coder.md (Clean Architecture, max 200 lines,
flutter analyze must pass).
Only touch the files listed in the report – do not refactor anything else.

PERFORMANCE ANALYZER REPORT:
<paste full report from Phase 1>"
```

Wait for the coder to finish.

---

## Phase 3 – Review

Spawn the reviewer subagent:
```
Task: "Review the performance fixes following .claude/agents/reviewer.md.
Files changed: <list from coder output>

Also verify:
- Each CRITICAL/HIGH issue from the analyzer report is actually fixed
- No new performance anti-patterns were introduced
- No gameplay logic was accidentally broken
- flutter analyze passes, all tests pass"
```

Wait for the review report.

**If VERDICT = NEEDS FIX:**
→ Spawn the coder one more time with only the ❌ must-fix items.
→ Do NOT run the reviewer again after this.

---

## Final Report

```
## ✅ Performance Audit Complete

### Verdict
CLEAN – no issues found
or
FIXED – N issues resolved

### Issues found
| Severity | Issue | File |
|----------|-------|------|
| CRITICAL | ...   | ...  |
| HIGH     | ...   | ...  |

### Files changed
- <file> – <what changed>

### Issues NOT fixed (nice-to-have, left for later)
| Severity | Issue |
|----------|-------|
| MEDIUM   | ...   |
| LOW      | ...   |

### How to verify
flutter run --profile
Open DevTools → Performance tab → confirm no frames > 16ms during gameplay.
```

---

## When to run

| Trigger | Example |
|---------|---------|
| After a new feature | `/performance` after adding a new power-up |
| After a new level | `/performance` after `/orchestrator build level 5` |
| When lag is noticed | `/performance` when the game stutters |
| Before a release | `/performance` as a final quality gate |
