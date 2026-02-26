# Lives and Scoring

## Lives
- Start: `GameConstants.initialLives = 3`
- Displayed as heart icons in `HudOverlay`
- Decremented on `BallLost` when no active balls remain
- Reaching 0 lives triggers `GameStatus.gameOver`

## Haptic feedback
| Event | Haptic |
|-------|--------|
| Brick destroyed | Light impact |
| Ball lost | Heavy impact |
| UI button pressed | Medium impact |

## Scoring
| Event | Points |
|-------|--------|
| Brick destroyed | +10 |
| Power-up collected | +50 |
| Level complete bonus | +500 |

Score displayed in HUD as 6-digit zero-padded string (e.g. `000370`).

## High score
- Stored in SharedPreferences via `saveHighScoreUseCase`
- Updated in `GameBloc._onLevelCleared` if current score > stored high score
- Displayed on game-over overlay alongside current score

## Level complete detection
- Checked inline in `GameBloc._onBrickHitsProcessed`
- Condition: all non-indestructible bricks have `health <= 0`
- On detect: `+500` score bonus, status → `levelComplete`, music stops, level-complete SFX plays
