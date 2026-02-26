import 'package:equatable/equatable.dart';

sealed class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object?> get props => [];
}

final class SettingsLoaded extends SettingsEvent {
  const SettingsLoaded();
}

final class SoundToggled extends SettingsEvent {
  const SoundToggled();
}

final class VibrationToggled extends SettingsEvent {
  const VibrationToggled();
}

final class ProgressResetRequested extends SettingsEvent {
  const ProgressResetRequested();
}

final class CheatCodeEntered extends SettingsEvent {
  const CheatCodeEntered({required this.code});

  final String code;

  @override
  List<Object?> get props => [code];
}
