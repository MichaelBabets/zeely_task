import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Zeely Task'**
  String get appTitle;

  /// No description provided for @allAvatarsTitle.
  ///
  /// In en, this message translates to:
  /// **'All avatars'**
  String get allAvatarsTitle;

  /// No description provided for @filterGenderLabel.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get filterGenderLabel;

  /// No description provided for @filterAgeLabel.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get filterAgeLabel;

  /// No description provided for @filterPoseLabel.
  ///
  /// In en, this message translates to:
  /// **'Pose'**
  String get filterPoseLabel;

  /// No description provided for @genderMen.
  ///
  /// In en, this message translates to:
  /// **'Men'**
  String get genderMen;

  /// No description provided for @genderWomen.
  ///
  /// In en, this message translates to:
  /// **'Women'**
  String get genderWomen;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @ageGroupYoungAdultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Young adults'**
  String get ageGroupYoungAdultsTitle;

  /// No description provided for @ageGroupYoungAdultsRange.
  ///
  /// In en, this message translates to:
  /// **'18–24'**
  String get ageGroupYoungAdultsRange;

  /// No description provided for @ageGroupAdultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Adults'**
  String get ageGroupAdultsTitle;

  /// No description provided for @ageGroupAdultsRange.
  ///
  /// In en, this message translates to:
  /// **'25–39'**
  String get ageGroupAdultsRange;

  /// No description provided for @ageGroupMiddleAgedAdultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Middle-aged adults'**
  String get ageGroupMiddleAgedAdultsTitle;

  /// No description provided for @ageGroupMiddleAgedAdultsRange.
  ///
  /// In en, this message translates to:
  /// **'40–64'**
  String get ageGroupMiddleAgedAdultsRange;

  /// No description provided for @ageGroupOlderAdultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Older adults'**
  String get ageGroupOlderAdultsTitle;

  /// No description provided for @ageGroupOlderAdultsRange.
  ///
  /// In en, this message translates to:
  /// **'65+'**
  String get ageGroupOlderAdultsRange;

  /// No description provided for @poseStanding.
  ///
  /// In en, this message translates to:
  /// **'Standing'**
  String get poseStanding;

  /// No description provided for @poseSitting.
  ///
  /// In en, this message translates to:
  /// **'Sitting'**
  String get poseSitting;

  /// No description provided for @poseSelfie.
  ///
  /// In en, this message translates to:
  /// **'Selfie'**
  String get poseSelfie;

  /// No description provided for @poseCarSelfie.
  ///
  /// In en, this message translates to:
  /// **'Car selfie'**
  String get poseCarSelfie;

  /// No description provided for @poseWalking.
  ///
  /// In en, this message translates to:
  /// **'Walking'**
  String get poseWalking;

  /// No description provided for @saveButton.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveButton;

  /// No description provided for @clearFiltersButton.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFiltersButton;

  /// No description provided for @resetFiltersTooltip.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get resetFiltersTooltip;

  /// No description provided for @avatarCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{gender} · {age}'**
  String avatarCardSubtitle(String gender, int age);

  /// No description provided for @emptyStateTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing was found using these filters'**
  String get emptyStateTitle;

  /// No description provided for @errorStateTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorStateTitle;

  /// No description provided for @retryButton.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryButton;

  /// No description provided for @backButtonTooltip.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backButtonTooltip;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
