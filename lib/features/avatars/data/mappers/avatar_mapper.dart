import 'package:zeely_task/features/avatars/data/models/avatar_model.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';

/// Translates the data layer's [AvatarModel] into the domain's [Avatar].
/// The only place either type is aware of the other.
class AvatarMapper {
  const AvatarMapper();

  Avatar toEntity(AvatarModel model) {
    return Avatar(
      id: model.id,
      name: model.name,
      gender: model.gender,
      age: model.age,
      pose: model.pose,
      imagePath: model.imagePath,
    );
  }
}
