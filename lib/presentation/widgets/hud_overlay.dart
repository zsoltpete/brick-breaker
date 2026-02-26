import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_colors.dart';
import '../bloc/game/game_bloc.dart';
import '../bloc/game/game_event.dart';
import '../bloc/game/game_state.dart';

class HudOverlay extends StatelessWidget {
  const HudOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameBloc, GameState>(
      builder: (context, state) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _LivesIndicator(lives: state.lives),
                _ScoreDisplay(score: state.score),
                _PauseButton(onTap: () {
                  context.read<GameBloc>().add(const GamePaused());
                }),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _LivesIndicator extends StatelessWidget {
  const _LivesIndicator({required this.lives});
  final int lives;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        lives,
        (_) => const Padding(
          padding: EdgeInsets.only(right: 4),
          child: Icon(Icons.favorite, color: AppColors.accent, size: 16),
        ),
      ),
    );
  }
}

class _ScoreDisplay extends StatelessWidget {
  const _ScoreDisplay({required this.score});
  final int score;

  @override
  Widget build(BuildContext context) {
    return Text(
      score.toString().padLeft(6, '0'),
      style: const TextStyle(
        color: AppColors.hudText,
        fontSize: 18,
        fontFamily: 'PixelFont',
        letterSpacing: 3,
      ),
    );
  }
}

class _PauseButton extends StatelessWidget {
  const _PauseButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        onTap();
      },
      child: const Icon(Icons.pause, color: AppColors.hudIcon, size: 24),
    );
  }
}
