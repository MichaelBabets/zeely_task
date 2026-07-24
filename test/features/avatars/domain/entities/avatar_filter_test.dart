import 'package:flutter_test/flutter_test.dart';
import 'package:zeely_task/features/avatars/domain/entities/age_group.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar_filter.dart';
import 'package:zeely_task/features/avatars/domain/entities/gender.dart';

void main() {
  group('AvatarFilter', () {
    test('none / default constructor is empty', () {
      expect(AvatarFilter.none.isEmpty, isTrue);
      expect(const AvatarFilter().isEmpty, isTrue);
      expect(AvatarFilter.none.isNotEmpty, isFalse);
    });

    test('isNotEmpty is true when any single category has a selection', () {
      expect(
        const AvatarFilter(genders: {Gender.male}).isNotEmpty,
        isTrue,
      );
      expect(
        const AvatarFilter(ageGroups: {AgeGroup.adults}).isNotEmpty,
        isTrue,
      );
    });

    test('copyWith replaces only the provided category', () {
      const AvatarFilter original = AvatarFilter(genders: {Gender.male});
      final AvatarFilter updated =
          original.copyWith(ageGroups: {AgeGroup.adults});

      expect(updated.genders, {Gender.male});
      expect(updated.ageGroups, {AgeGroup.adults});
      expect(updated.poses, isEmpty);
    });

    test('two filters with equal selections are value-equal', () {
      const AvatarFilter a = AvatarFilter(genders: {Gender.male, Gender.female});
      const AvatarFilter b = AvatarFilter(genders: {Gender.female, Gender.male});
      expect(a, equals(b));
    });
  });
}
