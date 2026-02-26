import '../repositories/game_repository.dart';

class ResetProgressUseCase {
  const ResetProgressUseCase(this._repository);

  final GameRepository _repository;

  Future<void> call() => _repository.clearCompletedLevels();
}
