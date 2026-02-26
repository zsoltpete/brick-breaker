import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/game_constants.dart';
import '../../core/theme/app_colors.dart';

enum PixelButtonStyle { primary, secondary }

class PixelButton extends StatelessWidget {
  const PixelButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = PixelButtonStyle.primary,
    this.width = GameConstants.pixelButtonDefaultWidth,
  });

  final String label;
  final VoidCallback onPressed;
  final PixelButtonStyle style;
  final double width;

  @override
  Widget build(BuildContext context) {
    final color =
        style == PixelButtonStyle.primary ? AppColors.primary : AppColors.grey;

    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        onPressed();
      },
      child: Container(
        width: width,
        height: GameConstants.pixelButtonHeight,
        decoration: BoxDecoration(
          border: Border.all(color: color, width: 2),
          color: color.withValues(alpha: 0.1),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 18,
            fontFamily: 'PixelFont',
            letterSpacing: 4,
          ),
        ),
      ),
    );
  }
}
