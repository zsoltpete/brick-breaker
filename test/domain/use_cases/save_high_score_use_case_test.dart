import 'package:brick_breaker/domain/repositories/game_repository.dart';
import 'package:brick_breaker/domain/use_cases/save_high_score_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGameRepository extends Mock implements GameRepository {}

void main() {
  late MockGameRepository mockRepo;
  late SaveHighScoreUseCase useCase;

  setUp(() {
    mockRepo = MockGameRepository();
    useCase = SaveHighScoreUseCase(mockRepo);
  });

  group('SaveHighScoreUseCase', () {
    test('given new score higher than current, when called, then saves new score', () async {
      when(() => mockRepo.loadHighScore()).thenAnswer((_) async => 100);
      when(() => mockRepo.saveHighScore(any())).thenAnswer((_) async {});

      await useCase(200);

      verify(() => mockRepo.saveHighScore(200)).called(1);
    });

    test('given new score lower than current, when called, then does NOT save', () async {
      when(() => mockRepo.loadHighScore()).thenAnswer((_) async => 500);

      await useCase(200);

      verifyNever(() => mockRepo.saveHighScore(any()));
    });

    test('given new score equal to current, when called, then does NOT save', () async {
      when(() => mockRepo.loadHighScore()).thenAnswer((_) async => 300);

      await useCase(300);

      verifyNever(() => mockRepo.saveHighScore(any()));
    });
  });
}
