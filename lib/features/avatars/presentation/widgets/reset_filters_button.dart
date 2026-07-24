import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:zeely_task/core/theme/app_colors.dart';
import 'package:zeely_task/l10n/gen/app_localizations.dart';

/// The [X] button that clears every active filter. Only rendered by the
/// caller when at least one filter is active. Styled to match the
/// Gender/Age/Pose pills (see [FilterChipButton]): same radius, border and
/// height.
class ResetFiltersButton extends StatelessWidget {
  const ResetFiltersButton({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Semantics(
      button: true,
      label: l10n.resetFiltersTooltip,
      child: Material(
        color: AppColors.background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: AppColors.chipBorder),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: onTap,
          child: SizedBox(
            width: 36,
            height: 36,
            child: Center(
              child: SvgPicture.asset('assets/images/close.svg', width: 16),
            ),
          ),
        ),
      ),
    );
  }
}
