import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../audio/music_engine.dart';
import '../../audio/tracks/level_tracks.dart';
import '../../core/constants/game_constants.dart';
import '../../core/theme/app_colors.dart';
import '../bloc/game/game_bloc.dart';
import '../bloc/game/game_event.dart';
import '../bloc/game/game_state.dart';
import 'pixel_button.dart';

class LevelCompleteOverlay extends StatelessWidget {
  const LevelCompleteOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background.withValues(alpha: 0.9),
      child: Center(
        child: BlocBuilder<GameBloc, GameState>(
          builder: (context, state) {
            final int? currentLevelId = state.level?.id;
            final bool isLastLevel =
                currentLevelId == null ||
                currentLevelId >= GameConstants.availableLevels;
            // Non-null next level id, safe to use inside the CONTINUE block.
            final int nextLevelId = (currentLevelId ?? 1) + 1;

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'LEVEL',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 36,
                    fontFamily: 'PixelFont',
                    letterSpacing: 6,
                  ),
                ),
                const Text(
                  'CLEAR!',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontSize: 36,
                    fontFamily: 'PixelFont',
                    letterSpacing: 6,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'SCORE  ${state.score.toString().padLeft(6, '0')}',
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 20,
                    fontFamily: 'PixelFont',
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 40),
                if (!isLastLevel) ...[
                  PixelButton(
                    label: 'CONTINUE',
                    onPressed: () {
                      final double screenWidth =
                          MediaQuery.of(context).size.width;
                      // Switch music before GameStarted so the new track
                      // starts in sync with the level transition.  GamePage
                      // stays mounted (no navigation), so initState() will
                      // NOT fire again – we must trigger the track switch here.
                      MusicEngine.instance.playTrack(
                        trackForLevel(nextLevelId),
                      );
                      context.read<GameBloc>().add(const GameReset());
                      context.read<GameBloc>().add(
                            GameStarted(
                              levelId: nextLevelId,
                              screenWidth: screenWidth,
                            ),
                          );
                    },
                  ),
                  const SizedBox(height: 16),
                ],
                PixelButton(
                  label: 'RESTART',
                  onPressed: () {
                    final double screenWidth =
                        MediaQuery.of(context).size.width;
                    context.read<GameBloc>().add(const GameReset());
                    context.read<GameBloc>().add(
                          GameStarted(
                            levelId: state.level?.id ?? 1,
                            screenWidth: screenWidth,
                          ),
                        );
                  },
                ),
                const SizedBox(height: 16),
                PixelButton(
                  label: 'MENU',
                  onPressed: () => Navigator.of(context).pop(),
                  style: PixelButtonStyle.secondary,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
