import 'package:bloc_test/bloc_test.dart';
import 'package:brick_breaker/domain/repositories/game_repository.dart';
import 'package:brick_breaker/domain/use_cases/load_completed_levels_use_case.dart';
import 'package:brick_breaker/presentation/bloc/level_selection/level_selection_bloc.dart';
import 'package:brick_breaker/presentation/bloc/level_selection/level_selection_event.dart';
import 'package:brick_breaker/presentation/bloc/level_selection/level_selection_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGameRepository extends Mock implements GameRepository {}

void main() {
  late MockGameRepository mockRepo;
  late LevelSelectionBloc bloc;

  setUp(() {
    mockRepo = MockGameRepository();
    bloc = LevelSelectionBloc(
      loadCompletedLevelsUseCase: LoadCompletedLevelsUseCase(mockRepo),
      totalLevels: 2,
    );
  });

  tearDown(() => bloc.close());

  group('LevelSelectionBloc', () {
    test('initial state has status initial and no completed levels', () {
      expect(bloc.state.status, LevelSelectionStatus.initial);
      expect(bloc.state.completedLevels, isEmpty);
    });

    blocTest<LevelSelectionBloc, LevelSelectionState>(
      'given no completed levels, when LevelSelectionLoaded, then only level 1 is unlocked',
      setUp: () {
        when(() => mockRepo.loadCompletedLevels())
            .thenAnswer((_) async => {});
      },
      build: () => bloc,
      act: (b) => b.add(const LevelSelectionLoaded()),
      expect: () => [
        isA<LevelSelectionState>()
            .having((s) => s.status, 'status', LevelSelectionStatus.loading),
        isA<LevelSelectionState>()
            .having((s) => s.status, 'status', LevelSelectionStatus.loaded)
            .having((s) => s.isUnlocked(1), 'level 1 unlocked', true)
            .having((s) => s.isUnlocked(2), 'level 2 unlocked', false),
      ],
    );

    blocTest<LevelSelectionBloc, LevelSelectionState>(
      'given level 1 completed, when LevelSelectionLoaded, then level 2 is unlocked',
      setUp: () {
        when(() => mockRepo.loadCompletedLevels())
            .thenAnswer((_) async => {1});
      },
      build: () => bloc,
      act: (b) => b.add(const LevelSelectionLoaded()),
      expect: () => [
        isA<LevelSelectionState>()
            .having((s) => s.status, 'status', LevelSelectionStatus.loading),
        isA<LevelSelectionState>()
            .having((s) => s.status, 'status', LevelSelectionStatus.loaded)
            .having((s) => s.isUnlocked(1), 'level 1 unlocked', true)
            .having((s) => s.isUnlocked(2), 'level 2 unlocked', true)
            .having((s) => s.isCompleted(1), 'level 1 completed', true),
      ],
    );

    blocTest<LevelSelectionBloc, LevelSelectionState>(
      'given level 1 completed, when LevelSelectionLoaded, then level 2 is not yet completed',
      setUp: () {
        when(() => mockRepo.loadCompletedLevels())
            .thenAnswer((_) async => {1});
      },
      build: () => bloc,
      act: (b) => b.add(const LevelSelectionLoaded()),
      expect: () => [
        isA<LevelSelectionState>(),
        isA<LevelSelectionState>()
            .having((s) => s.isCompleted(2), 'level 2 completed', false),
      ],
    );
  });
}
