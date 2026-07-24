import 'package:json_annotation/json_annotation.dart';

import 'package:zeely_task/features/avatars/domain/entities/gender.dart';
import 'package:zeely_task/features/avatars/domain/entities/pose.dart';

part 'avatar_model.g.dart';

/// Wire shape of an avatar, independent of the domain `Avatar` entity. Kept
/// separate so a JSON field ever changing shape doesn't ripple into the
/// domain layer — translating one into the other is `AvatarMapper`'s job,
/// not this class's.
@JsonSerializable()
class AvatarModel {
  const AvatarModel({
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

  factory AvatarModel.fromJson(Map<String, dynamic> json) =>
      _$AvatarModelFromJson(json);

  Map<String, dynamic> toJson() => _$AvatarModelToJson(this);
}
