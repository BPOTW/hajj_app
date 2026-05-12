// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Navigasi Kereta Haji';

  @override
  String get searchHint => 'Cari rute kereta atau situs...';

  @override
  String get tapToSpeak => 'Ketuk untuk Bicara';

  @override
  String get currentTime => 'Waktu Sekarang';

  @override
  String currentPrayer(String name) {
    return 'Sekarang: $name';
  }

  @override
  String get prayerTimes => 'Waktu Salat';

  @override
  String nextPrayer(String name) {
    return 'Selanjutnya: $name';
  }

  @override
  String get remainingTime => 'Sisa Waktu';

  @override
  String remainingTimeLeft(String time) {
    return 'Sisa $time';
  }

  @override
  String get keySites => 'Stasiun Masyair';

  @override
  String get liveLocation => 'Lokasi Langsung';

  @override
  String get currentPosition => 'Posisi Sekarang';

  @override
  String get nearestBoarding => 'Titik Keberangkatan Terdekat';

  @override
  String get destinationDistance => 'Jarak ke Tujuan';

  @override
  String get upcomingBuses => 'Kereta Mendatang';

  @override
  String walkAway(String distance) {
    return '$distance jalan kaki';
  }

  @override
  String arrival(String time) {
    return 'Tiba pukul $time';
  }

  @override
  String get arafat1 => 'Stasiun Arafah 1';

  @override
  String get arafat2 => 'Stasiun Arafah 2';

  @override
  String get arafat3 => 'Stasiun Arafah 3';

  @override
  String get muzdalifah1 => 'Stasiun Muzdalifah 1';

  @override
  String get muzdalifah2 => 'Stasiun Muzdalifah 2';

  @override
  String get muzdalifah3 => 'Stasiun Muzdalifah 3';

  @override
  String get mina1 => 'Stasiun Mina 1';

  @override
  String get mina2 => 'Stasiun Mina 2';

  @override
  String get jamarat => 'Stasiun Jamarat';
}
