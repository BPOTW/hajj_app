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

  @override
  String get trainsClosed =>
      'Trenler şu anda kapalı ve sabah saat 4\'te tekrar açılacak';

  @override
  String get emergencyTitle => 'Acil Servisler';

  @override
  String get emergencySubtitle =>
      'Suudi Arabistan ve Hac acil durum numaraları';

  @override
  String get unifiedEmergency => 'Güvenlik & Polis (911)';

  @override
  String get redCrescent => 'Kızılay Ambulans';

  @override
  String get healthMinistry => 'Sağlık Bakanlığı Hattı';

  @override
  String get hajjMinistry => 'Hac Bakanlığı Destek';

  @override
  String get civilDefense => 'Sivil Savunma (İtfaiye)';

  @override
  String get manasikTitle => 'Hac İbadetleri Rehberi';

  @override
  String activeDay(int day) {
    return 'Aktif: $day. Gün';
  }

  @override
  String hajjDay(int day) {
    return '$day. Gün';
  }

  @override
  String get testDay => 'Test Günü';

  @override
  String get noRituals =>
      'Bugün özel bir ibadet bulunmuyor.\nÖnizleme için gün düğmesine dokunun.';

  @override
  String get viewAll => 'Tümünü Gör';

  @override
  String get checkTransport => 'Ulaşım saatlerini kontrol et';

  @override
  String get viewTransportAndSchedule => 'Ulaşım ve tarifeyi görüntüle';

  @override
  String dhulHijjah(int day) {
    return '$day Zilhicce';
  }

  @override
  String get day8Name => 'Terviye Günü';

  @override
  String get day9Name => 'Arefe Günü';

  @override
  String get day10Name => 'Nahr Günü (Bayram)';

  @override
  String get day11Name => 'Teşrik 1. Gün';

  @override
  String get day12Name => 'Teşrik 2. Gün';

  @override
  String get day13Name => 'Teşrik 3. Gün';

  @override
  String get directions => 'Yol Tarifi';

  @override
  String get nextStation => 'Sonraki İstasyon';

  @override
  String get lastStation => 'Son İstasyon (Terminal)';

  @override
  String get routeOverview => 'Güzergah Genel Bakışı';

  @override
  String get previousStation => 'Önceki İstasyon';

  @override
  String get routeTimeline => 'Güzergah İstasyonları';

  @override
  String get startOfRoute => 'Güzergah Başlangıcı';

  @override
  String get endOfRoute => 'Güzergah Sonu';
}
