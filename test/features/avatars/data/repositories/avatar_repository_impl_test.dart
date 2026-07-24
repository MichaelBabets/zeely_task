import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:zeely_task/features/avatars/data/datasources/avatar_local_data_source.dart';
import 'package:zeely_task/features/avatars/data/mappers/avatar_mapper.dart';
import 'package:zeely_task/features/avatars/data/models/avatar_model.dart';
import 'package:zeely_task/features/avatars/data/repositories/avatar_repository_impl.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';
import 'package:zeely_task/features/avatars/domain/entities/gender.dart';
import 'package:zeely_task/features/avatars/domain/entities/pose.dart';

class _MockAvatarLocalDataSource extends Mock
    implements AvatarLocalDataSource {}

void main() {
  late _MockAvatarLocalDataSource dataSource;
  late AvatarRepositoryImpl repository;

  setUp(() {
    dataSource = _MockAvatarLocalDataSource();
    repository = AvatarRepositoryImpl(dataSource, const AvatarMapper());
  });

  test('getAvatars maps every model onto its entity', () async {
    final models = <AvatarModel>[
      const AvatarModel(
        id: 'a1',
        name: 'Jennifer',
        gender: Gender.female,
        age: 21,
        pose: Pose.selfie,
        imagePath: 'assets/images/11.png',
      ),
    ];
    when(() => dataSource.getAvatars()).thenAnswer((_) async => models);

    final result = await repository.getAvatars();

    expect(result, <Avatar>[
      const Avatar(
        id: 'a1',
        name: 'Jennifer',
        gender: Gender.female,
        age: 21,
        pose: Pose.selfie,
        imagePath: 'assets/images/11.png',
      ),
    ]);
    verify(() => dataSource.getAvatars()).called(1);
  });

  test('propagates data source errors', () async {
    when(() => dataSource.getAvatars()).thenThrow(Exception('boom'));

    expect(() => repository.getAvatars(), throwsException);
  });
}
