import 'package:flutter/material.dart';
import 'package:hajj_app/features/manasik/data/manasik_ritual.dart';

class ManasikProvider extends ChangeNotifier {
  /// The day currently used to filter rituals.
  /// null = use automatic detection from the system date.
  int? _overriddenDay;

  int get activeDay => _overriddenDay ?? _autoDetectDay();

  bool get isOverridden => _overriddenDay != null;

  /// Cycle through days 8→9→10→11→12→13→null (auto) when the test button is tapped.
  void cycleDay() {
    final current = activeDay;
    if (_overriddenDay == null) {
      _overriddenDay = 8;
    } else if (current < 13) {
      _overriddenDay = current + 1;
    } else {
      _overriddenDay = null; // back to auto
    }
    notifyListeners();
  }

  void resetToAuto() {
    _overriddenDay = null;
    notifyListeners();
  }

  List<ManasikRitual> get ritualsForActiveDay =>
      kManasikRituals.where((r) => r.day == activeDay).toList();

  List<ManasikRitual> ritualsForDay(int day) =>
      kManasikRituals.where((r) => r.day == day).toList();

  List<int> get allDays => [8, 9, 10, 11, 12, 13];

  String dayLabel(int day) {
    const labels = {
      8: '8th Dhul-Hijjah',
      9: '9th Dhul-Hijjah',
      10: '10th Dhul-Hijjah',
      11: '11th Dhul-Hijjah',
      12: '12th Dhul-Hijjah',
      13: '13th Dhul-Hijjah',
    };
    return labels[day] ?? 'Day $day';
  }

  String daySubtitle(int day) {
    const subtitles = {
      8: 'Yawm al-Tarwiyah',
      9: 'Yawm al-Arafah',
      10: "Yawm al-Nahr — Eid al-Adha",
      11: '1st Day of Tashriq',
      12: '2nd Day of Tashriq',
      13: '3rd Day of Tashriq',
    };
    return subtitles[day] ?? '';
  }

  /// Automatically detects the current Hajj day (8–13) from the Gregorian date.
  /// Uses known Hajj 2026 dates as the reference. Outside of Hajj season defaults to 8.
  int _autoDetectDay() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    // Hajj 2026: 8 Dhul-Hijjah = May 25, 2026
    final hajjStart = DateTime(2026, 5, 25); // Day 8
    final diff = today.difference(hajjStart).inDays;
    if (diff < 0 || diff > 5) return 8; // outside season → default Day 8
    return 8 + diff; // Day 8, 9, 10, 11, 12, or 13
  }
}
