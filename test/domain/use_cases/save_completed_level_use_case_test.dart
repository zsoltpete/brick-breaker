import 'package:brick_breaker/domain/repositories/game_repository.dart';
import 'package:brick_breaker/domain/use_cases/save_completed_level_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGameRepository extends Mock implements GameRepository {}

void main() {
  late MockGameRepository mockRepo;
  late SaveCompletedLevelUseCase useCase;

  setUp(() {
    mockRepo = MockGameRepository();
    when(() => mockRepo.saveCompletedLevel(any())).thenAnswer((_) async {});
    useCase = SaveCompletedLevelUseCase(mockRepo);
  });

  group('SaveCompletedLevelUseCase', () {
    test(
      'given level id, when called, then delegates to repository',
      () async {
        await useCase(1);

        verify(() => mockRepo.saveCompletedLevel(1)).called(1);
      },
    );

    test(
      'given different level id, when called, then passes correct id to repository',
      () async {
        await useCase(3);

        verify(() => mockRepo.saveCompletedLevel(3)).called(1);
      },
    );
  });
}
