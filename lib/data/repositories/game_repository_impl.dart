import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/level.dart';
import '../../domain/repositories/game_repository.dart';
import '../data_sources/local/level_data_source.dart';

class GameRepositoryImpl implements GameRepository {
  GameRepositoryImpl(this._levelDataSource);

  final LevelDataSource _levelDataSource;

  static const _keyHighScore = 'high_score';
  static const _keyCompletedLevels = 'completed_levels';

  @override
  Future<Level> loadLevel(int levelId) async {
    final model = await _levelDataSource.loadLevel(levelId);
    return model.toEntity();
  }

  @override
  Future<int> loadHighScore() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_keyHighScore) ?? 0;
  }

  @override
  Future<void> saveHighScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyHighScore, score);
  }

  @override
  Future<Set<int>> loadCompletedLevels() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_keyCompletedLevels) ?? '';
    if (raw.isEmpty) return {};
    return raw.split(',').map(int.parse).toSet();
  }

  @override
  Future<void> saveCompletedLevel(int levelId) async {
    final completed = await loadCompletedLevels();
    completed.add(levelId);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyCompletedLevels, completed.join(','));
  }

  @override
  Future<void> clearCompletedLevels() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyCompletedLevels);
  }
}
