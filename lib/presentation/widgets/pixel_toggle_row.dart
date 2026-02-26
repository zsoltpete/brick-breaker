import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class PixelToggleRow extends StatelessWidget {
  const PixelToggleRow({
    super.key,
    required this.label,
    required this.value,
    required this.onToggle,
  });

  final String label;
  final bool value;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.white,
            fontSize: 16,
            fontFamily: 'PixelFont',
            letterSpacing: 3,
          ),
        ),
        GestureDetector(
          onTap: onToggle,
          child: Container(
            width: 56,
            height: 28,
            decoration: BoxDecoration(
              color: value ? AppColors.primary : AppColors.grey,
              border: Border.all(
                color: value ? AppColors.primary : AppColors.grey,
                width: 2,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              value ? 'ON' : 'OFF',
              style: const TextStyle(
                color: AppColors.background,
                fontSize: 12,
                fontFamily: 'PixelFont',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
