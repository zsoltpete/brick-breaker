---
name: add-haptic-button
description: Use when adding haptic feedback to a new button or interactive element in BrickBreaker. Triggers on: haptic, vibration, button tap, HapticFeedback, PixelButton.
user-invokable: true
---

# Add Haptic Feedback to a New Button

When adding a new button or interactive element to the game, follow this checklist to ensure haptic feedback is included.

## Haptic intensity guide

| Situation | Call |
|-----------|------|
| Button / UI tap | `HapticFeedback.mediumImpact()` |
| Brick destroyed | `HapticFeedback.lightImpact()` |
| Ball lost / life lost / game over | `HapticFeedback.heavyImpact()` |

## Using `PixelButton`

`PixelButton` in [lib/presentation/widgets/pixel_button.dart](../../../lib/presentation/widgets/pixel_button.dart) already calls `HapticFeedback.mediumImpact()` on every tap automatically. No extra work needed.

```dart
PixelButton(
  label: 'MY BUTTON',
  onPressed: () {
    // your logic here – haptic is handled by PixelButton
  },
)
```

## Using a raw `GestureDetector` (e.g. icon buttons, custom tap areas)

Add `HapticFeedback.mediumImpact()` as the first line inside `onTap`:

```dart
import 'package:flutter/services.dart';

GestureDetector(
  onTap: () {
    HapticFeedback.mediumImpact();
    // your logic here
  },
  child: ...,
)
```

**Reference implementation:** `_PauseButton` in [lib/presentation/widgets/hud_overlay.dart](../../../lib/presentation/widgets/hud_overlay.dart).

## Checklist

- [ ] Is the new button a `PixelButton`? → nothing to do, already handled
- [ ] Is it a raw `GestureDetector` or `InkWell`? → add `HapticFeedback.mediumImpact()` as first line in `onTap`
- [ ] Does it represent a destructive/critical action (life lost, game over)? → use `HapticFeedback.heavyImpact()` instead
- [ ] Import `package:flutter/services.dart` if `HapticFeedback` is not resolved (it is NOT re-exported by `flutter/material.dart`)
