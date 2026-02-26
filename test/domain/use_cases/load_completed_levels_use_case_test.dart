import 'package:brick_breaker/domain/repositories/game_repository.dart';
import 'package:brick_breaker/domain/use_cases/load_completed_levels_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGameRepository extends Mock implements GameRepository {}

void main() {
  late MockGameRepository mockRepo;
  late LoadCompletedLevelsUseCase useCase;

  setUp(() {
    mockRepo = MockGameRepository();
    useCase = LoadCompletedLevelsUseCase(mockRepo);
  });

  group('LoadCompletedLevelsUseCase', () {
    test(
      'given no completed levels, when called, then returns empty set',
      () async {
        when(() => mockRepo.loadCompletedLevels())
            .thenAnswer((_) async => {});

        final result = await useCase();

        expect(result, isEmpty);
      },
    );

    test(
      'given levels 1 and 2 completed, when called, then returns set with 1 and 2',
      () async {
        when(() => mockRepo.loadCompletedLevels())
            .thenAnswer((_) async => {1, 2});

        final result = await useCase();

        expect(result, containsAll([1, 2]));
      },
    );
  });
}
