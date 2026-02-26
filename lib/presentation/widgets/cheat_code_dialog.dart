import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'pixel_button.dart';

class CheatCodeDialog extends StatefulWidget {
  const CheatCodeDialog({super.key});

  @override
  State<CheatCodeDialog> createState() => _CheatCodeDialogState();
}

class _CheatCodeDialogState extends State<CheatCodeDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _confirm() {
    Navigator.of(context).pop(_controller.text.trim());
  }

  void _cancel() {
    Navigator.of(context).pop(null);
  }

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
              'CHEAT CODE',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 20,
                fontFamily: 'PixelFont',
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _controller,
              autofocus: true,
              textCapitalization: TextCapitalization.characters,
              style: const TextStyle(
                color: AppColors.white,
                fontFamily: 'PixelFont',
                fontSize: 16,
                letterSpacing: 2,
              ),
              cursorColor: AppColors.primary,
              decoration: const InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(
                    color: AppColors.primary,
                    width: 2,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.zero,
                  borderSide: BorderSide(
                    color: AppColors.primary,
                    width: 2,
                  ),
                ),
                hintText: 'ENTER CODE',
                hintStyle: TextStyle(
                  color: AppColors.grey,
                  fontFamily: 'PixelFont',
                  fontSize: 14,
                  letterSpacing: 2,
                ),
                filled: true,
                fillColor: AppColors.backgroundAlt,
              ),
              onSubmitted: (_) => _confirm(),
            ),
            const SizedBox(height: 24),
            PixelButton(
              label: 'CONFIRM',
              width: double.infinity,
              onPressed: _confirm,
            ),
            const SizedBox(height: 12),
            PixelButton(
              label: 'CANCEL',
              style: PixelButtonStyle.secondary,
              width: double.infinity,
              onPressed: _cancel,
            ),
          ],
        ),
      ),
    );
  }
}
