import 'package:flutter/painting.dart';

/// Static symbol-drawing helpers for [PowerUpComponent].
///
/// Each method draws a pixel-art icon centred inside a
/// [GameConstants.tileSize] × [GameConstants.tileSize] tile.
/// All methods receive cached [Paint] arguments so no new [Paint] objects
/// are allocated on the render path.
class PowerUpSymbols {
  // Private constructor – utility class, not intended to be instantiated.
  const PowerUpSymbols._();

  /// Two white dots side by side – multi-ball icon.
  static void drawMultiBall(Canvas canvas, Paint white) {
    canvas.drawCircle(const Offset(5, 8), 2, white);
    canvas.drawCircle(const Offset(11, 8), 2, white);
  }

  /// Three white dots – triple-ball icon.
  static void drawTripleBall(Canvas canvas, Paint white) {
    canvas.drawCircle(const Offset(4, 8), 2, white);
    canvas.drawCircle(const Offset(8, 8), 2, white);
    canvas.drawCircle(const Offset(12, 8), 2, white);
  }

  /// Downward arrow – slow-ball icon.
  static void drawSlowBall(Canvas canvas, Paint white) {
    canvas.drawRect(const Rect.fromLTWH(7, 2, 2, 8), white);
    final Path arrow = Path()
      ..moveTo(4, 10)
      ..lineTo(12, 10)
      ..lineTo(8, 14)
      ..close();
    canvas.drawPath(arrow, white);
  }

  /// Narrow horizontal bar – narrow-paddle icon.
  static void drawNarrowPaddle(Canvas canvas, Paint white) {
    canvas.drawRect(const Rect.fromLTWH(4, 7, 8, 2), white);
  }

  /// Upward arrow – fast-ball icon.
  static void drawFastBall(Canvas canvas, Paint white) {
    canvas.drawRect(const Rect.fromLTWH(7, 4, 2, 8), white);
    final Path upArrow = Path()
      ..moveTo(4, 6)
      ..lineTo(12, 6)
      ..lineTo(8, 2)
      ..close();
    canvas.drawPath(upArrow, white);
  }

  /// Hollow circle – ghost-ball icon.
  ///
  /// [outline] must be a stroke [Paint] (PaintingStyle.stroke) to produce
  /// the hollow effect; use the caller's cached `_outlineWhitePaint`.
  static void drawGhostBall(Canvas canvas, Paint outline) {
    canvas.drawCircle(const Offset(8, 8), 5, outline);
  }
}
