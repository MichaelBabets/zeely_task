import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:zeely_task/features/avatars/domain/entities/age_group.dart';
import 'package:zeely_task/features/avatars/domain/entities/gender.dart';
import 'package:zeely_task/features/avatars/domain/entities/pose.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/filter_cubit.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/filter_state.dart';
import 'package:zeely_task/features/avatars/presentation/widgets/filter_bottom_sheet.dart';
import 'package:zeely_task/features/avatars/presentation/widgets/filter_chip_button.dart';
import 'package:zeely_task/features/avatars/presentation/widgets/reset_filters_button.dart';
import 'package:zeely_task/l10n/gen/app_localizations.dart';

class FilterRow extends StatelessWidget {
  const FilterRow({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return BlocBuilder<FilterCubit, FilterState>(
      builder: (BuildContext context, FilterState state) {
        final FilterCubit cubit = context.read<FilterCubit>();
        final filter = state.filter;

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: <Widget>[
              if (filter.isNotEmpty) ...<Widget>[
                ResetFiltersButton(onTap: cubit.reset),
                const SizedBox(width: 8),
              ],
              FilterChipButton(
                label: l10n.filterGenderLabel,
                selectedCount: filter.genders.length,
                onTap: () => _openGenderSheet(context, l10n, filter.genders),
              ),
              const SizedBox(width: 8),
              FilterChipButton(
                label: l10n.filterAgeLabel,
                selectedCount: filter.ageGroups.length,
                onTap: () => _openAgeSheet(context, l10n, filter.ageGroups),
              ),
              const SizedBox(width: 8),
              FilterChipButton(
                label: l10n.filterPoseLabel,
                selectedCount: filter.poses.length,
                onTap: () => _openPoseSheet(context, l10n, filter.poses),
              ),
            ],
          ),
        );
      },
    );
  }

  void _openGenderSheet(
    BuildContext context,
    AppLocalizations l10n,
    Set<Gender> selected,
  ) {
    final FilterCubit cubit = context.read<FilterCubit>();
    showFilterBottomSheet<Gender>(
      context: context,
      title: l10n.filterGenderLabel,
      initiallySelected: selected,
      options: <FilterOption<Gender>>[
        FilterOption<Gender>(value: Gender.male, title: l10n.genderMen),
        FilterOption<Gender>(value: Gender.female, title: l10n.genderWomen),
      ],
      onSave: cubit.applyGenders,
    );
  }

  void _openAgeSheet(
    BuildContext context,
    AppLocalizations l10n,
    Set<AgeGroup> selected,
  ) {
    final FilterCubit cubit = context.read<FilterCubit>();
    showFilterBottomSheet<AgeGroup>(
      context: context,
      title: l10n.filterAgeLabel,
      initiallySelected: selected,
      options: <FilterOption<AgeGroup>>[
        FilterOption<AgeGroup>(
          value: AgeGroup.youngAdults,
          title: l10n.ageGroupYoungAdultsTitle,
          subtitle: l10n.ageGroupYoungAdultsRange,
        ),
        FilterOption<AgeGroup>(
          value: AgeGroup.adults,
          title: l10n.ageGroupAdultsTitle,
          subtitle: l10n.ageGroupAdultsRange,
        ),
        FilterOption<AgeGroup>(
          value: AgeGroup.middleAgedAdults,
          title: l10n.ageGroupMiddleAgedAdultsTitle,
          subtitle: l10n.ageGroupMiddleAgedAdultsRange,
        ),
        FilterOption<AgeGroup>(
          value: AgeGroup.olderAdults,
          title: l10n.ageGroupOlderAdultsTitle,
          subtitle: l10n.ageGroupOlderAdultsRange,
        ),
      ],
      onSave: cubit.applyAgeGroups,
    );
  }

  void _openPoseSheet(
    BuildContext context,
    AppLocalizations l10n,
    Set<Pose> selected,
  ) {
    final FilterCubit cubit = context.read<FilterCubit>();
    showFilterBottomSheet<Pose>(
      context: context,
      title: l10n.filterPoseLabel,
      initiallySelected: selected,
      options: <FilterOption<Pose>>[
        FilterOption<Pose>(value: Pose.standing, title: l10n.poseStanding),
        FilterOption<Pose>(value: Pose.sitting, title: l10n.poseSitting),
        FilterOption<Pose>(value: Pose.selfie, title: l10n.poseSelfie),
        FilterOption<Pose>(value: Pose.carSelfie, title: l10n.poseCarSelfie),
        FilterOption<Pose>(value: Pose.walking, title: l10n.poseWalking),
      ],
      onSave: cubit.applyPoses,
    );
  }
}
