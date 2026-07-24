import 'package:equatable/equatable.dart';

import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';

sealed class AvatarListState extends Equatable {
  const AvatarListState();

  @override
  List<Object?> get props => <Object?>[];
}

class AvatarListInitial extends AvatarListState {
  const AvatarListInitial();
}

class AvatarListLoading extends AvatarListState {
  const AvatarListLoading();
}

class AvatarListSuccess extends AvatarListState {
  const AvatarListSuccess(this.avatars);

  final List<Avatar> avatars;

  @override
  List<Object?> get props => <Object?>[avatars];
}

class AvatarListFailure extends AvatarListState {
  const AvatarListFailure(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
