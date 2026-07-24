import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';
import 'package:zeely_task/features/avatars/domain/repositories/avatar_repository.dart';

/// Thin wrapper around [AvatarRepository.getAvatars].
///
/// The repository call is a single, trivial read, so this use case adds no
/// real behavior today — it exists to keep the cubit decoupled from the
/// repository interface and to give the list-loading flow a natural place
/// to grow (e.g. pagination, sorting) without touching presentation code.
class GetAvatarsUseCase {
  const GetAvatarsUseCase(this._repository);

  final AvatarRepository _repository;

  Future<List<Avatar>> call() => _repository.getAvatars();
}
