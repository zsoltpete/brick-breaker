import '../../domain/repositories/settings_repository.dart';
import '../data_sources/local/settings_data_source.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._dataSource);

  final SettingsDataSource _dataSource;

  @override
  Future<bool> isSoundEnabled() => _dataSource.isSoundEnabled();

  @override
  Future<void> setSoundEnabled(bool enabled) =>
      _dataSource.setSoundEnabled(enabled);

  @override
  Future<bool> isVibrationEnabled() => _dataSource.isVibrationEnabled();

  @override
  Future<void> setVibrationEnabled(bool enabled) =>
      _dataSource.setVibrationEnabled(enabled);
}
