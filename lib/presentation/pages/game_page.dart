import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../audio/music_engine.dart';
import '../../audio/sfx_engine.dart';
import '../../audio/tracks/level_tracks.dart';
import '../../core/theme/app_colors.dart';
import '../../game/brick_breaker_game.dart';
import '../bloc/game/game_bloc.dart';
import '../bloc/game/game_event.dart';
import '../bloc/game/game_state.dart';
import '../widgets/game_over_overlay.dart';
import '../widgets/hud_overlay.dart';
import '../widgets/level_complete_overlay.dart';
import '../widgets/pause_menu.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key, required this.levelId});

  final int levelId;

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  BrickBreakerGame? _game;
  late GameBloc _gameBloc;
  bool _gameStarted = false;

  @override
  void initState() {
    super.initState();
    _gameBloc = context.read<GameBloc>();
    MusicEngine.instance.playTrack(trackForLevel(widget.levelId));
    // Defer game construction to a post-frame callback so that any previous
    // BrickBreakerGame's Flame teardown (component removal, stream
    // unsubscription) completes before a new instance attaches to the shared
    // GameBloc.  Creating the game synchronously in initState would let stale
    // FlameBlocListenable/FlameBlocReader components (isMounted == false) still
    // receive bloc-stream events from the new game's state, triggering the
    // "Cannot access the bloc instance before it has been mounted" assertion.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        _game = BrickBreakerGame(gameBloc: _gameBloc);
      });
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_gameStarted) {
      _gameStarted = true;
      final double screenWidth = MediaQuery.of(context).size.width;
      context.read<GameBloc>().add(
            GameStarted(levelId: widget.levelId, screenWidth: screenWidth),
          );
    }
  }

  @override
  void dispose() {
    // Pause the Flame game immediately so its update loop stops firing and no
    // further bloc events are dispatched by stale components while Flutter's
    // widget/element tree is still being torn down.
    _game?.pauseEngine();
    // Do NOT add GameReset here.
    // menu_page.dart and levels_page.dart queue GameReset before pushing this
    // route, which guarantees the reset arrives before GameStarted.  A second
    // GameReset from dispose() would be enqueued AFTER GameStarted has already
    // been processed, resetting state while the new session's components are
    // already mounted and causing a crash.
    //
    // Do NOT call MusicEngine.instance.playTrack(menuTrack) here either.
    // dispose() is async-unsafe: the engine teardown races the waveform switch
    // and leaves _handle null, silencing the sequencer timer.
    // MenuPage.didChangeDependencies() is responsible for restarting the track
    // when the user returns to the menu.
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocConsumer<GameBloc, GameState>(
        listenWhen: (prev, curr) => prev.status != curr.status,
        buildWhen: (prev, curr) => prev.status != curr.status,
        listener: (context, state) {
          if (state.status == GameStatus.levelComplete) {
            SfxEngine.instance.playLevelClear();
          } else if (state.status == GameStatus.gameOver) {
            SfxEngine.instance.playGameOver();
          }
        },
        builder: (context, state) {
          final BrickBreakerGame? currentGame = _game;
          if (currentGame == null) {
            return const SizedBox.shrink();
          }
          return Stack(
            children: [
              GameWidget(game: currentGame),
              const HudOverlay(),
              if (state.status == GameStatus.paused) const PauseMenu(),
              if (state.status == GameStatus.gameOver) const GameOverOverlay(),
              if (state.status == GameStatus.levelComplete)
                const LevelCompleteOverlay(),
            ],
          );
        },
      ),
    );
  }
}
