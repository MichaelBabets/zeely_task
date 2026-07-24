import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:zeely_task/features/avatars/domain/usecases/get_avatars_use_case.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/avatar_list_state.dart';

/// Loads the avatar list from the repository (via [GetAvatarsUseCase]).
/// Owns only the async loading lifecycle — it knows nothing about filters.
class AvatarListCubit extends Cubit<AvatarListState> {
  AvatarListCubit(this._getAvatarsUseCase) : super(const AvatarListInitial());

  final GetAvatarsUseCase _getAvatarsUseCase;

  Future<void> loadAvatars() async {
    emit(const AvatarListLoading());
    try {
      final avatars = await _getAvatarsUseCase();
      emit(AvatarListSuccess(avatars));
    } catch (error) {
      emit(AvatarListFailure(error.toString()));
    }
  }
}
