// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'হজ ট্রেন নেভিগেটর';

  @override
  String get searchHint => 'ট্রেন রুট বা সাইট খুঁজুন...';

  @override
  String get tapToSpeak => 'কথা বলতে ট্যাপ করুন';

  @override
  String get currentTime => 'বর্তমান সময়';

  @override
  String currentPrayer(String name) {
    return 'এখন: $name';
  }

  @override
  String get prayerTimes => 'নামাজের সময়';

  @override
  String nextPrayer(String name) {
    return 'পরবর্তী: $name';
  }

  @override
  String get remainingTime => 'অবশিষ্ট সময়';

  @override
  String remainingTimeLeft(String time) {
    return '$time বাকি';
  }

  @override
  String get keySites => 'মাশায়ের স্টেশন';

  @override
  String get liveLocation => 'লাইভ অবস্থান';

  @override
  String get currentPosition => 'বর্তমান অবস্থান';

  @override
  String get nearestBoarding => 'নিকটতম বোর্ডিং পয়েন্ট';

  @override
  String get destinationDistance => 'গন্তব্যের দূরত্ব';

  @override
  String get upcomingBuses => 'আসন্ন ট্রেন';

  @override
  String walkAway(String distance) {
    return '$distance হাঁটার পথ';
  }

  @override
  String arrival(String time) {
    return '$time এ পৌঁছাবে';
  }

  @override
  String get arafat1 => 'আরাফাত স্টেশন ১';

  @override
  String get arafat2 => 'আরাফাত স্টেশন ২';

  @override
  String get arafat3 => 'আরাফাত স্টেশন ৩';

  @override
  String get muzdalifah1 => 'মুজদালিফা স্টেশন ১';

  @override
  String get muzdalifah2 => 'মুজদালিফা স্টেশন ২';

  @override
  String get muzdalifah3 => 'মুজদালিফা স্টেশন ৩';

  @override
  String get mina1 => 'মিনা স্টেশন ১';

  @override
  String get mina2 => 'মিনা স্টেশন ২';

  @override
  String get jamarat => 'জামারাত স্টেশন';
}
