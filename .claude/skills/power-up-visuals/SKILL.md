---
name: power-up-visuals
description: Use when implementing or rendering power-up icons in BrickBreaker. Defines the visual design, colors, and exact Canvas drawing instructions for every power-up type. Triggers on: power-up icon, power-up sprite, draw power-up, PowerUpComponent visual.
user-invokable: true
---

# Power-Up Visuals – BrickBreaker

All power-up icons are drawn procedurally using Flutter's `Canvas` API.
No PNG files. Every icon fits a **16×16 px** base tile, scaled up at render time.

---

## General rules

- Tile size: `16×16` logical pixels (use `GameConstants.tileSize`)
- Render via `Canvas.drawRect`, `Canvas.drawCircle`, `Canvas.drawPath`
- Disable anti-aliasing: `Paint()..filterQuality = FilterQuality.none..isAntiAlias = false`
- Every icon has a **colored background capsule** + **white symbol on top**
- Falling animation: gentle bob up/down, amplitude 2px, period 1.5s (use `SineComponent` or manual `update(dt)`)
- On collect: flash white for 100ms then disappear

---

## Color palette

| Power-up | Background color | Symbol color |
|----------|-----------------|--------------|
| tripleBall | `0xFF2ECC71` (green) | `0xFFFFFFFF` |
| widePaddle | `0xFF3498DB` (blue) | `0xFFFFFFFF` |
| slowBall | `0xFF9B59B6` (purple) | `0xFFFFFFFF` |
| narrowPaddle | `0xFFE74C3C` (red) | `0xFFFFFFFF` |
| fastBall | `0xFFF39C12` (orange) | `0xFFFFFFFF` |
| ghostBall | `0xFF95A5A6` (grey) | `0xFFFFFFFF` |

---

## Drawing instructions per power-up

All coordinates are relative to the top-left corner of the 16×16 tile.

---

### tripleBall – three dots `⋯`

Background: filled rounded rect, full tile, radius 3.
Symbol: 3 filled circles in a horizontal row, centered vertically.

```dart
// Background
canvas.drawRRect(
  RRect.fromLTRBR(0, 0, 16, 16, const Radius.circular(3)),
  Paint()..color = const Color(0xFF2ECC71),
);
// Three dots
final dotPaint = Paint()..color = const Color(0xFFFFFFFF);
canvas.drawCircle(const Offset(4, 8), 2, dotPaint);
canvas.drawCircle(const Offset(8, 8), 2, dotPaint);
canvas.drawCircle(const Offset(12, 8), 2, dotPaint);
```

---

### widePaddle – wide bar `▬`

Background: filled rounded rect, full tile, radius 3.
Symbol: thick horizontal rectangle, wider than tall, centered.

```dart
// Background
canvas.drawRRect(
  RRect.fromLTRBR(0, 0, 16, 16, const Radius.circular(3)),
  Paint()..color = const Color(0xFF3498DB),
);
// Wide bar
canvas.drawRRect(
  RRect.fromLTRBR(2, 6, 14, 10, const Radius.circular(2)),
  Paint()..color = const Color(0xFFFFFFFF),
);
```

---

### slowBall – downward arrow `↓`

Background: filled rounded rect, full tile, radius 3.
Symbol: vertical line + arrowhead pointing down.

```dart
// Background
canvas.drawRRect(
  RRect.fromLTRBR(0, 0, 16, 16, const Radius.circular(3)),
  Paint()..color = const Color(0xFF9B59B6),
);
// Arrow shaft
canvas.drawRect(
  const Rect.fromLTWH(7, 2, 2, 8),
  Paint()..color = const Color(0xFFFFFFFF),
);
// Arrowhead (triangle pointing down)
final path = Path()
  ..moveTo(4, 10)
  ..lineTo(12, 10)
  ..lineTo(8, 14)
  ..close();
canvas.drawPath(path, Paint()..color = const Color(0xFFFFFFFF));
```

---

### narrowPaddle – narrow bar `▪`

Background: filled rounded rect, full tile, radius 3.
Symbol: thin short horizontal rectangle, centered.

```dart
// Background
canvas.drawRRect(
  RRect.fromLTRBR(0, 0, 16, 16, const Radius.circular(3)),
  Paint()..color = const Color(0xFFE74C3C),
);
// Narrow bar
canvas.drawRRect(
  RRect.fromLTRBR(5, 6, 11, 10, const Radius.circular(2)),
  Paint()..color = const Color(0xFFFFFFFF),
);
```

---

### fastBall – lightning bolt `⚡`

Background: filled rounded rect, full tile, radius 3.
Symbol: diagonal lightning bolt path.

```dart
// Background
canvas.drawRRect(
  RRect.fromLTRBR(0, 0, 16, 16, const Radius.circular(3)),
  Paint()..color = const Color(0xFFF39C12),
);
// Lightning bolt
final bolt = Path()
  ..moveTo(10, 1)   // top right
  ..lineTo(5, 8)    // middle left
  ..lineTo(8, 8)    // middle notch
  ..lineTo(6, 15)   // bottom left
  ..lineTo(11, 7)   // middle right
  ..lineTo(8, 7)    // middle notch back
  ..close();
canvas.drawPath(bolt, Paint()..color = const Color(0xFFFFFFFF));
```

---

### ghostBall – hollow circle `◌`

Background: filled rounded rect, full tile, radius 3.
Symbol: circle outline only (stroke, not fill) with a small cross inside.

```dart
// Background
canvas.drawRRect(
  RRect.fromLTRBR(0, 0, 16, 16, const Radius.circular(3)),
  Paint()..color = const Color(0xFF95A5A6),
);
// Hollow circle
canvas.drawCircle(
  const Offset(8, 8),
  5,
  Paint()
    ..color = const Color(0xFFFFFFFF)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.5,
);
// Dashed effect – two small gaps (draw two arcs instead)
// Inner dot to suggest transparency
canvas.drawCircle(
  const Offset(8, 8),
  1.5,
  Paint()
    ..color = const Color(0xFFFFFFFF)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1,
);
```

---

## PowerUpComponent integration

```dart
class PowerUpComponent extends PositionComponent {
  final PowerUpType type;

  PowerUpComponent({required this.type})
      : super(size: Vector2.all(GameConstants.tileSize));

  double _bobTimer = 0;

  @override
  void update(double dt) {
    super.update(dt);
    // Gentle bob animation
    _bobTimer += dt;
    position.y += sin(_bobTimer * (2 * pi / 1.5)) * 2 * dt;
  }

  @override
  void render(Canvas canvas) {
    _drawBackground(canvas);
    _drawSymbol(canvas);
  }

  void _drawBackground(Canvas canvas) {
    // Use color from palette table above based on type
  }

  void _drawSymbol(Canvas canvas) {
    // Use drawing instructions above based on type
    switch (type) {
      case PowerUpType.tripleBall:   _drawTripleBall(canvas);
      case PowerUpType.widePaddle:   _drawWidePaddle(canvas);
      case PowerUpType.slowBall:     _drawSlowBall(canvas);
      case PowerUpType.narrowPaddle: _drawNarrowPaddle(canvas);
      case PowerUpType.fastBall:     _drawFastBall(canvas);
      case PowerUpType.ghostBall:    _drawGhostBall(canvas);
    }
  }
}
```

---

## Brick power-up indicator

Bricks that contain a power-up show a **14×14 px mini icon chip** centered on the brick face.
The brick background color stays **health-based** (red → orange → yellow) — never the power-up color.

Constant: `GameConstants.brickPowerUpChipSize = 14.0`

Chip position (relative to brick top-left, brick is 40×20):
```
chipX = (brickWidth  - chipSize) / 2  →  (40 - 14) / 2 = 13
chipY = (brickHeight - chipSize) / 2  →  (20 - 14) / 2 = 3
```

### Step 1 – translate canvas to chip origin
```dart
canvas.save();
canvas.translate(chipX, chipY);   // e.g. translate(13, 3)
```

### Step 2 – chip background (same rounded rect, same palette colors)
```dart
canvas.drawRRect(
  RRect.fromLTRBR(0, 0, 14, 14, const Radius.circular(2)),
  Paint()..color = <palette color for type>
         ..filterQuality = FilterQuality.none
         ..isAntiAlias = false,
);
```

### Step 3 – white symbol scaled to 14×14

All symbol coordinates below are relative to the 14×14 chip origin.

**multiBall** — 2 dots
```dart
canvas.drawCircle(const Offset(3.5, 7), 1.5, whitePaint);
canvas.drawCircle(const Offset(10.5, 7), 1.5, whitePaint);
```

**tripleBall** — 3 dots
```dart
canvas.drawCircle(const Offset(2.5, 7), 1.5, whitePaint);
canvas.drawCircle(const Offset(7,   7), 1.5, whitePaint);
canvas.drawCircle(const Offset(11.5,7), 1.5, whitePaint);
```

**slowBall** — downward arrow
```dart
// shaft
canvas.drawRect(const Rect.fromLTWH(6, 1, 2, 7), whitePaint);
// arrowhead
final path = Path()
  ..moveTo(3, 8)
  ..lineTo(11, 8)
  ..lineTo(7, 12)
  ..close();
canvas.drawPath(path, whitePaint);
```

### Step 4 – restore canvas
```dart
canvas.restore();
```

---

## Checklist (for coder agent)

- [ ] All icons use `FilterQuality.none` and `isAntiAlias = false`
- [ ] Colors match the palette table exactly
- [ ] Bob animation uses `dt` (frame-rate independent)
- [ ] `PowerUpComponent` renders correctly at `GameConstants.tileSize`
- [ ] On collect: 100ms white flash before removal
- [ ] `BrickComponent` renders mini chip for power-up bricks; brick background stays health-colored
- [ ] `GameConstants.brickPowerUpChipSize = 14.0` defined
- [ ] `flutter analyze` passes
