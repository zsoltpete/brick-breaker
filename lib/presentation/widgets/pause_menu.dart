import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_colors.dart';
import '../bloc/game/game_bloc.dart';
import '../bloc/game/game_event.dart';
import 'pixel_button.dart';

class PauseMenu extends StatelessWidget {
  const PauseMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background.withValues(alpha: 0.85),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'PAUSED',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 36,
                fontFamily: 'PixelFont',
                letterSpacing: 6,
              ),
            ),
            const SizedBox(height: 40),
            PixelButton(
              label: 'RESUME',
              onPressed: () =>
                  context.read<GameBloc>().add(const GameResumed()),
            ),
            const SizedBox(height: 16),
            PixelButton(
              label: 'QUIT',
              onPressed: () => Navigator.of(context).pop(),
              style: PixelButtonStyle.secondary,
            ),
          ],
        ),
      ),
    );
  }
}
