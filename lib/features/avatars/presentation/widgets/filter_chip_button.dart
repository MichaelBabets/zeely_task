import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:zeely_task/core/theme/app_colors.dart';
import 'package:zeely_task/core/theme/app_text_styles.dart';

/// The pill-shaped "Gender / Age / Pose" buttons in the filter row. Shows a
/// small count badge once at least one option is selected in that category.
class FilterChipButton extends StatelessWidget {
  const FilterChipButton({
    required this.label,
    required this.selectedCount,
    required this.onTap,
    super.key,
  });

  final String label;
  final int selectedCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.background,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: AppColors.chipBorder),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(label, style: AppTextStyles.filterChipLabel),
              if (selectedCount > 0) ...<Widget>[
                const SizedBox(width: 4),
                _CountBadge(count: selectedCount),
              ],
              const SizedBox(width: 12),
              SvgPicture.asset('assets/images/dropdown_arrow.svg', width: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: 18,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.ink,
        shape: BoxShape.circle,
      ),
      child: Text(
        '$count',
        textAlign: TextAlign.center,
        style: AppTextStyles.badgeCount,
        strutStyle: const StrutStyle(
          fontSize: 11,
          height: 1,
          forceStrutHeight: true,
        ),
      ),
    );
  }
}
