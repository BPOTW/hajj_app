// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Hajj Train Navigator';

  @override
  String get searchHint => 'Search for train routes or sites...';

  @override
  String get tapToSpeak => 'Tap to Speak';

  @override
  String get currentTime => 'Current Time';

  @override
  String currentPrayer(String name) {
    return 'Now: $name';
  }

  @override
  String get prayerTimes => 'Prayer Times';

  @override
  String nextPrayer(String name) {
    return 'Next: $name';
  }

  @override
  String get remainingTime => 'Remaining Time';

  @override
  String remainingTimeLeft(String time) {
    return '$time remaining';
  }

  @override
  String get keySites => 'Mashair Stations';

  @override
  String get liveLocation => 'Live Location';

  @override
  String get currentPosition => 'Current Position';

  @override
  String get nearestBoarding => 'Nearest Boarding Point';

  @override
  String get destinationDistance => 'Distance to Destination';

  @override
  String get upcomingBuses => 'Upcoming Trains';

  @override
  String walkAway(String distance) {
    return '$distance walk away';
  }

  @override
  String arrival(String time) {
    return 'Arriving at $time';
  }

  @override
  String get arafat1 => 'Arafat Station 1';

  @override
  String get arafat2 => 'Arafat Station 2';

  @override
  String get arafat3 => 'Arafat Station 3';

  @override
  String get muzdalifah1 => 'Muzdalifah Station 1';

  @override
  String get muzdalifah2 => 'Muzdalifah Station 2';

  @override
  String get muzdalifah3 => 'Muzdalifah Station 3';

  @override
  String get mina1 => 'Mina Station 1';

  @override
  String get mina2 => 'Mina Station 2';

  @override
  String get jamarat => 'Jamarat Station';
}
