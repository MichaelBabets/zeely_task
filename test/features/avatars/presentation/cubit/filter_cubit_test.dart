import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zeely_task/features/avatars/domain/entities/age_group.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar_filter.dart';
import 'package:zeely_task/features/avatars/domain/entities/gender.dart';
import 'package:zeely_task/features/avatars/domain/entities/pose.dart';
import 'package:zeely_task/features/avatars/domain/usecases/filter_avatars_use_case.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/filter_cubit.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/filter_state.dart';

void main() {
  const useCase = FilterAvatarsUseCase();

  final avatars = <Avatar>[
    const Avatar(id: 'a1', name: 'Jennifer', gender: Gender.female, age: 21, pose: Pose.selfie, imagePath: 'a1.png'),
    const Avatar(id: 'a2', name: 'Tim', gender: Gender.male, age: 29, pose: Pose.standing, imagePath: 'a2.png'),
  ];

  test('initial state has no active filters and no avatars', () {
    expect(FilterCubit(useCase).state, const FilterState());
  });

  blocTest<FilterCubit, FilterState>(
    'setAvatars stores the list and filters it against the current selection',
    build: () => FilterCubit(useCase),
    act: (cubit) => cubit.setAvatars(avatars),
    expect: () => <FilterState>[
      FilterState(avatars: avatars, filteredAvatars: avatars),
    ],
  );

  blocTest<FilterCubit, FilterState>(
    'applyGenders updates only the genders category and re-filters',
    build: () => FilterCubit(useCase),
    seed: () => FilterState(avatars: avatars, filteredAvatars: avatars),
    act: (cubit) => cubit.applyGenders({Gender.male}),
    expect: () => <FilterState>[
      FilterState(
        filter: const AvatarFilter(genders: {Gender.male}),
        avatars: avatars,
        filteredAvatars: [avatars[1]],
      ),
    ],
  );

  blocTest<FilterCubit, FilterState>(
    'applyAgeGroups updates only the ageGroups category',
    build: () => FilterCubit(useCase),
    act: (cubit) => cubit.applyAgeGroups({AgeGroup.adults}),
    expect: () => <FilterState>[
      const FilterState(filter: AvatarFilter(ageGroups: {AgeGroup.adults})),
    ],
  );

  blocTest<FilterCubit, FilterState>(
    'applyPoses updates only the poses category',
    build: () => FilterCubit(useCase),
    act: (cubit) => cubit.applyPoses({Pose.sitting}),
    expect: () => <FilterState>[
      const FilterState(filter: AvatarFilter(poses: {Pose.sitting})),
    ],
  );

  blocTest<FilterCubit, FilterState>(
    'selections from different categories accumulate independently',
    build: () => FilterCubit(useCase),
    act: (cubit) {
      cubit.applyGenders({Gender.male});
      cubit.applyPoses({Pose.walking});
    },
    expect: () => <FilterState>[
      const FilterState(filter: AvatarFilter(genders: {Gender.male})),
      const FilterState(
        filter: AvatarFilter(genders: {Gender.male}, poses: {Pose.walking}),
      ),
    ],
  );

  blocTest<FilterCubit, FilterState>(
    'reset clears every category back to empty and re-filters',
    build: () => FilterCubit(useCase),
    seed: () => FilterState(
      filter: const AvatarFilter(genders: {Gender.male}),
      avatars: avatars,
      filteredAvatars: [avatars[1]],
    ),
    act: (cubit) => cubit.reset(),
    expect: () => <FilterState>[FilterState(avatars: avatars, filteredAvatars: avatars)],
  );
}
