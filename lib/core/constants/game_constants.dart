/// All game-wide numeric and string constants.
/// No magic numbers anywhere else in the codebase.
abstract final class GameConstants {
  // Tile / grid
  static const double tileSize = 16.0;
  static const int brickColumns = 10;
  static const int brickRows = 8;
  static const double brickWidth = 40.0;
  static const double brickHeight = 20.0;
  static const double brickPadding = 2.0;
  static const double brickTopOffset = 120.0;

  // Ball
  static const double ballRadius = 8.0;
  static const double initialBallSpeed = 320.0;
  static const double maxBallSpeed = 600.0;
  static const double ballSpawnOffsetAbovePaddle = 20.0;

  // Multi-ball velocity ratios (relative to initialBallSpeed)
  static const double multiBallVelocityXRatio = 0.6;
  static const double multiBallVelocityYRatio = 0.8;

  // Paddle
  static const double paddleWidth = 80.0;
  static const double paddleHeight = 14.0;
  static const double paddleBottomOffset = 100.0;
  static const double narrowPaddleWidth = 40.0;

  // Game rules
  static const int initialLives = 3;
  static const int maxLevels = 10;
  static const int availableLevels = 10;

  // Brick power-up chip (mini icon drawn on the brick face)
  static const double brickPowerUpChipSize = 14.0;

  // Power-up – size uses tileSize (16 × 16)
  static const double powerUpFallSpeed = 120.0;
  static const double powerUpSpawnChance = 0.25;
  static const double slowBallSpeedMultiplier = 0.5;
  static const double fastBallSpeedMultiplier = 1.5;
  static const double powerUpBobAmplitude = 2.0;
  static const double powerUpBobPeriod = 1.5;
  static const double powerUpFlashDuration = 0.1;

  // Scoring
  static const int scorePerBrick = 10;
  static const int scorePerPowerUp = 50;
  static const int bonusPerLevel = 500;

  // UI – PixelButton
  static const double pixelButtonDefaultWidth = 200.0;
  static const double pixelButtonHeight = 48.0;

  // Assets
  static const String audioDir = 'assets/audio/';
  static const String imagesDir = 'assets/images/';
  static const String levelsDir = 'assets/levels/';
}
