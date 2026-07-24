import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

import 'package:zeely_task/core/theme/app_colors.dart';
import 'package:zeely_task/core/theme/app_text_styles.dart';

/// Back button + title, sized between [_expandedHeight] and
/// [_collapsedHeight]. As the sliver shrinks, the title animates from a
/// large left-aligned position to a small
/// centered one sitting in the same row as the back button — the
/// platform "large title" collapsing pattern.
class CollapsingTitleHeaderDelegate extends SliverPersistentHeaderDelegate {
  const CollapsingTitleHeaderDelegate({
    required this.title,
    required this.titleSemanticsLabel,
    required this.leading,
  });

  final String title;
  final String titleSemanticsLabel;
  final Widget leading;

  static const double _expandedHeight = 90;
  static const double _collapsedHeight = 56;
  static const double _expandedFontSize = 28;
  static const double _collapsedFontSize = 18;

  @override
  double get maxExtent => _expandedHeight;

  @override
  double get minExtent => _collapsedHeight;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    final double t = (shrinkOffset / (maxExtent - minExtent)).clamp(0.0, 1.0);
    final double currentExtent =
        (maxExtent - shrinkOffset).clamp(minExtent, maxExtent);
    final double fontSize = lerpDouble(_expandedFontSize, _collapsedFontSize, t)!;

    return SizedBox(
      height: currentExtent,
      child: ColoredBox(
        color: AppColors.background,
        child: Stack(
          children: <Widget>[
            Positioned(
              left: 0,
              top: 0,
              child: SizedBox(height: _collapsedHeight, child: Center(child: leading)),
            ),
            Positioned.fill(
              child: Align(
                alignment: Alignment.lerp(Alignment.bottomLeft, Alignment.center, t)!,
                child: Padding(
                  padding: EdgeInsetsDirectional.only(
                    start: lerpDouble(20, 0, t)!,
                    bottom: lerpDouble(10, 0, t)!,
                  ),
                  child: Semantics(
                    header: true,
                    label: titleSemanticsLabel,
                    child: Text(
                      title,
                      style: AppTextStyles.screenTitle.copyWith(fontSize: fontSize),
                      strutStyle: StrutStyle(
                        fontSize: fontSize,
                        height: 1,
                        forceStrutHeight: true,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant CollapsingTitleHeaderDelegate oldDelegate) {
    return title != oldDelegate.title || leading != oldDelegate.leading;
  }
}
