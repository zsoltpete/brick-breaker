import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../audio/music_engine.dart';
import '../../audio/tracks/menu_track.dart';
import '../../core/theme/app_colors.dart';
import '../bloc/game/game_bloc.dart';
import '../bloc/game/game_event.dart';
import '../bloc/level_selection/level_selection_bloc.dart';
import '../bloc/level_selection/level_selection_event.dart';
import '../bloc/level_selection/level_selection_state.dart';
import '../bloc/settings/settings_bloc.dart';
import 'game_page.dart';

class LevelsPage extends StatefulWidget {
  const LevelsPage({super.key});

  @override
  State<LevelsPage> createState() => _LevelsPageState();
}

class _LevelsPageState extends State<LevelsPage> {
  @override
  void initState() {
    super.initState();
    context.read<LevelSelectionBloc>().add(const LevelSelectionLoaded());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Switch to the menu track whenever LevelsPage becomes (or re-becomes) the
    // top-most page – including when the user pops back from GamePage.
    // Mirrors the same pattern used by MenuPage.didChangeDependencies().
    final bool isSoundEnabled =
        context.read<SettingsBloc>().state.isSoundEnabled;
    if (isSoundEnabled) {
      MusicEngine.instance.playTrack(menuTrack);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const _Header(),
            Expanded(
              child: BlocBuilder<LevelSelectionBloc, LevelSelectionState>(
                builder: (context, state) {
                  if (state.status == LevelSelectionStatus.initial ||
                      state.status == LevelSelectionStatus.loading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  }
                  return GridView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 20,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.9,
                    ),
                    itemCount: state.totalLevels,
                    itemBuilder: (context, index) {
                      final int levelId = index + 1;
                      return _LevelTile(
                        levelId: levelId,
                        isUnlocked: state.isUnlocked(levelId),
                        isCompleted: state.isCompleted(levelId),
                        onTap: state.isUnlocked(levelId)
                            ? () => _startLevel(context, levelId)
                            : null,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _startLevel(BuildContext context, int levelId) {
    final GameBloc gameBloc = context.read<GameBloc>();
    final LevelSelectionBloc levelSelectionBloc =
        context.read<LevelSelectionBloc>();
    gameBloc.add(const GameReset());
    Navigator.of(context)
        .push(
      MaterialPageRoute<void>(
        builder: (_) => BlocProvider.value(
          value: gameBloc,
          child: GamePage(levelId: levelId),
        ),
      ),
    )
        .then((_) {
      if (mounted) {
        levelSelectionBloc.add(const LevelSelectionLoaded());
      }
    });
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Row(
        children: [
          _BackButton(onTap: () => Navigator.of(context).pop()),
          const Expanded(
            child: Text(
              'LEVELS',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 28,
                fontFamily: 'PixelFont',
                letterSpacing: 6,
              ),
            ),
          ),
          const SizedBox(width: 40),
        ],
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  const _BackButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        onTap();
      },
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.primary, width: 2),
          color: AppColors.primary.withValues(alpha: 0.1),
        ),
        alignment: Alignment.center,
        child: const Text(
          '<',
          style: TextStyle(
            color: AppColors.primary,
            fontSize: 20,
            fontFamily: 'PixelFont',
          ),
        ),
      ),
    );
  }
}

class _LevelTile extends StatelessWidget {
  const _LevelTile({
    required this.levelId,
    required this.isUnlocked,
    required this.isCompleted,
    this.onTap,
  });

  final int levelId;
  final bool isUnlocked;
  final bool isCompleted;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Color borderColor;
    final Color numberColor;
    final String? icon;

    if (!isUnlocked) {
      borderColor = AppColors.grey;
      numberColor = AppColors.grey;
      icon = null;
    } else if (isCompleted) {
      borderColor = AppColors.secondary;
      numberColor = AppColors.secondary;
      icon = '*';
    } else {
      borderColor = AppColors.primary;
      numberColor = AppColors.primary;
      icon = '>';
    }

    return GestureDetector(
      onTap: onTap != null
          ? () {
              HapticFeedback.mediumImpact();
              onTap!();
            }
          : null,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: borderColor, width: 2),
          color: borderColor.withValues(alpha: isUnlocked ? 0.1 : 0.04),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              levelId.toString().padLeft(2, '0'),
              style: TextStyle(
                color: numberColor,
                fontSize: 28,
                fontFamily: 'PixelFont',
              ),
            ),
            if (icon != null) ...[
              const SizedBox(height: 6),
              Text(
                icon,
                style: TextStyle(
                  color: numberColor,
                  fontSize: 14,
                  fontFamily: 'PixelFont',
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
