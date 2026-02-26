import 'package:equatable/equatable.dart';

sealed class LevelSelectionEvent extends Equatable {
  const LevelSelectionEvent();

  @override
  List<Object?> get props => [];
}

final class LevelSelectionLoaded extends LevelSelectionEvent {
  const LevelSelectionLoaded();
}
