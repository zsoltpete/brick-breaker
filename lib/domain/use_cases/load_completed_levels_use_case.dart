import '../repositories/game_repository.dart';

class LoadCompletedLevelsUseCase {
  const LoadCompletedLevelsUseCase(this._repository);

  final GameRepository _repository;

  Future<Set<int>> call() => _repository.loadCompletedLevels();
}
