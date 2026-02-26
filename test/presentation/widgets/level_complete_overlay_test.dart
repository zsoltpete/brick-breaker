import 'package:bloc_test/bloc_test.dart';
import 'package:brick_breaker/core/constants/game_constants.dart';
import 'package:brick_breaker/domain/entities/brick.dart';
import 'package:brick_breaker/domain/entities/level.dart';
import 'package:brick_breaker/presentation/bloc/game/game_bloc.dart';
import 'package:brick_breaker/presentation/bloc/game/game_event.dart';
import 'package:brick_breaker/presentation/bloc/game/game_state.dart';
import 'package:brick_breaker/presentation/widgets/level_complete_overlay.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGameBloc extends MockBloc<GameEvent, GameState> implements GameBloc {}

// A minimal Level factory for tests.
Level _makeLevel(int id) => Level(
      id: id,
      bricks: const [
        Brick(id: 0, row: 0, col: 0, health: 1, type: BrickType.normal),
      ],
    );

Widget _buildSubject(GameBloc bloc) {
  return MaterialApp(
    home: Scaffold(
      body: BlocProvider<GameBloc>.value(
        value: bloc,
        child: const LevelCompleteOverlay(),
      ),
    ),
  );
}

void main() {
  late MockGameBloc mockBloc;

  setUp(() {
    mockBloc = MockGameBloc();
  });

  tearDown(() {
    mockBloc.close();
  });

  group('LevelCompleteOverlay – CONTINUE button visibility', () {
    testWidgets(
      'given level 2 of ${GameConstants.availableLevels}, '
      'when overlay is built, then CONTINUE button is visible',
      (WidgetTester tester) async {
        // Level 2 is not the last level (availableLevels == 4).
        final GameState state = GameState.initial().copyWith(
          status: GameStatus.levelComplete,
          level: _makeLevel(2),
          score: 100,
        );
        when(() => mockBloc.state).thenReturn(state);

        await tester.pumpWidget(_buildSubject(mockBloc));

        expect(find.text('CONTINUE'), findsOneWidget);
      },
    );

    testWidgets(
      'given level ${GameConstants.availableLevels} of '
      '${GameConstants.availableLevels} (last level), '
      'when overlay is built, then CONTINUE button is NOT visible',
      (WidgetTester tester) async {
        final GameState state = GameState.initial().copyWith(
          status: GameStatus.levelComplete,
          level: _makeLevel(GameConstants.availableLevels),
          score: 200,
        );
        when(() => mockBloc.state).thenReturn(state);

        await tester.pumpWidget(_buildSubject(mockBloc));

        expect(find.text('CONTINUE'), findsNothing);
      },
    );

    testWidgets(
      'given level ${GameConstants.availableLevels} of '
      '${GameConstants.availableLevels} (last level), '
      'when overlay is built, then RESTART and MENU buttons are still visible',
      (WidgetTester tester) async {
        final GameState state = GameState.initial().copyWith(
          status: GameStatus.levelComplete,
          level: _makeLevel(GameConstants.availableLevels),
          score: 300,
        );
        when(() => mockBloc.state).thenReturn(state);

        await tester.pumpWidget(_buildSubject(mockBloc));

        expect(find.text('RESTART'), findsOneWidget);
        expect(find.text('MENU'), findsOneWidget);
      },
    );

    testWidgets(
      'given null level in state, '
      'when overlay is built, then CONTINUE button is NOT visible',
      (WidgetTester tester) async {
        // state.level is null – matches GameState.initial()
        final GameState state = GameState.initial();
        when(() => mockBloc.state).thenReturn(state);

        await tester.pumpWidget(_buildSubject(mockBloc));

        expect(find.text('CONTINUE'), findsNothing);
      },
    );
  });
}
