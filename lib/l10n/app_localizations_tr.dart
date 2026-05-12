// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Hac Tren Navigatörü';

  @override
  String get searchHint => 'Tren rotalarını veya yerleri arayın...';

  @override
  String get tapToSpeak => 'Konuşmak için Dokun';

  @override
  String get currentTime => 'Şu Anki Saat';

  @override
  String currentPrayer(String name) {
    return 'Şimdi: $name';
  }

  @override
  String get prayerTimes => 'Namaz Vakitleri';

  @override
  String nextPrayer(String name) {
    return 'Sonraki: $name';
  }

  @override
  String get remainingTime => 'Kalan Süre';

  @override
  String remainingTimeLeft(String time) {
    return '$time kaldı';
  }

  @override
  String get keySites => 'Meşair İstasyonları';

  @override
  String get liveLocation => 'Canlı Konum';

  @override
  String get currentPosition => 'Şu Anki Konum';

  @override
  String get nearestBoarding => 'En Yakın Biniş Noktası';

  @override
  String get destinationDistance => 'Hedefe Mesafe';

  @override
  String get upcomingBuses => 'Gelecek Trenler';

  @override
  String walkAway(String distance) {
    return '$distance yürüme mesafesi';
  }

  @override
  String arrival(String time) {
    return '$time saatinde varış';
  }

  @override
  String get arafat1 => 'Arafat İstasyonu 1';

  @override
  String get arafat2 => 'Arafat İstasyonu 2';

  @override
  String get arafat3 => 'Arafat İstasyonu 3';

  @override
  String get muzdalifah1 => 'Müzdelife İstasyonu 1';

  @override
  String get muzdalifah2 => 'Müzdelife İstasyonu 2';

  @override
  String get muzdalifah3 => 'Müzdelife İstasyonu 3';

  @override
  String get mina1 => 'Mina İstasyonu 1';

  @override
  String get mina2 => 'Mina İstasyonu 2';

  @override
  String get jamarat => 'Cemerat İstasyonu';
}
