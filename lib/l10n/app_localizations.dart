import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_id.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('en'),
    Locale('fr'),
    Locale('id'),
    Locale('tr'),
    Locale('ur'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Hajj Train Navigator'**
  String get appTitle;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for train routes or sites...'**
  String get searchHint;

  /// No description provided for @tapToSpeak.
  ///
  /// In en, this message translates to:
  /// **'Tap to Speak'**
  String get tapToSpeak;

  /// No description provided for @currentTime.
  ///
  /// In en, this message translates to:
  /// **'Current Time'**
  String get currentTime;

  /// No description provided for @currentPrayer.
  ///
  /// In en, this message translates to:
  /// **'Now: {name}'**
  String currentPrayer(String name);

  /// No description provided for @prayerTimes.
  ///
  /// In en, this message translates to:
  /// **'Prayer Times'**
  String get prayerTimes;

  /// No description provided for @nextPrayer.
  ///
  /// In en, this message translates to:
  /// **'Next: {name}'**
  String nextPrayer(String name);

  /// No description provided for @remainingTime.
  ///
  /// In en, this message translates to:
  /// **'Remaining Time'**
  String get remainingTime;

  /// No description provided for @remainingTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'{time} remaining'**
  String remainingTimeLeft(String time);

  /// No description provided for @keySites.
  ///
  /// In en, this message translates to:
  /// **'Mashair Stations'**
  String get keySites;

  /// No description provided for @liveLocation.
  ///
  /// In en, this message translates to:
  /// **'Live Location'**
  String get liveLocation;

  /// No description provided for @currentPosition.
  ///
  /// In en, this message translates to:
  /// **'Current Position'**
  String get currentPosition;

  /// No description provided for @nearestBoarding.
  ///
  /// In en, this message translates to:
  /// **'Nearest Boarding Point'**
  String get nearestBoarding;

  /// No description provided for @destinationDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance to Destination'**
  String get destinationDistance;

  /// No description provided for @upcomingBuses.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Trains'**
  String get upcomingBuses;

  /// No description provided for @walkAway.
  ///
  /// In en, this message translates to:
  /// **'{distance} walk away'**
  String walkAway(String distance);

  /// No description provided for @arrival.
  ///
  /// In en, this message translates to:
  /// **'Arriving at {time}'**
  String arrival(String time);

  /// No description provided for @arafat1.
  ///
  /// In en, this message translates to:
  /// **'Arafat Station 1'**
  String get arafat1;

  /// No description provided for @arafat2.
  ///
  /// In en, this message translates to:
  /// **'Arafat Station 2'**
  String get arafat2;

  /// No description provided for @arafat3.
  ///
  /// In en, this message translates to:
  /// **'Arafat Station 3'**
  String get arafat3;

  /// No description provided for @muzdalifah1.
  ///
  /// In en, this message translates to:
  /// **'Muzdalifah Station 1'**
  String get muzdalifah1;

  /// No description provided for @muzdalifah2.
  ///
  /// In en, this message translates to:
  /// **'Muzdalifah Station 2'**
  String get muzdalifah2;

  /// No description provided for @muzdalifah3.
  ///
  /// In en, this message translates to:
  /// **'Muzdalifah Station 3'**
  String get muzdalifah3;

  /// No description provided for @mina1.
  ///
  /// In en, this message translates to:
  /// **'Mina Station 1'**
  String get mina1;

  /// No description provided for @mina2.
  ///
  /// In en, this message translates to:
  /// **'Mina Station 2'**
  String get mina2;

  /// No description provided for @jamarat.
  ///
  /// In en, this message translates to:
  /// **'Jamarat Station'**
  String get jamarat;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'en',
    'fr',
    'id',
    'tr',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'id':
      return AppLocalizationsId();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
