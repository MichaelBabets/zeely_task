import 'package:zeely_task/features/avatars/domain/entities/age_group.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar_filter.dart';

/// Applies an [AvatarFilter] to a list of avatars.
///
/// A pure function on purpose: it has no dependencies, so it is unit-tested
/// directly and reused unchanged by both the presentation layer and its
/// tests. See [AvatarFilter] for the AND/OR matching rules.
class FilterAvatarsUseCase {
  const FilterAvatarsUseCase();

  List<Avatar> call(List<Avatar> avatars, AvatarFilter filter) {
    if (filter.isEmpty) return avatars;

    return avatars.where((Avatar avatar) {
      final bool matchesGender =
          filter.genders.isEmpty || filter.genders.contains(avatar.gender);
      final bool matchesAge = filter.ageGroups.isEmpty ||
          filter.ageGroups.any((group) => group.contains(avatar.age));
      final bool matchesPose =
          filter.poses.isEmpty || filter.poses.contains(avatar.pose);
      return matchesGender && matchesAge && matchesPose;
    }).toList(growable: false);
  }
}
