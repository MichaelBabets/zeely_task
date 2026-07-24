import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:zeely_task/features/avatars/data/datasources/avatar_local_data_source.dart';
import 'package:zeely_task/features/avatars/data/mappers/avatar_mapper.dart';
import 'package:zeely_task/features/avatars/data/repositories/avatar_repository_impl.dart';
import 'package:zeely_task/features/avatars/domain/repositories/avatar_repository.dart';
import 'package:zeely_task/features/avatars/domain/usecases/filter_avatars_use_case.dart';
import 'package:zeely_task/features/avatars/domain/usecases/get_avatars_use_case.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/avatar_list_cubit.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/filter_cubit.dart';
import 'package:zeely_task/features/avatars/presentation/pages/avatars_view.dart';

/// Route entry point for the avatars feature. Creates the repository and
/// cubits it needs and hands off to [AvatarsView] for presentation.
class AvatarsPage extends StatelessWidget {
  const AvatarsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<AvatarRepository>(
      create: (_) => const AvatarRepositoryImpl(
        MockAvatarLocalDataSource(),
        AvatarMapper(),
      ),
      child: MultiBlocProvider(
        providers: [
          BlocProvider<AvatarListCubit>(
            create: (context) => AvatarListCubit(
              GetAvatarsUseCase(context.read<AvatarRepository>()),
            )..loadAvatars(),
          ),
          BlocProvider<FilterCubit>(
            create: (_) => FilterCubit(const FilterAvatarsUseCase()),
          ),
        ],
        child: const AvatarsView(),
      ),
    );
  }
}
