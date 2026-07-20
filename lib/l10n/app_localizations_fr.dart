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

  @override
  String get trainsClosed =>
      'Les trains sont fermés pour le moment et rouvriront à 4h00';

  @override
  String get emergencyTitle => 'Services d\'Urgence';

  @override
  String get emergencySubtitle =>
      'Numéros d\'urgence en Arabie Saoudite et Hajj';

  @override
  String get unifiedEmergency => 'Sécurité & Police (911)';

  @override
  String get redCrescent => 'Ambulance Croissant-Rouge';

  @override
  String get healthMinistry => 'Assistance Ministère Santé';

  @override
  String get hajjMinistry => 'Assistance Ministère Hajj';

  @override
  String get civilDefense => 'Défense Civile (Pompiers)';

  @override
  String get manasikTitle => 'Guide des Rites du Hajj';

  @override
  String activeDay(int day) {
    return 'Actif : Jour $day';
  }

  @override
  String hajjDay(int day) {
    return 'Jour $day';
  }

  @override
  String get testDay => 'Jour Test';

  @override
  String get noRituals =>
      'Aucun rite spécifique aujourd\'hui.\nAppuyez sur le bouton du jour pour un aperçu.';

  @override
  String get viewAll => 'Voir tout';

  @override
  String get checkTransport => 'Vérifier les horaires de transport';

  @override
  String get viewTransportAndSchedule => 'Voir transport & horaires';

  @override
  String dhulHijjah(int day) {
    return '$day Dhul-Hijjah';
  }

  @override
  String get day8Name => 'Jour de Tarwiyah';

  @override
  String get day9Name => 'Jour d\'Arafah';

  @override
  String get day10Name => 'Jour de Nahr (Aïd)';

  @override
  String get day11Name => 'Tashriq Jour 1';

  @override
  String get day12Name => 'Tashriq Jour 2';

  @override
  String get day13Name => 'Tashriq Jour 3';

  @override
  String get directions => 'Directions';

  @override
  String get nextStation => 'Prochaine station';

  @override
  String get lastStation => 'Dernière station (Terminus)';

  @override
  String get routeOverview => 'Aperçu de l\'itinéraire';

  @override
  String get previousStation => 'Station précédente';

  @override
  String get routeTimeline => 'Stations de l\'itinéraire';

  @override
  String get startOfRoute => 'Départ de l\'itinéraire';

  @override
  String get endOfRoute => 'Fin de l\'itinéraire';
}
