import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:zeely_task/core/theme/app_colors.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/avatar_list_cubit.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/avatar_list_state.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/filter_cubit.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/filter_state.dart';
import 'package:zeely_task/features/avatars/presentation/widgets/avatar_grid.dart';
import 'package:zeely_task/features/avatars/presentation/widgets/collapsing_title_header_delegate.dart';
import 'package:zeely_task/features/avatars/presentation/widgets/empty_filters_view.dart';
import 'package:zeely_task/features/avatars/presentation/widgets/error_view.dart';
import 'package:zeely_task/features/avatars/presentation/widgets/pinned_filter_header_delegate.dart';
import 'package:zeely_task/l10n/gen/app_localizations.dart';

/// Pure presentation for the "All avatars" screen. Reads [AvatarListCubit]
/// and [FilterCubit] from context — has no opinion on how they were built,
/// which is what lets widget tests provide fakes directly around this
/// widget instead of going through `AvatarsPage`.
class AvatarsView extends StatelessWidget {
  const AvatarsView({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return BlocListener<AvatarListCubit, AvatarListState>(
      listener: (BuildContext context, AvatarListState listState) {
        if (listState case AvatarListSuccess(:final avatars)) {
          context.read<FilterCubit>().setAvatars(avatars);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          bottom: false,
          child: CustomScrollView(
            slivers: <Widget>[
              SliverPersistentHeader(
                pinned: true,
                delegate: CollapsingTitleHeaderDelegate(
                  title: l10n.allAvatarsTitle,
                  titleSemanticsLabel: l10n.allAvatarsTitle,
                  leading: IconButton(
                    onPressed: () {},
                    icon: SvgPicture.asset('assets/images/back_arrow.svg', height: 14),
                    tooltip: l10n.backButtonTooltip,
                  ),
                ),
              ),
              const SliverPersistentHeader(
                pinned: true,
                delegate: PinnedFilterHeaderDelegate(),
              ),
              BlocBuilder<AvatarListCubit, AvatarListState>(
                builder: (BuildContext context, AvatarListState listState) {
                  return switch (listState) {
                    AvatarListInitial() ||
                    AvatarListLoading() =>
                      const SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: CircularProgressIndicator(color: AppColors.ink),
                        ),
                      ),
                    AvatarListFailure() => SliverFillRemaining(
                        hasScrollBody: false,
                        child: ErrorView(
                          onRetry: () =>
                              context.read<AvatarListCubit>().loadAvatars(),
                        ),
                      ),
                    AvatarListSuccess() => BlocBuilder<FilterCubit, FilterState>(
                        builder: (BuildContext context, FilterState filterState) {
                          if (filterState.filteredAvatars.isEmpty) {
                            return SliverFillRemaining(
                              hasScrollBody: false,
                              child: EmptyFiltersView(
                                onClearFilters: () =>
                                    context.read<FilterCubit>().reset(),
                              ),
                            );
                          }
                          return AvatarGrid(avatars: filterState.filteredAvatars);
                        },
                      ),
                  };
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
