import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'audio/music_engine.dart';
import 'audio/sfx_engine.dart';
import 'core/constants/game_constants.dart';
import 'data/data_sources/local/level_data_source.dart';
import 'data/data_sources/local/settings_data_source.dart';
import 'data/repositories/game_repository_impl.dart';
import 'data/repositories/settings_repository_impl.dart';
import 'domain/use_cases/apply_cheat_code_use_case.dart';
import 'domain/use_cases/load_completed_levels_use_case.dart';
import 'domain/use_cases/load_level_use_case.dart';
import 'domain/use_cases/reset_progress_use_case.dart';
import 'domain/use_cases/save_completed_level_use_case.dart';
import 'domain/use_cases/save_high_score_use_case.dart';
import 'presentation/bloc/game/game_bloc.dart';
import 'presentation/bloc/level_selection/level_selection_bloc.dart';
import 'presentation/bloc/settings/settings_bloc.dart';
import 'presentation/bloc/settings/settings_event.dart';
import 'presentation/pages/menu_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  await MusicEngine.instance.init();
  await SfxEngine.instance.init();

  runApp(const BrickBreakerApp());
}

class BrickBreakerApp extends StatefulWidget {
  const BrickBreakerApp({super.key});

  @override
  State<BrickBreakerApp> createState() => _BrickBreakerAppState();
}

class _BrickBreakerAppState extends State<BrickBreakerApp> {
  late final AppLifecycleListener _lifecycleListener;

  @override
  void initState() {
    super.initState();
    _lifecycleListener = AppLifecycleListener(
      onPause: _onPause,
      onHide: _onPause,
      onResume: _onResume,
    );
  }

  void _onPause() {
    MusicEngine.instance.pause();
    SfxEngine.instance.pause();
  }

  Future<void> _onResume() async {
    await MusicEngine.instance.resume();
  }

  @override
  void dispose() {
    _lifecycleListener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final LevelDataSource levelDataSource = LevelDataSource();
    final SettingsDataSource settingsDataSource = SettingsDataSource();

    final GameRepositoryImpl gameRepo = GameRepositoryImpl(levelDataSource);
    final SettingsRepositoryImpl settingsRepo =
        SettingsRepositoryImpl(settingsDataSource);

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: gameRepo),
        RepositoryProvider.value(value: settingsRepo),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => GameBloc(
              loadLevelUseCase: LoadLevelUseCase(gameRepo),
              saveHighScoreUseCase: SaveHighScoreUseCase(gameRepo),
              saveCompletedLevelUseCase: SaveCompletedLevelUseCase(gameRepo),
            ),
          ),
          BlocProvider(
            create: (_) => LevelSelectionBloc(
              loadCompletedLevelsUseCase:
                  LoadCompletedLevelsUseCase(gameRepo),
              totalLevels: GameConstants.availableLevels,
            ),
          ),
          BlocProvider(
            create: (_) => SettingsBloc(
              settingsRepository: settingsRepo,
              resetProgressUseCase: ResetProgressUseCase(gameRepo),
              applyCheatCodeUseCase: ApplyCheatCodeUseCase(
                saveCompletedLevel: SaveCompletedLevelUseCase(gameRepo),
                availableLevels: GameConstants.availableLevels,
              ),
            )..add(const SettingsLoaded()),
          ),
        ],
        child: const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: MenuPage(),
        ),
      ),
    );
  }
}
