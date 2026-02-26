import '../entities/level.dart';

abstract interface class GameRepository {
  Future<Level> loadLevel(int levelId);
  Future<int> loadHighScore();
  Future<void> saveHighScore(int score);
  Future<Set<int>> loadCompletedLevels();
  Future<void> saveCompletedLevel(int levelId);
  Future<void> clearCompletedLevels();
}
