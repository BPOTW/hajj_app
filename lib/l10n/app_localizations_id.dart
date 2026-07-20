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

  @override
  String get trainsClosed =>
      'Kereta sekarang tutup dan akan buka kembali jam 4 pagi';

  @override
  String get emergencyTitle => 'Layanan Darurat';

  @override
  String get emergencySubtitle => 'Nomor darurat di Arab Saudi & bantuan Haji';

  @override
  String get unifiedEmergency => 'Keamanan & Polisi (911)';

  @override
  String get redCrescent => 'Ambulans Bulan Sabit Merah';

  @override
  String get healthMinistry => 'Layanan Kementerian Kesehatan';

  @override
  String get hajjMinistry => 'Layanan Kementerian Haji';

  @override
  String get civilDefense => 'Pemadam Kebakaran (998)';

  @override
  String get manasikTitle => 'Panduan Manasik Haji';

  @override
  String activeDay(int day) {
    return 'Aktif: Hari $day';
  }

  @override
  String hajjDay(int day) {
    return 'Hari $day';
  }

  @override
  String get testDay => 'Uji Hari';

  @override
  String get noRituals =>
      'Tidak ada manasik khusus hari ini.\nKetuk tombol hari untuk pratinjau.';

  @override
  String get viewAll => 'Lihat Semua';

  @override
  String get checkTransport => 'Cek jadwal transportasi';

  @override
  String get viewTransportAndSchedule => 'Lihat transportasi & jadwal';

  @override
  String dhulHijjah(int day) {
    return '$day Dzulhijjah';
  }

  @override
  String get day8Name => 'Hari Tarwiyah';

  @override
  String get day9Name => 'Hari Arafah';

  @override
  String get day10Name => 'Hari Nahr (Idul Adha)';

  @override
  String get day11Name => 'Hari Tasyrik ke-1';

  @override
  String get day12Name => 'Hari Tasyrik ke-2';

  @override
  String get day13Name => 'Hari Tasyrik ke-3';

  @override
  String get directions => 'Petunjuk Arah';

  @override
  String get nextStation => 'Stasiun Berikutnya';

  @override
  String get lastStation => 'Stasiun Terakhir (Terminus)';

  @override
  String get routeOverview => 'Tinjauan Rute';

  @override
  String get previousStation => 'Stasiun Sebelumnya';

  @override
  String get routeTimeline => 'Stasiun Rute';

  @override
  String get startOfRoute => 'Awal Rute';

  @override
  String get endOfRoute => 'Akhir Rute';
}
