import 'package:flutter_test/flutter_test.dart';
import 'package:zeely_task/features/avatars/data/datasources/avatar_local_data_source.dart';
import 'package:zeely_task/features/avatars/data/models/avatar_model.dart';

void main() {
  group('MockAvatarLocalDataSource', () {
    const MockAvatarLocalDataSource dataSource = MockAvatarLocalDataSource();

    test('returns a non-empty list of avatars with unique ids', () async {
      final List<AvatarModel> avatars = await dataSource.getAvatars();

      expect(avatars, isNotEmpty);
      expect(avatars.map((a) => a.id).toSet(), hasLength(avatars.length));
    });

    test('covers more than one gender, age group and pose', () async {
      final List<AvatarModel> avatars = await dataSource.getAvatars();

      expect(avatars.map((a) => a.gender).toSet().length, greaterThan(1));
      expect(avatars.map((a) => a.pose).toSet().length, greaterThan(1));
      expect(avatars.map((a) => a.age).toSet().length, greaterThan(1));
    });
  });
}
