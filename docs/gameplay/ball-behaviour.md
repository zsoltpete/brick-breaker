# Ball Behaviour

## Speed
| Constant | Value |
|----------|-------|
| `GameConstants.initialBallSpeed` | 320 px/s |
| `GameConstants.maxBallSpeed` | 600 px/s |

Speed is clamped to `maxBallSpeed` after every velocity modification.

## Wall bounce
- **Left / right walls:** horizontal velocity component negated (`dx = -dx`)
- **Top wall:** vertical velocity component negated (`dy = -dy`)
- **Bottom edge:** ball is considered lost — `BallLost` event fired

## Paddle bounce
- Angle depends on where the ball hits the paddle relative to its center
- Center hit → near-vertical bounce; edge hit → steep angle
- Velocity magnitude is preserved (no speed change from paddle)

## Brick collision
- Ball velocity component perpendicular to the hit face is reversed
- Brick receives `BrickHit` — `BrickHitsProcessed` event batched per frame
- Multiple balls hitting multiple bricks in one frame are batched into a single `BrickHitsProcessed` event to avoid O(n²) BLoC emissions

## Launch mechanic
- Game starts in `ready` state: a preview ball sits above the paddle and tracks its horizontal movement
- **Tap or pan-end** in `ready` state fires `BallLaunched` event
- Ball launches at ~45° upward angle based on current paddle position
- There is **no auto-launch** — the user must always tap

## Multi-ball behaviour
- `multiBall` power-up: 2 new balls spawn from the first active ball's position
- `tripleBall` power-up: each current ball spawns 2 extras (doubles count)
- All active balls are tracked in `GameState.activeBalls`
- A life is only decremented when **all** balls leave the bottom simultaneously

## Reset after life lost
1. All `BallComponent` instances removed from Flame tree
2. Paddle repositioned to center
3. New preview ball placed above paddle
4. State returns to `ready` — player must tap to relaunch
