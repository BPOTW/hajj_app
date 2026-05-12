// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Navigateur de Train du Hajj';

  @override
  String get searchHint =>
      'Rechercher des itinéraires de train ou des sites...';

  @override
  String get tapToSpeak => 'Appuyez pour parler';

  @override
  String get currentTime => 'Heure actuelle';

  @override
  String currentPrayer(String name) {
    return 'Maintenant: $name';
  }

  @override
  String get prayerTimes => 'Heures de prière';

  @override
  String nextPrayer(String name) {
    return 'Suivante: $name';
  }

  @override
  String get remainingTime => 'Temps restant';

  @override
  String remainingTimeLeft(String time) {
    return '$time restant';
  }

  @override
  String get keySites => 'Stations Mashair';

  @override
  String get liveLocation => 'Localisation en direct';

  @override
  String get currentPosition => 'Position actuelle';

  @override
  String get nearestBoarding => 'Point d\'embarquement le plus proche';

  @override
  String get destinationDistance => 'Distance à destination';

  @override
  String get upcomingBuses => 'Trains à venir';

  @override
  String walkAway(String distance) {
    return 'À $distance à pied';
  }

  @override
  String arrival(String time) {
    return 'Arrivée à $time';
  }

  @override
  String get arafat1 => 'Station Arafat 1';

  @override
  String get arafat2 => 'Station Arafat 2';

  @override
  String get arafat3 => 'Station Arafat 3';

  @override
  String get muzdalifah1 => 'Station Muzdalifah 1';

  @override
  String get muzdalifah2 => 'Station Muzdalifah 2';

  @override
  String get muzdalifah3 => 'Station Muzdalifah 3';

  @override
  String get mina1 => 'Station Mina 1';

  @override
  String get mina2 => 'Station Mina 2';

  @override
  String get jamarat => 'Station Jamarat';
}
