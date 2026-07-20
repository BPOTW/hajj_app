// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'حج ٹرین نیویگیٹر';

  @override
  String get searchHint => 'ٹرین کے راستے یا مقامات تلاش کریں...';

  @override
  String get tapToSpeak => 'بولنے کے لیے ٹیپ کریں';

  @override
  String get currentTime => 'موجودہ وقت';

  @override
  String currentPrayer(String name) {
    return 'ابھی: $name';
  }

  @override
  String get prayerTimes => 'نماز کے اوقات';

  @override
  String nextPrayer(String name) {
    return 'اگلی نماز: $name';
  }

  @override
  String get remainingTime => 'باقی وقت';

  @override
  String remainingTimeLeft(String time) {
    return '$time باقی';
  }

  @override
  String get keySites => 'مشاعر اسٹیشنز';

  @override
  String get liveLocation => 'لائیو لوکیشن';

  @override
  String get currentPosition => 'موجودہ مقام';

  @override
  String get nearestBoarding => 'قریب ترین بورڈنگ پوائنٹ';

  @override
  String get destinationDistance => 'منزل تک کا فاصلہ';

  @override
  String get upcomingBuses => 'آنے والی ٹرینیں';

  @override
  String walkAway(String distance) {
    return '$distance کی دوری پر';
  }

  @override
  String arrival(String time) {
    return '$time پر آمد';
  }

  @override
  String get arafat1 => 'عرفات اسٹیشن 1';

  @override
  String get arafat2 => 'عرفات اسٹیشن 2';

  @override
  String get arafat3 => 'عرفات اسٹیشن 3';

  @override
  String get muzdalifah1 => 'مزدلفہ اسٹیشن 1';

  @override
  String get muzdalifah2 => 'مزدلفہ اسٹیشن 2';

  @override
  String get muzdalifah3 => 'مزدلفہ اسٹیشن 3';

  @override
  String get mina1 => 'منیٰ اسٹیشن 1';

  @override
  String get mina2 => 'منیٰ اسٹیشن 2';

  @override
  String get jamarat => 'جمرات اسٹیشن';

  @override
  String get trainsClosed =>
      'ٹرینیں ابھی بند ہیں اور صبح 4 بجے دوبارہ کھلیں گی';

  @override
  String get emergencyTitle => 'ہنگامی خدمات';

  @override
  String get emergencySubtitle => 'سعودی عرب اور حج سے متعلقہ ہنگامی نمبرز';

  @override
  String get unifiedEmergency => 'سیکیورٹی اور پولیس (911)';

  @override
  String get redCrescent => 'ہلالِ احمر ایمبولینس';

  @override
  String get healthMinistry => 'وزارتِ صحت ہیلپ لائن';

  @override
  String get hajjMinistry => 'وزارتِ حج ہیلپ لائن';

  @override
  String get civilDefense => 'سول ڈیفنس (فائر)';

  @override
  String get manasikTitle => 'حج کے مناسک کا گائیڈ';

  @override
  String activeDay(int day) {
    return 'سرگرم: دن $day';
  }

  @override
  String hajjDay(int day) {
    return 'دن $day';
  }

  @override
  String get testDay => 'ٹیسٹ کا دن';

  @override
  String get noRituals =>
      'آج کوئی مخصوص مناسک نہیں ہیں۔\nپیش نظارہ کے لیے دن کے بٹن پر ٹیپ کریں۔';

  @override
  String get viewAll => 'تمام دیکھیں';

  @override
  String get checkTransport => 'ٹرانسپورٹ شیڈول چیک کریں';

  @override
  String get viewTransportAndSchedule => 'ٹرانسپورٹ اور شیڈول دیکھیں';

  @override
  String dhulHijjah(int day) {
    return '$day ذوالحجہ';
  }

  @override
  String get day8Name => 'یوم الترویہ';

  @override
  String get day9Name => 'یوم عرفہ';

  @override
  String get day10Name => 'یوم النحر (عید)';

  @override
  String get day11Name => 'ایام تشریق - دن 1';

  @override
  String get day12Name => 'ایام تشریق - دن 2';

  @override
  String get day13Name => 'ایام تشریق - دن 3';

  @override
  String get directions => 'راستہ دکھائیں';

  @override
  String get nextStation => 'اگلا اسٹیشن';

  @override
  String get lastStation => 'آخری اسٹیشن (ٹرمینل)';

  @override
  String get routeOverview => 'راستے کا جائزہ';

  @override
  String get previousStation => 'پچھلا اسٹیشن';

  @override
  String get routeTimeline => 'راستے کے اسٹیشنز';

  @override
  String get startOfRoute => 'راستے کا آغاز';

  @override
  String get endOfRoute => 'راستے کا اختتام';
}
