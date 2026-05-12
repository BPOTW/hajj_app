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
}
