import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:zeely_task/features/avatars/domain/repositories/avatar_repository.dart';
import 'package:zeely_task/features/avatars/domain/usecases/get_avatars_use_case.dart';

import '../../../../support/avatar_fixtures.dart';

class _MockAvatarRepository extends Mock implements AvatarRepository {}

void main() {
  late _MockAvatarRepository repository;
  late GetAvatarsUseCase useCase;

  setUp(() {
    repository = _MockAvatarRepository();
    useCase = GetAvatarsUseCase(repository);
  });

  test('delegates to AvatarRepository.getAvatars and returns its result', () async {
    final avatars = sampleAvatars();
    when(() => repository.getAvatars()).thenAnswer((_) async => avatars);

    final result = await useCase();

    expect(result, avatars);
    verify(() => repository.getAvatars()).called(1);
  });

  test('propagates errors from the repository', () async {
    when(() => repository.getAvatars()).thenThrow(Exception('boom'));

    expect(() => useCase(), throwsException);
  });
}
