/// Age buckets used by the Age filter. An avatar's exact [age] (an int)
/// falls into exactly one of these ranges — see [AgeGroupX.contains].
enum AgeGroup { youngAdults, adults, middleAgedAdults, olderAdults }

extension AgeGroupX on AgeGroup {
  /// Whether [age] falls within this group's range.
  bool contains(int age) {
    switch (this) {
      case AgeGroup.youngAdults:
        return age >= 18 && age <= 24;
      case AgeGroup.adults:
        return age >= 25 && age <= 39;
      case AgeGroup.middleAgedAdults:
        return age >= 40 && age <= 64;
      case AgeGroup.olderAdults:
        return age >= 65;
    }
  }
}
