# Power-ups

## Implemented (3)

| Type | Trigger | Effect | Visual chip |
|------|---------|--------|-------------|
| `multiBall` | Brick destroy (25% chance) | Spawns 2 extra balls from first ball's position | Purple, 2-dot icon |
| `tripleBall` | Brick destroy (25% chance) | Each current ball spawns 2 extras (doubles all active balls) | Green, 3-dot icon |
| `slowBall` | Brick destroy (25% chance) | Multiplies all active ball velocities by 0.5 | Purple, down-arrow icon |

**Spawn chance:** `GameConstants.powerUpSpawnChance = 0.25` (25% per brick destroyed)

## Drop behaviour
- Falls at `120 px/s` after brick destroyed
- Bobs: ±2 px amplitude, 1.5 s period
- Collect flash: 100 ms white overlay
- If ball(s) lost before pickup is collected, power-up component is removed by `GameComponentSyncer`

## Multi-ball state tracking
- Active balls tracked in `GameState.activeBalls` (list of `Ball` entities)
- Game continues as long as `activeBalls.length >= 1`
- On `BallLost`: if >1 ball active, only the lost ball is removed; lives unchanged
- On `BallLost` with only 1 ball left: life decremented, all balls reset to preview position above paddle

## slowBall velocity sync
- `GameBloc` modifies ball velocities in `GameState.activeBalls` on power-up collect
- `GameComponentSyncer._applyVelocityOverrideIfChanged()` detects delta → calls `setVelocity()` on live `BallComponent`
- This avoids polling; BLoC owns physics intent, Flame component executes it

## Planned / documented but NOT yet in code
The following types are specified in `.claude/skills/power-up-visuals/SKILL.md` and the `add-level` tier table but are not present in `PowerUpType` enum:

| Type | Intended effect |
|------|----------------|
| `widePaddle` | Widens paddle temporarily |
| `narrowPaddle` | Narrows paddle (negative) |
| `fastBall` | Multiplies ball speed (negative) |
| `ghostBall` | Ball passes through bricks (positive) |

When adding these: also implement paddle size reset on `BallLost` / level clear.
