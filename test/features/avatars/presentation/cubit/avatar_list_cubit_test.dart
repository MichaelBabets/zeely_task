import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:zeely_task/features/avatars/domain/repositories/avatar_repository.dart';
import 'package:zeely_task/features/avatars/domain/usecases/get_avatars_use_case.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/avatar_list_cubit.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/avatar_list_state.dart';

import '../../../../support/avatar_fixtures.dart';

class _MockAvatarRepository extends Mock implements AvatarRepository {}

void main() {
  late _MockAvatarRepository repository;
  late GetAvatarsUseCase getAvatarsUseCase;

  setUp(() {
    repository = _MockAvatarRepository();
    getAvatarsUseCase = GetAvatarsUseCase(repository);
  });

  test('initial state is AvatarListInitial', () {
    expect(
      AvatarListCubit(getAvatarsUseCase).state,
      const AvatarListInitial(),
    );
  });

  group('loadAvatars', () {
    final avatars = sampleAvatars();

    blocTest<AvatarListCubit, AvatarListState>(
      'emits [loading, success] when the repository call succeeds',
      setUp: () {
        when(() => repository.getAvatars()).thenAnswer((_) async => avatars);
      },
      build: () => AvatarListCubit(getAvatarsUseCase),
      act: (cubit) => cubit.loadAvatars(),
      expect: () => <AvatarListState>[
        const AvatarListLoading(),
        AvatarListSuccess(avatars),
      ],
    );

    blocTest<AvatarListCubit, AvatarListState>(
      'emits [loading, failure] when the repository call throws',
      setUp: () {
        when(() => repository.getAvatars()).thenThrow(Exception('network down'));
      },
      build: () => AvatarListCubit(getAvatarsUseCase),
      act: (cubit) => cubit.loadAvatars(),
      expect: () => <Object>[
        const AvatarListLoading(),
        isA<AvatarListFailure>()
            .having((s) => s.message, 'message', isNotEmpty),
      ],
    );
  });
}
