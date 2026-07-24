// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Zeely Task';

  @override
  String get allAvatarsTitle => 'All avatars';

  @override
  String get filterGenderLabel => 'Gender';

  @override
  String get filterAgeLabel => 'Age';

  @override
  String get filterPoseLabel => 'Pose';

  @override
  String get genderMen => 'Men';

  @override
  String get genderWomen => 'Women';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get ageGroupYoungAdultsTitle => 'Young adults';

  @override
  String get ageGroupYoungAdultsRange => '18–24';

  @override
  String get ageGroupAdultsTitle => 'Adults';

  @override
  String get ageGroupAdultsRange => '25–39';

  @override
  String get ageGroupMiddleAgedAdultsTitle => 'Middle-aged adults';

  @override
  String get ageGroupMiddleAgedAdultsRange => '40–64';

  @override
  String get ageGroupOlderAdultsTitle => 'Older adults';

  @override
  String get ageGroupOlderAdultsRange => '65+';

  @override
  String get poseStanding => 'Standing';

  @override
  String get poseSitting => 'Sitting';

  @override
  String get poseSelfie => 'Selfie';

  @override
  String get poseCarSelfie => 'Car selfie';

  @override
  String get poseWalking => 'Walking';

  @override
  String get saveButton => 'Save';

  @override
  String get clearFiltersButton => 'Clear filters';

  @override
  String get resetFiltersTooltip => 'Reset filters';

  @override
  String avatarCardSubtitle(String gender, int age) {
    return '$gender · $age';
  }

  @override
  String get emptyStateTitle => 'Nothing was found using these filters';

  @override
  String get errorStateTitle => 'Something went wrong';

  @override
  String get retryButton => 'Retry';

  @override
  String get backButtonTooltip => 'Back';
}
