import 'dart:ui';

/// Pixel art retro color palette.
abstract final class AppColors {
  // Background
  static const Color background = Color(0xFF0D0D1A);
  static const Color backgroundAlt = Color(0xFF1A1A2E);

  // UI
  static const Color primary = Color(0xFF4ECDC4);
  static const Color secondary = Color(0xFFFFE66D);
  static const Color accent = Color(0xFFFF6B6B);
  static const Color white = Color(0xFFF7F7F7);
  static const Color grey = Color(0xFF888899);

  // Bricks – health levels
  static const Color brickHealth1 = Color(0xFFFF6B6B); // red  (1 hit)
  static const Color brickHealth2 = Color(0xFFFFAA33); // orange (2 hits)
  static const Color brickHealth3 = Color(0xFFFFE66D); // yellow (3 hits)
  static const Color brickIndestructible = Color(0xFF888899); // grey

  // Ball & paddle
  static const Color ball = Color(0xFFF7F7F7);
  static const Color paddle = Color(0xFF4ECDC4);

  // Power-ups
  static const Color powerUpMultiBall = Color(0xFF9B59B6);
  static const Color powerUpTripleBall = Color(0xFF2ECC71);
  static const Color powerUpSlowBall = Color(0xFF9B59B6);
  static const Color powerUpNarrowPaddle = Color(0xFFE74C3C);
  static const Color powerUpFastBall = Color(0xFFF39C12);
  static const Color powerUpGhostBall = Color(0xFF1ABC9C);

  // Particles
  static const Color particleA = Color(0xFFFF6B6B);
  static const Color particleB = Color(0xFFFFE66D);
  static const Color particleC = Color(0xFF4ECDC4);

  // Score / HUD
  static const Color hudText = Color(0xFFF7F7F7);
  static const Color hudIcon = Color(0xFF4ECDC4);
}
