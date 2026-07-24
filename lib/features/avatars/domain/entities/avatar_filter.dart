import 'package:equatable/equatable.dart';

import 'package:zeely_task/features/avatars/domain/entities/age_group.dart';
import 'package:zeely_task/features/avatars/domain/entities/gender.dart';
import 'package:zeely_task/features/avatars/domain/entities/pose.dart';

/// The set of currently-selected filter options.
///
/// Semantics: options within a single category are OR'd together (e.g.
/// selecting both "Men" and "Women" matches either), while the three
/// categories are AND'd together (an avatar must satisfy every category
/// that has at least one selection). An empty set for a category means
/// "no constraint" for that category.
class AvatarFilter extends Equatable {
  const AvatarFilter({
    this.genders = const <Gender>{},
    this.ageGroups = const <AgeGroup>{},
    this.poses = const <Pose>{},
  });

  static const AvatarFilter none = AvatarFilter();

  final Set<Gender> genders;
  final Set<AgeGroup> ageGroups;
  final Set<Pose> poses;

  bool get isEmpty => genders.isEmpty && ageGroups.isEmpty && poses.isEmpty;
  bool get isNotEmpty => !isEmpty;

  AvatarFilter copyWith({
    Set<Gender>? genders,
    Set<AgeGroup>? ageGroups,
    Set<Pose>? poses,
  }) {
    return AvatarFilter(
      genders: genders ?? this.genders,
      ageGroups: ageGroups ?? this.ageGroups,
      poses: poses ?? this.poses,
    );
  }

  @override
  List<Object?> get props => <Object?>[genders, ageGroups, poses];
}
