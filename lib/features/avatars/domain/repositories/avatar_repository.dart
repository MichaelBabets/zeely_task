import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';

abstract interface class AvatarRepository {
  Future<List<Avatar>> getAvatars();
}
