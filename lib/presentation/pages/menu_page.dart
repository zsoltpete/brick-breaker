import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../audio/music_engine.dart';
import '../../audio/sfx_engine.dart';
import '../../audio/tracks/menu_track.dart';
import '../../core/theme/app_colors.dart';
import '../bloc/game/game_bloc.dart';
import '../bloc/game/game_event.dart';
import '../bloc/level_selection/level_selection_bloc.dart';
import '../bloc/level_selection/level_selection_state.dart';
import '../bloc/settings/settings_bloc.dart';
import '../bloc/settings/settings_state.dart';
import '../widgets/pixel_button.dart';
import 'game_page.dart';
import 'levels_page.dart';
import 'settings_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Sync the mute state immediately so any already-playing audio respects
    // the persisted setting.
    final bool isSoundEnabled =
        context.read<SettingsBloc>().state.isSoundEnabled;
    MusicEngine.instance.setEnabled(isSoundEnabled);
    SfxEngine.instance.setEnabled(isSoundEnabled);

    // Start (or restart) the menu track here rather than relying on
    // BlocListener alone. didChangeDependencies fires both on first entry AND
    // when the user pops back from GamePage, whereas BlocListener only fires
    // when SettingsBloc emits a new state — which it does NOT do on back
    // navigation if sound was already on.
    if (isSoundEnabled) {
      MusicEngine.instance.playTrack(menuTrack);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SettingsBloc, SettingsState>(
      // Propagate settings changes to the audio engines in real time and
      // start the menu track once settings are known or re-enable it when
      // sound is turned back on.
      listener: (BuildContext listenerContext, SettingsState settingsState) {
        MusicEngine.instance.setEnabled(settingsState.isSoundEnabled);
        SfxEngine.instance.setEnabled(settingsState.isSoundEnabled);
        if (settingsState.isSoundEnabled) {
          // Sound was re-enabled while on the menu (e.g. user toggled in
          // Settings and returned). Restart the track.
          MusicEngine.instance.playTrack(menuTrack);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const _Logo(),
                const SizedBox(height: 60),
                PixelButton(
                  label: 'PLAY',
                  onPressed: () => _startGame(context),
                ),
                const SizedBox(height: 16),
                PixelButton(
                  label: 'LEVELS',
                  onPressed: () => _openLevels(context),
                  style: PixelButtonStyle.secondary,
                ),
                const SizedBox(height: 16),
                PixelButton(
                  label: 'SETTINGS',
                  onPressed: () => _openSettings(context),
                  style: PixelButtonStyle.secondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _startGame(BuildContext context) {
    // LevelSelectionBloc is pre-loaded at app start via MultiBlocProvider in
    // main.dart, so levelBloc.state is already current here.
    final LevelSelectionBloc levelBloc = context.read<LevelSelectionBloc>();
    final LevelSelectionState levelState = levelBloc.state;
    int targetLevelId = levelState.totalLevels;
    for (int id = 1; id <= levelState.totalLevels; id++) {
      if (levelState.isUnlocked(id) && !levelState.isCompleted(id)) {
        targetLevelId = id;
        break;
      }
    }

    final GameBloc gameBloc = context.read<GameBloc>();
    gameBloc.add(const GameReset());

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider.value(
          value: gameBloc,
          child: GamePage(levelId: targetLevelId),
        ),
      ),
    );
  }

  void _openLevels(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const LevelsPage(),
      ),
    );
  }

  void _openSettings(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const SettingsPage(),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'BRICK',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 48,
            fontFamily: 'PixelFont',
            letterSpacing: 8,
            shadows: [
              Shadow(
                color: AppColors.primary.withValues(alpha: 0.5),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
        ),
        Text(
          'BREAKER',
          style: TextStyle(
            color: AppColors.secondary,
            fontSize: 32,
            fontFamily: 'PixelFont',
            letterSpacing: 6,
            shadows: [
              Shadow(
                color: AppColors.secondary.withValues(alpha: 0.5),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
