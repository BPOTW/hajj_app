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

  @override
  String get trainsClosed => 'Trains are closed now and will reopen at 4am';

  @override
  String get emergencyTitle => 'Emergency Assistance';

  @override
  String get emergencySubtitle => 'Quick dial KSA rescue & support services';

  @override
  String get unifiedEmergency => 'Security & Police (911)';

  @override
  String get redCrescent => 'Red Crescent Ambulance';

  @override
  String get healthMinistry => 'Ministry of Health Help';

  @override
  String get hajjMinistry => 'Hajj Ministry Helpline';

  @override
  String get civilDefense => 'Civil Defense (Fire)';

  @override
  String get manasikTitle => 'Hajj Rituals Guide';

  @override
  String activeDay(int day) {
    return 'Active: Day $day';
  }

  @override
  String hajjDay(int day) {
    return 'Day $day';
  }

  @override
  String get testDay => 'Test Day';

  @override
  String get noRituals =>
      'No specific rituals today.\nTap the day button to preview.';

  @override
  String get viewAll => 'View All';

  @override
  String get checkTransport => 'Check transport schedule';

  @override
  String get viewTransportAndSchedule => 'View transport & schedule';

  @override
  String dhulHijjah(int day) {
    return 'Dhul-Hijjah $day';
  }

  @override
  String get day8Name => 'Yawm al-Tarwiyah';

  @override
  String get day9Name => 'Yawm al-Arafah';

  @override
  String get day10Name => 'Yawm al-Nahr (Eid)';

  @override
  String get day11Name => 'Tashriq Day 1';

  @override
  String get day12Name => 'Tashriq Day 2';

  @override
  String get day13Name => 'Tashriq Day 3';

  @override
  String get directions => 'Directions';

  @override
  String get nextStation => 'Next Station';

  @override
  String get lastStation => 'Last Station (Terminus)';

  @override
  String get routeOverview => 'Route Overview';

  @override
  String get previousStation => 'Previous Station';

  @override
  String get routeTimeline => 'Route Stations';

  @override
  String get startOfRoute => 'Start of Route (Origin)';

  @override
  String get endOfRoute => 'End of Route (Terminus)';
}
