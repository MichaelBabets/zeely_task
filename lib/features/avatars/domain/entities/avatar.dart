import 'package:equatable/equatable.dart';

import 'package:zeely_task/features/avatars/domain/entities/gender.dart';
import 'package:zeely_task/features/avatars/domain/entities/pose.dart';

class Avatar extends Equatable {
  const Avatar({
    required this.id,
    required this.name,
    required this.gender,
    required this.age,
    required this.pose,
    required this.imagePath,
  });

  final String id;
  final String name;
  final Gender gender;
  final int age;
  final Pose pose;
  final String imagePath;

  @override
  List<Object?> get props =>
      <Object?>[id, name, gender, age, pose, imagePath];
}
