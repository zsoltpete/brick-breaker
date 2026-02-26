import '../repositories/game_repository.dart';

class SaveCompletedLevelUseCase {
  const SaveCompletedLevelUseCase(this._repository);

  final GameRepository _repository;

  Future<void> call(int levelId) => _repository.saveCompletedLevel(levelId);
}
