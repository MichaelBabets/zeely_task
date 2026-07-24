import 'package:flutter_test/flutter_test.dart';
import 'package:zeely_task/features/avatars/domain/entities/age_group.dart';

void main() {
  group('AgeGroup.contains', () {
    test('youngAdults covers 18-24 inclusive', () {
      expect(AgeGroup.youngAdults.contains(17), isFalse);
      expect(AgeGroup.youngAdults.contains(18), isTrue);
      expect(AgeGroup.youngAdults.contains(21), isTrue);
      expect(AgeGroup.youngAdults.contains(24), isTrue);
      expect(AgeGroup.youngAdults.contains(25), isFalse);
    });

    test('adults covers 25-39 inclusive', () {
      expect(AgeGroup.adults.contains(24), isFalse);
      expect(AgeGroup.adults.contains(25), isTrue);
      expect(AgeGroup.adults.contains(39), isTrue);
      expect(AgeGroup.adults.contains(40), isFalse);
    });

    test('middleAgedAdults covers 40-64 inclusive', () {
      expect(AgeGroup.middleAgedAdults.contains(39), isFalse);
      expect(AgeGroup.middleAgedAdults.contains(40), isTrue);
      expect(AgeGroup.middleAgedAdults.contains(64), isTrue);
      expect(AgeGroup.middleAgedAdults.contains(65), isFalse);
    });

    test('olderAdults covers 65 and above, with no upper bound', () {
      expect(AgeGroup.olderAdults.contains(64), isFalse);
      expect(AgeGroup.olderAdults.contains(65), isTrue);
      expect(AgeGroup.olderAdults.contains(120), isTrue);
    });
  });
}
