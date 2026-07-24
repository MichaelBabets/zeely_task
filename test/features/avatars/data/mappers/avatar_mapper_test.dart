import 'package:flutter_test/flutter_test.dart';
import 'package:zeely_task/features/avatars/data/mappers/avatar_mapper.dart';
import 'package:zeely_task/features/avatars/data/models/avatar_model.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';
import 'package:zeely_task/features/avatars/domain/entities/gender.dart';
import 'package:zeely_task/features/avatars/domain/entities/pose.dart';

void main() {
  test('toEntity maps every field from AvatarModel onto Avatar', () {
    const AvatarModel model = AvatarModel(
      id: 'a1',
      name: 'Jennifer',
      gender: Gender.female,
      age: 21,
      pose: Pose.selfie,
      imagePath: 'assets/images/11.png',
    );

    expect(
      const AvatarMapper().toEntity(model),
      const Avatar(
        id: 'a1',
        name: 'Jennifer',
        gender: Gender.female,
        age: 21,
        pose: Pose.selfie,
        imagePath: 'assets/images/11.png',
      ),
    );
  });
}
