import 'package:flutter/material.dart';

import 'package:zeely_task/core/theme/app_colors.dart';
import 'package:zeely_task/core/theme/app_text_styles.dart';
import 'package:zeely_task/l10n/gen/app_localizations.dart';

/// Shown when the active filters match zero avatars ("Filter 404" frame in
/// the Figma design).
class EmptyFiltersView extends StatelessWidget {
  const EmptyFiltersView({required this.onClearFilters, super.key});

  final VoidCallback onClearFilters;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Image.asset('assets/images/cup.png', width: 140),
            const SizedBox(height: 24),
            Text(
              l10n.emptyStateTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.emptyStateTitle,
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 62,
              child: OutlinedButton(
                onPressed: onClearFilters,
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  side: const BorderSide(color: AppColors.chipBorder, width: 0.5,),
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                ),
                child: Text(
                  l10n.clearFiltersButton,
                  style: AppTextStyles.secondaryButtonLabel,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
