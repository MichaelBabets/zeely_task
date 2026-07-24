// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'avatar_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvatarModel _$AvatarModelFromJson(Map<String, dynamic> json) => AvatarModel(
  id: json['id'] as String,
  name: json['name'] as String,
  gender: $enumDecode(_$GenderEnumMap, json['gender']),
  age: (json['age'] as num).toInt(),
  pose: $enumDecode(_$PoseEnumMap, json['pose']),
  imagePath: json['imagePath'] as String,
);

Map<String, dynamic> _$AvatarModelToJson(AvatarModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'gender': _$GenderEnumMap[instance.gender]!,
      'age': instance.age,
      'pose': _$PoseEnumMap[instance.pose]!,
      'imagePath': instance.imagePath,
    };

const _$GenderEnumMap = {Gender.male: 'male', Gender.female: 'female'};

const _$PoseEnumMap = {
  Pose.standing: 'standing',
  Pose.sitting: 'sitting',
  Pose.selfie: 'selfie',
  Pose.carSelfie: 'carSelfie',
  Pose.walking: 'walking',
};
