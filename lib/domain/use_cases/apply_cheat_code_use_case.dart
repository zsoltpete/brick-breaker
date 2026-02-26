import 'save_completed_level_use_case.dart';

/// Validates a cheat code string and, if valid, persists the corresponding
/// level IDs as completed.
///
/// Supported codes (case-insensitive):
/// - `LEVELALL`  – marks all levels 1..[availableLevels] as completed.
/// - `LEVEL<N>`  – marks levels 1..N as completed, only if N ≤ [availableLevels].
///
/// Returns [true] when the code is recognised and applied, [false] otherwise.
class ApplyCheatCodeUseCase {
  const ApplyCheatCodeUseCase({
    required SaveCompletedLevelUseCase saveCompletedLevel,
    required int availableLevels,
  })  : _saveCompletedLevel = saveCompletedLevel,
        _availableLevels = availableLevels;

  final SaveCompletedLevelUseCase _saveCompletedLevel;
  final int _availableLevels;

  Future<bool> call(String code) async {
    final String normalised = code.trim().toUpperCase();

    int? upTo;
    if (normalised == 'LEVELALL') {
      upTo = _availableLevels;
    } else if (normalised.startsWith('LEVEL')) {
      final int? n = int.tryParse(normalised.substring(5));
      if (n != null && n >= 1 && n <= _availableLevels) {
        upTo = n;
      }
    }

    if (upTo == null) {
      return false;
    }
    for (int id = 1; id <= upTo; id++) {
      await _saveCompletedLevel(id);
    }
    return true;
  }
}
