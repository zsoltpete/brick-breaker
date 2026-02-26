import 'package:brick_breaker/domain/repositories/game_repository.dart';
import 'package:brick_breaker/domain/use_cases/reset_progress_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGameRepository extends Mock implements GameRepository {}

void main() {
  late MockGameRepository mockRepository;
  late ResetProgressUseCase useCase;

  setUp(() {
    mockRepository = MockGameRepository();
    useCase = ResetProgressUseCase(mockRepository);
  });

  group('ResetProgressUseCase', () {
    test(
      'given a repository, when call() is invoked, '
      'then clearCompletedLevels() is called exactly once',
      () async {
        when(() => mockRepository.clearCompletedLevels())
            .thenAnswer((_) async {});

        await useCase();

        verify(() => mockRepository.clearCompletedLevels()).called(1);
      },
    );

    test(
      'given repository throws, when call() is invoked, '
      'then exception propagates',
      () async {
        final exception = Exception('storage failure');
        when(() => mockRepository.clearCompletedLevels()).thenThrow(exception);

        expect(() => useCase(), throwsA(equals(exception)));
      },
    );
  });
}
