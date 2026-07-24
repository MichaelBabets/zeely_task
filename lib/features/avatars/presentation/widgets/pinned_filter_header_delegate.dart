import 'package:flutter/material.dart';

import 'package:zeely_task/core/theme/app_colors.dart';
import 'package:zeely_task/features/avatars/presentation/widgets/filter_row.dart';

/// The filter row, pinned directly under [CollapsingTitleHeaderDelegate].
/// Fixed height (`minExtent == maxExtent`), so it never shrinks or
/// disappears — it just gets pushed toward the top as the title header
/// above it collapses.
class PinnedFilterHeaderDelegate extends SliverPersistentHeaderDelegate {
  const PinnedFilterHeaderDelegate();

  static const double _height = 68;

  @override
  double get maxExtent => _height;

  @override
  double get minExtent => _height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return const ColoredBox(
      color: AppColors.background,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: FilterRow(),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant PinnedFilterHeaderDelegate oldDelegate) => false;
}
