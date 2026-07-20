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

  @override
  String get trainsClosed =>
      'ট্রেনগুলি এখন বন্ধ আছে এবং ভোর ৪ টায় আবার চালু হবে';

  @override
  String get emergencyTitle => 'জরুরি সেবা';

  @override
  String get emergencySubtitle => 'সৌদি আরব এবং হজ সংক্রান্ত জরুরি নম্বর';

  @override
  String get unifiedEmergency => 'নিরাপত্তা ও পুলিশ (৯১১)';

  @override
  String get redCrescent => 'রেড ক্রিসেন্ট অ্যাম্বুলেন্স';

  @override
  String get healthMinistry => 'স্বাস্থ্য মন্ত্রণালয় হেল্পলাইন';

  @override
  String get hajjMinistry => 'হজ মন্ত্রণালয় হেল্পলাইন';

  @override
  String get civilDefense => 'সিভিল ডিফেন্স (ফায়ার)';

  @override
  String get manasikTitle => 'হজ পালনের নির্দেশিকা';

  @override
  String activeDay(int day) {
    return 'সক্রিয়: $day তম দিন';
  }

  @override
  String hajjDay(int day) {
    return '$day তম দিন';
  }

  @override
  String get testDay => 'পরীক্ষামূলক দিন';

  @override
  String get noRituals =>
      'আজ বিশেষ কোনো হজ পালনের কাজ নেই।\nপূর্বরূপ দেখতে দিনের বাটনে চাপুন।';

  @override
  String get viewAll => 'সব দেখুন';

  @override
  String get checkTransport => 'যাতায়াত সূচি চেক করুন';

  @override
  String get viewTransportAndSchedule => 'যাতায়াত ও সময়সূচী দেখুন';

  @override
  String dhulHijjah(int day) {
    return '$day জিলহজ্জ';
  }

  @override
  String get day8Name => 'তারবিয়ার দিন (৮ম দিন)';

  @override
  String get day9Name => 'আরাফাতের দিন (৯ম দিন)';

  @override
  String get day10Name => 'নহরের দিন (১০ম দিন - ঈদ)';

  @override
  String get day11Name => 'তাশরিক ১ম দিন';

  @override
  String get day12Name => 'তাশরিক ২য় দিন';

  @override
  String get day13Name => 'তাশরিক ৩য় দিন';

  @override
  String get directions => 'দিকনির্দেশ';

  @override
  String get nextStation => 'পরবর্তী স্টেশন';

  @override
  String get lastStation => 'শেষ স্টেশন (টার্মিনাস)';

  @override
  String get routeOverview => 'রুট ওভারভিউ';

  @override
  String get previousStation => 'পূর্ববর্তী স্টেশন';

  @override
  String get routeTimeline => 'রুটের স্টেশনসমূহ';

  @override
  String get startOfRoute => 'রুটের শুরু';

  @override
  String get endOfRoute => 'রুটের শেষ';
}
