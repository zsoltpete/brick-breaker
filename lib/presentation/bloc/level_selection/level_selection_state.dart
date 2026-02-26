import 'package:equatable/equatable.dart';

enum LevelSelectionStatus { initial, loading, loaded }

class LevelSelectionState extends Equatable {
  const LevelSelectionState({
    required this.status,
    required this.completedLevels,
    required this.totalLevels,
  });

  factory LevelSelectionState.initial(int totalLevels) {
    return LevelSelectionState(
      status: LevelSelectionStatus.initial,
      completedLevels: const {},
      totalLevels: totalLevels,
    );
  }

  final LevelSelectionStatus status;
  final Set<int> completedLevels;
  final int totalLevels;

  bool isUnlocked(int levelId) =>
      levelId == 1 || completedLevels.contains(levelId - 1);

  bool isCompleted(int levelId) => completedLevels.contains(levelId);

  LevelSelectionState copyWith({
    LevelSelectionStatus? status,
    Set<int>? completedLevels,
  }) {
    return LevelSelectionState(
      status: status ?? this.status,
      completedLevels: completedLevels ?? this.completedLevels,
      totalLevels: totalLevels,
    );
  }

  @override
  List<Object?> get props => [status, completedLevels, totalLevels];
}
