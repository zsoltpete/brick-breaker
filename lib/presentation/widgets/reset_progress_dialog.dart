import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'pixel_button.dart';

class ResetProgressDialog extends StatelessWidget {
  const ResetProgressDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          border: Border.all(color: AppColors.primary, width: 2),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'RESET PROGRESS?',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 20,
                fontFamily: 'PixelFont',
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'All level progress will be lost.',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 14,
                fontFamily: 'PixelFont',
                letterSpacing: 1,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: PixelButton(
                    label: 'RESET PROGRESS',
                    onPressed: () => Navigator.of(context).pop(true),
                    width: double.infinity,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: PixelButton(
                    label: 'CANCEL',
                    style: PixelButtonStyle.secondary,
                    onPressed: () => Navigator.of(context).pop(false),
                    width: double.infinity,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
