---
name: fix-layout
description: Use when fixing layout issues like paddle position, brick top offset, or HUD overlap in BrickBreaker. Triggers on: layout, positioning, paddle too low, bricks overlap, HUD.
user-invokable: true
---

# Fix Layout & Positioning

Review and fix common layout issues in the BrickBreaker game:

1. **Paddle position** – check `GameConstants.paddleBottomOffset` in [lib/core/constants/game_constants.dart](../../../lib/core/constants/game_constants.dart). Increase if the paddle is too close to the bottom edge (finger covers it). Current value: 100.0.

2. **Brick top offset** – check `GameConstants.brickTopOffset`. Increase if bricks overlap with the HUD (pause button, lives, score). Current value: 120.0.

3. **HUD overlap** – read [lib/presentation/widgets/hud_overlay.dart](../../../lib/presentation/widgets/hud_overlay.dart) and measure the rendered height. Make sure `brickTopOffset` is at least 20px below the HUD bottom edge.

After changing any constant, run:
```
flutter run
```
and verify visually on a device or simulator.
