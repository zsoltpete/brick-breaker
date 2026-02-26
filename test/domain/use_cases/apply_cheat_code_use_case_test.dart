import 'package:brick_breaker/domain/repositories/game_repository.dart';
import 'package:brick_breaker/domain/use_cases/apply_cheat_code_use_case.dart';
import 'package:brick_breaker/domain/use_cases/save_completed_level_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGameRepository extends Mock implements GameRepository {}

void main() {
  late MockGameRepository mockRepo;
  late SaveCompletedLevelUseCase saveCompletedLevelUseCase;

  setUp(() {
    mockRepo = MockGameRepository();
    when(() => mockRepo.saveCompletedLevel(any())).thenAnswer((_) async {});
    saveCompletedLevelUseCase = SaveCompletedLevelUseCase(mockRepo);
  });

  ApplyCheatCodeUseCase buildUseCase({int availableLevels = 5}) =>
      ApplyCheatCodeUseCase(
        saveCompletedLevel: saveCompletedLevelUseCase,
        availableLevels: availableLevels,
      );

  group('ApplyCheatCodeUseCase', () {
    group('LEVELALL', () {
      test(
        'given LEVELALL, when called, '
        'then returns true and saves all level ids',
        () async {
          final ApplyCheatCodeUseCase useCase = buildUseCase(availableLevels: 3);

          final bool result = await useCase('LEVELALL');

          expect(result, isTrue);
          verify(() => mockRepo.saveCompletedLevel(1)).called(1);
          verify(() => mockRepo.saveCompletedLevel(2)).called(1);
          verify(() => mockRepo.saveCompletedLevel(3)).called(1);
          verifyNoMoreInteractions(mockRepo);
        },
      );

      test(
        'given levelall (lowercase), when called, '
        'then returns true (normalised to upper case)',
        () async {
          final ApplyCheatCodeUseCase useCase = buildUseCase(availableLevels: 2);

          final bool result = await useCase('levelall');

          expect(result, isTrue);
          verify(() => mockRepo.saveCompletedLevel(any())).called(2);
        },
      );
    });

    group('LEVEL<N>', () {
      test(
        'given LEVEL3 with 5 available levels, when called, '
        'then returns true and saves levels 1 to 3',
        () async {
          final ApplyCheatCodeUseCase useCase = buildUseCase(availableLevels: 5);

          final bool result = await useCase('LEVEL3');

          expect(result, isTrue);
          verify(() => mockRepo.saveCompletedLevel(1)).called(1);
          verify(() => mockRepo.saveCompletedLevel(2)).called(1);
          verify(() => mockRepo.saveCompletedLevel(3)).called(1);
          verifyNoMoreInteractions(mockRepo);
        },
      );

      test(
        'given LEVEL8 with only 5 available levels, when called, '
        'then returns false and never calls saveCompletedLevel',
        () async {
          final ApplyCheatCodeUseCase useCase = buildUseCase(availableLevels: 5);

          final bool result = await useCase('LEVEL8');

          expect(result, isFalse);
          verifyNever(() => mockRepo.saveCompletedLevel(any()));
        },
      );

      test(
        'given LEVEL5 (exactly availableLevels), when called, '
        'then returns true and saves levels 1 to 5',
        () async {
          final ApplyCheatCodeUseCase useCase = buildUseCase(availableLevels: 5);

          final bool result = await useCase('LEVEL5');

          expect(result, isTrue);
          verify(() => mockRepo.saveCompletedLevel(any())).called(5);
        },
      );

      test(
        'given LEVEL0, when called, '
        'then returns false (0 is not a valid level)',
        () async {
          final ApplyCheatCodeUseCase useCase = buildUseCase(availableLevels: 5);

          final bool result = await useCase('LEVEL0');

          expect(result, isFalse);
          verifyNever(() => mockRepo.saveCompletedLevel(any()));
        },
      );
    });

    group('invalid codes', () {
      test(
        'given a completely unrecognised code, when called, '
        'then returns false and never calls saveCompletedLevel',
        () async {
          final ApplyCheatCodeUseCase useCase = buildUseCase();

          final bool result = await useCase('WRONGCODE');

          expect(result, isFalse);
          verifyNever(() => mockRepo.saveCompletedLevel(any()));
        },
      );

      test(
        'given LEVELX (non-numeric suffix), when called, '
        'then returns false',
        () async {
          final ApplyCheatCodeUseCase useCase = buildUseCase();

          final bool result = await useCase('LEVELX');

          expect(result, isFalse);
          verifyNever(() => mockRepo.saveCompletedLevel(any()));
        },
      );
    });
  });
}
