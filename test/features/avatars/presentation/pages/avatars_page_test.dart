import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:zeely_task/core/theme/app_theme.dart';
import 'package:zeely_task/features/avatars/domain/entities/avatar.dart';
import 'package:zeely_task/features/avatars/domain/entities/gender.dart';
import 'package:zeely_task/features/avatars/domain/entities/pose.dart';
import 'package:zeely_task/features/avatars/domain/repositories/avatar_repository.dart';
import 'package:zeely_task/features/avatars/domain/usecases/filter_avatars_use_case.dart';
import 'package:zeely_task/features/avatars/domain/usecases/get_avatars_use_case.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/avatar_list_cubit.dart';
import 'package:zeely_task/features/avatars/presentation/cubit/filter_cubit.dart';
import 'package:zeely_task/features/avatars/presentation/pages/avatars_view.dart';
import 'package:zeely_task/features/avatars/presentation/widgets/reset_filters_button.dart';
import 'package:zeely_task/l10n/gen/app_localizations.dart';

class _MockAvatarRepository extends Mock implements AvatarRepository {}

final List<Avatar> _testAvatars = <Avatar>[
  const Avatar(id: 'a1', name: 'Jennifer', gender: Gender.female, age: 21, pose: Pose.selfie, imagePath: 'assets/images/11.png'),
  const Avatar(id: 'a2', name: 'Tim', gender: Gender.male, age: 29, pose: Pose.standing, imagePath: 'assets/images/33.png'),
  const Avatar(id: 'a3', name: 'Lucas', gender: Gender.male, age: 65, pose: Pose.walking, imagePath: 'assets/images/22.png'),
];

Widget _buildTestApp(AvatarRepository repository) {
  return RepositoryProvider<AvatarRepository>.value(
    value: repository,
    child: Builder(
      builder: (context) {
        return MaterialApp(
          theme: AppTheme.light(),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MultiBlocProvider(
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
      },
    ),
  );
}

void main() {
  late _MockAvatarRepository repository;

  setUp(() {
    repository = _MockAvatarRepository();
    when(() => repository.getAvatars()).thenAnswer((_) async => _testAvatars);
  });

  testWidgets('shows a loading indicator before avatars arrive', (tester) async {
    await tester.pumpWidget(_buildTestApp(repository));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpAndSettle();
  });

  testWidgets('renders every avatar once loaded, with no reset button', (tester) async {
    await tester.pumpWidget(_buildTestApp(repository));
    await tester.pumpAndSettle();

    expect(find.text('Jennifer'), findsOneWidget);
    expect(find.text('Tim'), findsOneWidget);
    expect(find.text('Lucas'), findsOneWidget);
    expect(find.text('Female · 21'), findsOneWidget);
    expect(find.byType(ResetFiltersButton), findsNothing);
  });

  testWidgets('selecting Men in the Gender sheet filters the grid and shows a count badge', (tester) async {
    await tester.pumpWidget(_buildTestApp(repository));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Gender'));
    await tester.pumpAndSettle();

    expect(find.text('Men'), findsOneWidget);
    expect(find.text('Women'), findsOneWidget);

    await tester.tap(find.text('Men'));
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Jennifer'), findsNothing);
    expect(find.text('Tim'), findsOneWidget);
    expect(find.text('Lucas'), findsOneWidget);
    expect(find.text('1'), findsOneWidget); // count badge on the Gender chip
    expect(find.byType(ResetFiltersButton), findsOneWidget); // reset button appears
  });

  testWidgets('the [X] reset button clears every active filter', (tester) async {
    await tester.pumpWidget(_buildTestApp(repository));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Gender'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Men'));
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Jennifer'), findsNothing);

    await tester.tap(find.byType(ResetFiltersButton));
    await tester.pumpAndSettle();

    expect(find.text('Jennifer'), findsOneWidget);
    expect(find.text('Tim'), findsOneWidget);
    expect(find.text('Lucas'), findsOneWidget);
    expect(find.byType(ResetFiltersButton), findsNothing);
  });

  testWidgets('a filter combination with no matches shows the empty state', (tester) async {
    await tester.pumpWidget(_buildTestApp(repository));
    await tester.pumpAndSettle();

    // No male avatar in the fixture has the "selfie" pose.
    await tester.tap(find.text('Gender'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Men'));
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pose'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Selfie'));
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Nothing was found using these filters'), findsOneWidget);
    expect(find.text('Jennifer'), findsNothing);
    expect(find.text('Tim'), findsNothing);

    await tester.tap(find.text('Clear filters'));
    await tester.pumpAndSettle();

    expect(find.text('Nothing was found using these filters'), findsNothing);
    expect(find.text('Jennifer'), findsOneWidget);
    expect(find.byType(ResetFiltersButton), findsNothing);
  });

  testWidgets('shows a retry button when loading avatars fails', (tester) async {
    when(() => repository.getAvatars()).thenThrow(Exception('network down'));

    await tester.pumpWidget(_buildTestApp(repository));
    await tester.pumpAndSettle();

    expect(find.text('Something went wrong'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });
}
