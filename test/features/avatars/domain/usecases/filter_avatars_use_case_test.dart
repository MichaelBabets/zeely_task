import 'package:flutter_test/flutter_test.dart';
import 'package:zeely_task/features/avatars/domain/entities/age_group.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar_filter.dart';
import 'package:zeely_task/features/avatars/domain/entities/gender.dart';
import 'package:zeely_task/features/avatars/domain/entities/pose.dart';
import 'package:zeely_task/features/avatars/domain/usecases/filter_avatars_use_case.dart';

import '../../../../support/avatar_fixtures.dart';

void main() {
  const FilterAvatarsUseCase filterAvatars = FilterAvatarsUseCase();

  group('FilterAvatarsUseCase', () {
    test('an empty filter returns the input list unchanged', () {
      final avatars = sampleAvatars();
      expect(filterAvatars(avatars, AvatarFilter.none), avatars);
    });

    test('filters by a single category', () {
      final avatars = sampleAvatars();
      final result = filterAvatars(
        avatars,
        const AvatarFilter(genders: {Gender.male}),
      );
      expect(result, everyElement(predicate<Avatar>((a) => a.gender == Gender.male)));
      expect(result.map((a) => a.id), containsAll(<String>['a3', 'a4']));
      expect(result, hasLength(2));
    });

    test('OR semantics within a single category', () {
      final avatars = sampleAvatars();
      final result = filterAvatars(
        avatars,
        const AvatarFilter(poses: {Pose.selfie, Pose.sitting}),
      );
      expect(result.map((a) => a.id), containsAll(<String>['a1', 'a2']));
      expect(result, hasLength(2));
    });

    test('AND semantics across categories', () {
      final avatars = sampleAvatars();
      // a3 is the only male avatar in the "standing" pose.
      final result = filterAvatars(
        avatars,
        const AvatarFilter(
          genders: {Gender.male},
          poses: {Pose.standing},
        ),
      );
      expect(result.map((a) => a.id), <String>['a3']);
    });

    test('age filter buckets exact ages into ranges', () {
      final avatars = sampleAvatars();
      final result = filterAvatars(
        avatars,
        const AvatarFilter(ageGroups: {AgeGroup.olderAdults}),
      );
      expect(result.map((a) => a.id), containsAll(<String>['a4', 'a5']));
      expect(result, hasLength(2));
    });

    test('combining all three categories with no matches returns empty', () {
      final avatars = sampleAvatars();
      final result = filterAvatars(
        avatars,
        const AvatarFilter(
          genders: {Gender.male},
          ageGroups: {AgeGroup.olderAdults},
          poses: {Pose.carSelfie},
        ),
      );
      expect(result, isEmpty);
    });
  });
}
