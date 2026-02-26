import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_colors.dart';
import '../bloc/game/game_bloc.dart';
import '../bloc/game/game_event.dart';
import '../bloc/game/game_state.dart';
import 'pixel_button.dart';

class GameOverOverlay extends StatelessWidget {
  const GameOverOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background.withValues(alpha: 0.9),
      child: Center(
        child: BlocBuilder<GameBloc, GameState>(
          builder: (context, state) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'GAME OVER',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontSize: 36,
                    fontFamily: 'PixelFont',
                    letterSpacing: 4,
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
                Text(
                  'BEST   ${state.highScore.toString().padLeft(6, '0')}',
                  style: const TextStyle(
                    color: AppColors.secondary,
                    fontSize: 16,
                    fontFamily: 'PixelFont',
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 40),
                PixelButton(
                  label: 'RETRY',
                  onPressed: () {
                    final int levelId = state.level?.id ?? 1;
                    final double screenWidth =
                        MediaQuery.of(context).size.width;
                    context.read<GameBloc>().add(
                          GameStarted(
                            levelId: levelId,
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
