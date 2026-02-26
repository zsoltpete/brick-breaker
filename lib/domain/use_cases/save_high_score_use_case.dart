import '../repositories/game_repository.dart';

class SaveHighScoreUseCase {
  const SaveHighScoreUseCase(this._repository);

  final GameRepository _repository;

  Future<void> call(int score) async {
    final current = await _repository.loadHighScore();
    if (score > current) {
      await _repository.saveHighScore(score);
    }
  }
}
