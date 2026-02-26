import 'package:bloc/bloc.dart';
import '../../../domain/use_cases/load_completed_levels_use_case.dart';
import 'level_selection_event.dart';
import 'level_selection_state.dart';

class LevelSelectionBloc
    extends Bloc<LevelSelectionEvent, LevelSelectionState> {
  LevelSelectionBloc({
    required LoadCompletedLevelsUseCase loadCompletedLevelsUseCase,
    required int totalLevels,
  })  : _loadCompletedLevelsUseCase = loadCompletedLevelsUseCase,
        super(LevelSelectionState.initial(totalLevels)) {
    on<LevelSelectionLoaded>(_onLoaded);
  }

  final LoadCompletedLevelsUseCase _loadCompletedLevelsUseCase;

  Future<void> _onLoaded(
    LevelSelectionLoaded event,
    Emitter<LevelSelectionState> emit,
  ) async {
    emit(state.copyWith(status: LevelSelectionStatus.loading));
    final completed = await _loadCompletedLevelsUseCase();
    emit(state.copyWith(
      status: LevelSelectionStatus.loaded,
      completedLevels: completed,
    ));
  }
}
