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
}
