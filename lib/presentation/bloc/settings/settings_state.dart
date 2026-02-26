import 'package:equatable/equatable.dart';

enum CheatResult { success, invalid }

class SettingsState extends Equatable {
  const SettingsState({
    required this.isSoundEnabled,
    required this.isVibrationEnabled,
    this.progressResetSuccess,
    this.cheatResult,
  });

  factory SettingsState.initial() {
    return const SettingsState(
      isSoundEnabled: true,
      isVibrationEnabled: true,
      progressResetSuccess: null,
      cheatResult: null,
    );
  }

  final bool isSoundEnabled;
  final bool isVibrationEnabled;
  final bool? progressResetSuccess;
  final CheatResult? cheatResult;

  SettingsState copyWith({
    bool? isSoundEnabled,
    bool? isVibrationEnabled,
    // Use sentinels so callers can explicitly set nullable fields to null.
    Object? progressResetSuccess = _undefined,
    Object? cheatResult = _undefined,
  }) {
    return SettingsState(
      isSoundEnabled: isSoundEnabled ?? this.isSoundEnabled,
      isVibrationEnabled: isVibrationEnabled ?? this.isVibrationEnabled,
      progressResetSuccess: progressResetSuccess == _undefined
          ? this.progressResetSuccess
          : progressResetSuccess as bool?,
      cheatResult: cheatResult == _undefined
          ? this.cheatResult
          : cheatResult as CheatResult?,
    );
  }

  @override
  List<Object?> get props => [
        isSoundEnabled,
        isVibrationEnabled,
        progressResetSuccess,
        cheatResult,
      ];
}

// Private sentinel used by copyWith to distinguish "not provided" from null.
const Object _undefined = Object();
