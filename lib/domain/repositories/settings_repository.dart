abstract interface class SettingsRepository {
  Future<bool> isSoundEnabled();
  Future<void> setSoundEnabled(bool enabled);
  Future<bool> isVibrationEnabled();
  Future<void> setVibrationEnabled(bool enabled);
}
