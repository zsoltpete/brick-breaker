import 'package:bloc/bloc.dart';
import '../../../domain/repositories/settings_repository.dart';
import '../../../domain/use_cases/apply_cheat_code_use_case.dart';
import '../../../domain/use_cases/reset_progress_use_case.dart';
import 'settings_event.dart';
import 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc({
    required SettingsRepository settingsRepository,
    required ResetProgressUseCase resetProgressUseCase,
    required ApplyCheatCodeUseCase applyCheatCodeUseCase,
  })  : _repository = settingsRepository,
        _resetProgressUseCase = resetProgressUseCase,
        _applyCheatCodeUseCase = applyCheatCodeUseCase,
        super(SettingsState.initial()) {
    on<SettingsLoaded>(_onSettingsLoaded);
    on<SoundToggled>(_onSoundToggled);
    on<VibrationToggled>(_onVibrationToggled);
    on<ProgressResetRequested>(_onProgressResetRequested);
    on<CheatCodeEntered>(_onCheatCodeEntered);
  }

  final SettingsRepository _repository;
  final ResetProgressUseCase _resetProgressUseCase;
  final ApplyCheatCodeUseCase _applyCheatCodeUseCase;

  Future<void> _onSettingsLoaded(
    SettingsLoaded event,
    Emitter<SettingsState> emit,
  ) async {
    final bool sound = await _repository.isSoundEnabled();
    final bool vibration = await _repository.isVibrationEnabled();
    emit(state.copyWith(isSoundEnabled: sound, isVibrationEnabled: vibration));
  }

  Future<void> _onSoundToggled(
    SoundToggled event,
    Emitter<SettingsState> emit,
  ) async {
    final bool newValue = !state.isSoundEnabled;
    await _repository.setSoundEnabled(newValue);
    emit(state.copyWith(isSoundEnabled: newValue));
  }

  Future<void> _onVibrationToggled(
    VibrationToggled event,
    Emitter<SettingsState> emit,
  ) async {
    final bool newValue = !state.isVibrationEnabled;
    await _repository.setVibrationEnabled(newValue);
    emit(state.copyWith(isVibrationEnabled: newValue));
  }

  Future<void> _onProgressResetRequested(
    ProgressResetRequested event,
    Emitter<SettingsState> emit,
  ) async {
    try {
      await _resetProgressUseCase();
      emit(state.copyWith(progressResetSuccess: true));
    } catch (_) {
      emit(state.copyWith(progressResetSuccess: false));
    }
    // Reset the flag (one-shot signal).
    emit(state.copyWith(progressResetSuccess: null));
  }

  Future<void> _onCheatCodeEntered(
    CheatCodeEntered event,
    Emitter<SettingsState> emit,
  ) async {
    final bool ok = await _applyCheatCodeUseCase(event.code);
    emit(state.copyWith(
      cheatResult: ok ? CheatResult.success : CheatResult.invalid,
    ));
    // Reset the flag (one-shot signal).
    emit(state.copyWith(cheatResult: null));
  }
}
