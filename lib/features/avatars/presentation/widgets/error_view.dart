import 'package:flutter/material.dart';

import 'package:zeely_task/core/theme/app_colors.dart';
import 'package:zeely_task/core/theme/app_text_styles.dart';
import 'package:zeely_task/l10n/gen/app_localizations.dart';

/// Shown when [AvatarListCubit] fails to load avatars. Not part of the
/// Figma design (which only covers the happy path and the filtered-empty
/// state) but a reasonable minimum for a real loading flow.
class ErrorView extends StatelessWidget {
  const ErrorView({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(Icons.error_outline_rounded, size: 48, color: AppColors.inkMuted),
            const SizedBox(height: 16),
            Text(
              l10n.errorStateTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.emptyStateTitle,
            ),
            const SizedBox(height: 24),
            OutlinedButton(
              onPressed: onRetry,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.ink,
                side: const BorderSide(color: AppColors.outline, width: 0.5),
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              ),
              child: Text(l10n.retryButton, style: AppTextStyles.secondaryButtonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
