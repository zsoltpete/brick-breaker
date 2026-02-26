import '../entities/level.dart';
import '../repositories/game_repository.dart';

class LoadLevelUseCase {
  const LoadLevelUseCase(this._repository);

  final GameRepository _repository;

  Future<Level> call(int levelId) => _repository.loadLevel(levelId);
}
