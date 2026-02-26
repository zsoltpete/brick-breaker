import 'package:bloc_test/bloc_test.dart';
import 'package:brick_breaker/domain/repositories/game_repository.dart';
import 'package:brick_breaker/domain/repositories/settings_repository.dart';
import 'package:brick_breaker/domain/use_cases/apply_cheat_code_use_case.dart';
import 'package:brick_breaker/domain/use_cases/reset_progress_use_case.dart';
import 'package:brick_breaker/domain/use_cases/save_completed_level_use_case.dart';
import 'package:brick_breaker/presentation/bloc/settings/settings_bloc.dart';
import 'package:brick_breaker/presentation/bloc/settings/settings_event.dart';
import 'package:brick_breaker/presentation/bloc/settings/settings_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

class MockGameRepository extends Mock implements GameRepository {}

void main() {
  late MockSettingsRepository mockSettingsRepo;
  late MockGameRepository mockGameRepo;
  late ResetProgressUseCase resetProgressUseCase;
  late ApplyCheatCodeUseCase applyCheatCodeUseCase;

  setUp(() {
    mockSettingsRepo = MockSettingsRepository();
    mockGameRepo = MockGameRepository();
    resetProgressUseCase = ResetProgressUseCase(mockGameRepo);
    applyCheatCodeUseCase = ApplyCheatCodeUseCase(
      saveCompletedLevel: SaveCompletedLevelUseCase(mockGameRepo),
      availableLevels: 0,
    );

    when(() => mockSettingsRepo.isSoundEnabled()).thenAnswer((_) async => true);
    when(() => mockSettingsRepo.isVibrationEnabled())
        .thenAnswer((_) async => true);
    when(() => mockSettingsRepo.setSoundEnabled(any()))
        .thenAnswer((_) async {});
    when(() => mockSettingsRepo.setVibrationEnabled(any()))
        .thenAnswer((_) async {});
    when(() => mockGameRepo.clearCompletedLevels()).thenAnswer((_) async {});
  });

  SettingsBloc buildBloc() => SettingsBloc(
        settingsRepository: mockSettingsRepo,
        resetProgressUseCase: resetProgressUseCase,
        applyCheatCodeUseCase: applyCheatCodeUseCase,
      );

  group('SettingsBloc', () {
    test('initial state has sound and vibration enabled and no reset signal',
        () {
      final bloc = buildBloc();
      expect(bloc.state.isSoundEnabled, isTrue);
      expect(bloc.state.isVibrationEnabled, isTrue);
      expect(bloc.state.progressResetSuccess, isNull);
      bloc.close();
    });

    blocTest<SettingsBloc, SettingsState>(
      'given SettingsLoaded, when repository returns values, '
      'then state reflects them',
      build: () {
        when(() => mockSettingsRepo.isSoundEnabled())
            .thenAnswer((_) async => false);
        when(() => mockSettingsRepo.isVibrationEnabled())
            .thenAnswer((_) async => false);
        return buildBloc();
      },
      act: (b) => b.add(const SettingsLoaded()),
      expect: () => [
        const SettingsState(
          isSoundEnabled: false,
          isVibrationEnabled: false,
          progressResetSuccess: null,
        ),
      ],
    );

    blocTest<SettingsBloc, SettingsState>(
      'given sound is enabled, when SoundToggled, then sound becomes disabled',
      build: buildBloc,
      seed: () => const SettingsState(
        isSoundEnabled: true,
        isVibrationEnabled: true,
        progressResetSuccess: null,
      ),
      act: (b) => b.add(const SoundToggled()),
      expect: () => [
        const SettingsState(
          isSoundEnabled: false,
          isVibrationEnabled: true,
          progressResetSuccess: null,
        ),
      ],
    );

    blocTest<SettingsBloc, SettingsState>(
      'given sound is disabled, when SoundToggled, then sound becomes enabled',
      build: buildBloc,
      seed: () => const SettingsState(
        isSoundEnabled: false,
        isVibrationEnabled: true,
        progressResetSuccess: null,
      ),
      act: (b) => b.add(const SoundToggled()),
      expect: () => [
        const SettingsState(
          isSoundEnabled: true,
          isVibrationEnabled: true,
          progressResetSuccess: null,
        ),
      ],
    );

    blocTest<SettingsBloc, SettingsState>(
      'given vibration is enabled, when VibrationToggled, '
      'then vibration becomes disabled',
      build: buildBloc,
      seed: () => const SettingsState(
        isSoundEnabled: true,
        isVibrationEnabled: true,
        progressResetSuccess: null,
      ),
      act: (b) => b.add(const VibrationToggled()),
      expect: () => [
        const SettingsState(
          isSoundEnabled: true,
          isVibrationEnabled: false,
          progressResetSuccess: null,
        ),
      ],
    );

    blocTest<SettingsBloc, SettingsState>(
      'given reset use case succeeds, when ProgressResetRequested is added, '
      'then state emits progressResetSuccess: true then null',
      build: () {
        when(() => mockGameRepo.clearCompletedLevels())
            .thenAnswer((_) async {});
        return buildBloc();
      },
      act: (b) => b.add(const ProgressResetRequested()),
      expect: () => [
        const SettingsState(
          isSoundEnabled: true,
          isVibrationEnabled: true,
          progressResetSuccess: true,
        ),
        const SettingsState(
          isSoundEnabled: true,
          isVibrationEnabled: true,
          progressResetSuccess: null,
        ),
      ],
    );

    blocTest<SettingsBloc, SettingsState>(
      'given reset use case throws, when ProgressResetRequested is added, '
      'then state emits progressResetSuccess: false then null',
      build: () {
        when(() => mockGameRepo.clearCompletedLevels())
            .thenThrow(Exception('storage error'));
        return buildBloc();
      },
      act: (b) => b.add(const ProgressResetRequested()),
      expect: () => [
        const SettingsState(
          isSoundEnabled: true,
          isVibrationEnabled: true,
          progressResetSuccess: false,
        ),
        const SettingsState(
          isSoundEnabled: true,
          isVibrationEnabled: true,
          progressResetSuccess: null,
        ),
      ],
    );

    blocTest<SettingsBloc, SettingsState>(
      'given a valid cheat code, when CheatCodeEntered is added, '
      'then state emits cheatResult: success then null',
      build: () {
        when(() => mockGameRepo.saveCompletedLevel(any()))
            .thenAnswer((_) async {});
        return SettingsBloc(
          settingsRepository: mockSettingsRepo,
          resetProgressUseCase: resetProgressUseCase,
          applyCheatCodeUseCase: ApplyCheatCodeUseCase(
            saveCompletedLevel: SaveCompletedLevelUseCase(mockGameRepo),
            availableLevels: 3,
          ),
        );
      },
      act: (b) => b.add(const CheatCodeEntered(code: 'LEVELALL')),
      expect: () => [
        const SettingsState(
          isSoundEnabled: true,
          isVibrationEnabled: true,
          progressResetSuccess: null,
          cheatResult: CheatResult.success,
        ),
        const SettingsState(
          isSoundEnabled: true,
          isVibrationEnabled: true,
          progressResetSuccess: null,
          cheatResult: null,
        ),
      ],
      verify: (_) {
        verify(() => mockGameRepo.saveCompletedLevel(any())).called(3);
      },
    );

    blocTest<SettingsBloc, SettingsState>(
      'given an invalid cheat code, when CheatCodeEntered is added, '
      'then state emits cheatResult: invalid then null',
      build: buildBloc,
      act: (b) => b.add(const CheatCodeEntered(code: 'WRONGCODE')),
      expect: () => [
        const SettingsState(
          isSoundEnabled: true,
          isVibrationEnabled: true,
          progressResetSuccess: null,
          cheatResult: CheatResult.invalid,
        ),
        const SettingsState(
          isSoundEnabled: true,
          isVibrationEnabled: true,
          progressResetSuccess: null,
          cheatResult: null,
        ),
      ],
    );
  });
}
