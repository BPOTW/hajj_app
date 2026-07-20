// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'ملاح قطار الحج';

  @override
  String get searchHint => 'ابحث عن مسارات القطارات أو المواقع...';

  @override
  String get tapToSpeak => 'اضغط للتحدث';

  @override
  String get currentTime => 'الوقت الحالي';

  @override
  String currentPrayer(String name) {
    return 'الآن: $name';
  }

  @override
  String get prayerTimes => 'أوقات الصلاة';

  @override
  String nextPrayer(String name) {
    return 'التالي: $name';
  }

  @override
  String get remainingTime => 'الوقت المتبقي';

  @override
  String remainingTimeLeft(String time) {
    return '$time متبقي';
  }

  @override
  String get keySites => 'محطات المشاعر';

  @override
  String get liveLocation => 'الموقع المباشر';

  @override
  String get currentPosition => 'الموقع الحالي';

  @override
  String get nearestBoarding => 'أقرب نقطة صعود';

  @override
  String get destinationDistance => 'المسافة إلى الوجهة';

  @override
  String get upcomingBuses => 'القطارات القادمة';

  @override
  String walkAway(String distance) {
    return '$distance مشياً';
  }

  @override
  String arrival(String time) {
    return 'الوصول في $time';
  }

  @override
  String get arafat1 => 'محطة عرفات 1';

  @override
  String get arafat2 => 'محطة عرفات 2';

  @override
  String get arafat3 => 'محطة عرفات 3';

  @override
  String get muzdalifah1 => 'محطة مزدلفة 1';

  @override
  String get muzdalifah2 => 'محطة مزدلفة 2';

  @override
  String get muzdalifah3 => 'محطة مزدلفة 3';

  @override
  String get mina1 => 'محطة منى 1';

  @override
  String get mina2 => 'محطة منى 2';

  @override
  String get jamarat => 'محطة الجمرات';

  @override
  String get trainsClosed =>
      'القطارات مغلقة الآن وستفتح مجدداً في الساعة 4 صباحاً';

  @override
  String get emergencyTitle => 'خدمات الطوارئ';

  @override
  String get emergencySubtitle => 'أرقام الطوارئ والدعم في السعودية والحج';

  @override
  String get unifiedEmergency => 'الأمن والشرطة (911)';

  @override
  String get redCrescent => 'الهلال الأحمر الإسعاف';

  @override
  String get healthMinistry => 'وزارة الصحة (937)';

  @override
  String get hajjMinistry => 'وزارة الحج والعمرة';

  @override
  String get civilDefense => 'الدفاع المدني (الحريق)';

  @override
  String get manasikTitle => 'دليل مناسك الحج';

  @override
  String activeDay(int day) {
    return 'نشط: اليوم $day';
  }

  @override
  String hajjDay(int day) {
    return 'اليوم $day';
  }

  @override
  String get testDay => 'تجربة يوم';

  @override
  String get noRituals =>
      'لا توجد مناسك محددة اليوم.\nاضغط على زر اليوم للمعاينة.';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get checkTransport => 'التحقق من جدول النقل';

  @override
  String get viewTransportAndSchedule => 'عرض النقل والجدول';

  @override
  String dhulHijjah(int day) {
    return '$day ذو الحجة';
  }

  @override
  String get day8Name => 'يوم التروية';

  @override
  String get day9Name => 'يوم عرفة';

  @override
  String get day10Name => 'يوم النحر (عيد الأضحى)';

  @override
  String get day11Name => 'يوم التشريق الأول';

  @override
  String get day12Name => 'يوم التشريق الثاني';

  @override
  String get day13Name => 'يوم التشريق الثالث';

  @override
  String get directions => 'الاتجاهات';

  @override
  String get nextStation => 'المحطة التالية';

  @override
  String get lastStation => 'المحطة الأخيرة (النهاية)';

  @override
  String get routeOverview => 'نظرة عامة على المسار';

  @override
  String get previousStation => 'المحطة السابقة';

  @override
  String get routeTimeline => 'محطات المسار';

  @override
  String get startOfRoute => 'بداية المسار (نقطة الانطلاق)';

  @override
  String get endOfRoute => 'نهاية المسار (المحطة الأخيرة)';
}
