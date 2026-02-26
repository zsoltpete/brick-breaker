import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/theme/app_colors.dart';
import '../bloc/level_selection/level_selection_bloc.dart';
import '../bloc/level_selection/level_selection_event.dart';
import '../bloc/settings/settings_bloc.dart';
import '../bloc/settings/settings_event.dart';
import '../bloc/settings/settings_state.dart';
import '../widgets/cheat_code_dialog.dart';
import '../widgets/pixel_button.dart';
import '../widgets/pixel_toggle_row.dart';
import '../widgets/reset_progress_dialog.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SettingsBloc, SettingsState>(
      listenWhen: (previous, current) =>
          (current.progressResetSuccess != null &&
              previous.progressResetSuccess != current.progressResetSuccess) ||
          (current.cheatResult != null &&
              previous.cheatResult != current.cheatResult),
      listener: (context, state) {
        if (state.progressResetSuccess == true) {
          context
              .read<LevelSelectionBloc>()
              .add(const LevelSelectionLoaded());
        }
        if (state.cheatResult == CheatResult.success) {
          context
              .read<LevelSelectionBloc>()
              .add(const LevelSelectionLoaded());
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Cheat activated!')),
          );
        } else if (state.cheatResult == CheatResult.invalid) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Invalid code.')),
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Header(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 32),
                      BlocBuilder<SettingsBloc, SettingsState>(
                        builder: (context, state) {
                          return Column(
                            children: [
                              PixelToggleRow(
                                label: 'SOUND',
                                value: state.isSoundEnabled,
                                onToggle: () => context
                                    .read<SettingsBloc>()
                                    .add(const SoundToggled()),
                              ),
                              const SizedBox(height: 16),
                              PixelToggleRow(
                                label: 'VIBRATION',
                                value: state.isVibrationEnabled,
                                onToggle: () => context
                                    .read<SettingsBloc>()
                                    .add(const VibrationToggled()),
                              ),
                            ],
                          );
                        },
                      ),
                      const Spacer(),
                      PixelButton(
                        label: 'ENTER CHEAT CODE',
                        style: PixelButtonStyle.secondary,
                        width: double.infinity,
                        onPressed: () => _showCheatCodeDialog(context),
                      ),
                      const SizedBox(height: 12),
                      PixelButton(
                        label: 'RESET PROGRESS',
                        style: PixelButtonStyle.secondary,
                        width: double.infinity,
                        onPressed: () => _showResetDialog(context),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showCheatCodeDialog(BuildContext context) async {
    final String? code = await showDialog<String>(
      context: context,
      builder: (_) => const CheatCodeDialog(),
    );
    if (code != null && code.isNotEmpty && context.mounted) {
      context.read<SettingsBloc>().add(CheatCodeEntered(code: code));
    }
  }

  Future<void> _showResetDialog(BuildContext context) async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => const ResetProgressDialog(),
    );
    if (confirmed == true && context.mounted) {
      context.read<SettingsBloc>().add(const ProgressResetRequested());
    }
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
              'SETTINGS',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 28,
                fontFamily: 'PixelFont',
                letterSpacing: 4,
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
