import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:zeely_task/features/avatars/domain/entities/age_group.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar_filter.dart';
import 'package:zeely_task/features/avatars/domain/entities/gender.dart';
import 'package:zeely_task/features/avatars/domain/entities/pose.dart';
import 'package:zeely_task/features/avatars/domain/usecases/filter_avatars_use_case.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/filter_state.dart';

/// Owns both the user's filter selection and the filtered result. Receives
/// the loaded list from outside (the list-loading cubit doesn't know this
/// one exists) via [setAvatars], and re-runs [FilterAvatarsUseCase] any
/// time either the list or the selection changes.
class FilterCubit extends Cubit<FilterState> {
  FilterCubit(this._filterAvatars) : super(const FilterState());

  final FilterAvatarsUseCase _filterAvatars;

  void setAvatars(List<Avatar> avatars) {
    emit(state.copyWith(
      avatars: avatars,
      filteredAvatars: _filterAvatars(avatars, state.filter),
    ));
  }

  void applyGenders(Set<Gender> genders) {
    _applyFilter(state.filter.copyWith(genders: genders));
  }

  void applyAgeGroups(Set<AgeGroup> ageGroups) {
    _applyFilter(state.filter.copyWith(ageGroups: ageGroups));
  }

  void applyPoses(Set<Pose> poses) {
    _applyFilter(state.filter.copyWith(poses: poses));
  }

  void reset() => _applyFilter(AvatarFilter.none);

  void _applyFilter(AvatarFilter filter) {
    emit(state.copyWith(
      filter: filter,
      filteredAvatars: _filterAvatars(state.avatars, filter),
    ));
  }
}
