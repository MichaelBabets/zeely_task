import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';
import 'package:zeely_task/features/avatars/domain/entities/gender.dart';
import 'package:zeely_task/features/avatars/domain/entities/pose.dart';

/// Shared test fixtures so unit and widget tests build avatars consistently.
Avatar buildAvatar({
  String id = 'a1',
  String name = 'Jennifer',
  Gender gender = Gender.female,
  int age = 21,
  Pose pose = Pose.selfie,
  String imagePath = 'assets/images/11.png',
}) {
  return Avatar(
    id: id,
    name: name,
    gender: gender,
    age: age,
    pose: pose,
    imagePath: imagePath,
  );
}

List<Avatar> sampleAvatars() => <Avatar>[
      buildAvatar(),
      buildAvatar(id: 'a2', name: 'Mary', age: 38, pose: Pose.sitting),
      buildAvatar(id: 'a3', name: 'Tim', gender: Gender.male, age: 29, pose: Pose.standing),
      buildAvatar(id: 'a4', name: 'Lucas', gender: Gender.male, age: 65, pose: Pose.walking),
      buildAvatar(id: 'a5', name: 'Amelia', age: 68, pose: Pose.standing),
    ];
