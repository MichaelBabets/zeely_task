import 'package:zeely_task/features/avatars/data/datasources/avatar_local_data_source.dart';
import 'package:zeely_task/features/avatars/data/mappers/avatar_mapper.dart';
import 'package:zeely_task/features/avatars/data/models/avatar_model.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';
import 'package:zeely_task/features/avatars/domain/repositories/avatar_repository.dart';

class AvatarRepositoryImpl implements AvatarRepository {
  const AvatarRepositoryImpl(this._localDataSource, this._mapper);

  final AvatarLocalDataSource _localDataSource;
  final AvatarMapper _mapper;

  @override
  Future<List<Avatar>> getAvatars() async {
    final List<AvatarModel> models = await _localDataSource.getAvatars();
    return models.map(_mapper.toEntity).toList(growable: false);
  }
}
