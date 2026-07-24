import 'package:equatable/equatable.dart';

import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar_filter.dart';

class FilterState extends Equatable {
  const FilterState({
    this.filter = AvatarFilter.none,
    this.avatars = const <Avatar>[],
    this.filteredAvatars = const <Avatar>[],
  });

  final AvatarFilter filter;

  /// Last list handed over by the list-loading cubit, kept so the filter
  /// can be re-applied whenever the selection changes without asking for
  /// the list again.
  final List<Avatar> avatars;

  final List<Avatar> filteredAvatars;

  FilterState copyWith({
    AvatarFilter? filter,
    List<Avatar>? avatars,
    List<Avatar>? filteredAvatars,
  }) {
    return FilterState(
      filter: filter ?? this.filter,
      avatars: avatars ?? this.avatars,
      filteredAvatars: filteredAvatars ?? this.filteredAvatars,
    );
  }

  @override
  List<Object?> get props => <Object?>[filter, avatars, filteredAvatars];
}
