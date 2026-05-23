import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as https;

class PrayerModal {
  final String name;
  final String time;
  final DateTime dateTime;

  PrayerModal({
    required this.name,
    required this.time,
    required this.dateTime,
  });
}

class PrayerServices with ChangeNotifier {
  /// Fallback coordinates (Makkah al-Mukarramah) used when GPS is unavailable.
  static const double _fallbackLat = 21.4225;
  static const double _fallbackLng = 39.8262;

  /// The last coordinates used to fetch prayer times.
  double _lat = _fallbackLat;
  double _lng = _fallbackLng;

  List<PrayerModal> prayers = [];
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  PrayerModal? _currentPrayer;
  PrayerModal? _nextPrayer;
  String _remainingTime = "--:--";

  PrayerModal? get current => _currentPrayer;
  PrayerModal? get next => _nextPrayer;
  String get remaining => _remainingTime;

  Timer? _timer;

  /// Fetches prayer times for the given [lat]/[lng].
  /// Falls back to Makkah coordinates when either is null.
  Future<void> getPrayerTimings({double? lat, double? lng}) async {
    final useLat = lat ?? _fallbackLat;
    final useLng = lng ?? _fallbackLng;

    // Skip redundant network call when position hasn't changed by more than
    // ~500 m (0.005°) and we already have data.
    if ((useLat - _lat).abs() < 0.005 &&
        (useLng - _lng).abs() < 0.005 &&
        prayers.isNotEmpty) {
      return;
    }

    _lat = useLat;
    _lng = useLng;

    _isLoading = true;
    notifyListeners();

    try {
      final response = await https.get(
        Uri.parse(
          'https://api.aladhan.com/v1/timings?latitude=$_lat&longitude=$_lng&method=4',
        ),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final timings = json['data']['timings'] as Map<String, dynamic>;

        const mainPrayers = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];
        final now = DateTime.now();

        prayers.clear();

        timings.forEach((key, value) {
          if (mainPrayers.contains(key)) {
            final timeParts = value.toString().split(':');
            final prayerTime = DateTime(
              now.year,
              now.month,
              now.day,
              int.parse(timeParts[0]),
              int.parse(timeParts[1]),
            );

            prayers.add(PrayerModal(
              name: key,
              time: _formatTo12Hour(value.toString()),
              dateTime: prayerTime,
            ));
          }
        });

        prayers.sort((a, b) => a.dateTime.compareTo(b.dateTime));

        _updatePrayerStatus();
        _startCountdownTimer();
      }
    } catch (e) {
      debugPrint("Error fetching prayer times: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Called by [ChangeNotifierProxyProvider] whenever [LocationProvider]
  /// reports a new position. Triggers a prayer-time refresh when the
  /// device has moved far enough to warrant one.
  void updateLocation(double? lat, double? lng) {
    if (lat != null && lng != null) {
      getPrayerTimings(lat: lat, lng: lng);
    }
  }

  void _updatePrayerStatus() {
    if (prayers.isEmpty) return;

    final now = DateTime.now();
    final nextIndex = prayers.indexWhere((p) => p.dateTime.isAfter(now));

    if (nextIndex == -1) {
      _nextPrayer = prayers.first;
      _currentPrayer = prayers.last;
    } else {
      _nextPrayer = prayers[nextIndex];
      _currentPrayer = nextIndex == 0 ? prayers.last : prayers[nextIndex - 1];
    }

    _calculateRemainingTime();
    notifyListeners();
  }

  void _calculateRemainingTime() {
    if (_nextPrayer == null) return;

    final now = DateTime.now();
    var target = _nextPrayer!.dateTime;

    if (target.isBefore(now)) {
      target = target.add(const Duration(days: 1));
    }

    final difference = target.difference(now);
    final hours = difference.inHours;
    final minutes = difference.inMinutes % 60;

    _remainingTime = "${hours}h ${minutes}m";
  }

  void _startCountdownTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(minutes: 1), (_) {
      _updatePrayerStatus();
    });
  }

  String _formatTo12Hour(String time24) {
    final parts = time24.split(':');
    final hour = int.parse(parts[0]);
    final minute = parts[1];
    final period = hour >= 12 ? "PM" : "AM";
    final hour12 = hour % 12 == 0 ? 12 : hour % 12;
    return "$hour12:$minute $period";
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
