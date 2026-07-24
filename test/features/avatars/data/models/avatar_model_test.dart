import 'package:flutter_test/flutter_test.dart';
import 'package:zeely_task/features/avatars/data/models/avatar_model.dart';
import 'package:zeely_task/features/avatars/domain/entities/gender.dart';
import 'package:zeely_task/features/avatars/domain/entities/pose.dart';

void main() {
  group('AvatarModel', () {
    final Map<String, dynamic> json = <String, dynamic>{
      'id': 'a1',
      'name': 'Jennifer',
      'gender': 'female',
      'age': 21,
      'pose': 'selfie',
      'imagePath': 'assets/images/11.png',
    };

    test('fromJson parses every field', () {
      final AvatarModel model = AvatarModel.fromJson(json);

      expect(model.id, 'a1');
      expect(model.name, 'Jennifer');
      expect(model.gender, Gender.female);
      expect(model.age, 21);
      expect(model.pose, Pose.selfie);
      expect(model.imagePath, 'assets/images/11.png');
    });

    test('toJson is the inverse of fromJson', () {
      final AvatarModel model = AvatarModel.fromJson(json);
      expect(model.toJson(), json);
    });
  });
}
