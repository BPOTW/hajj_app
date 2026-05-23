import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';

class BusSchedule {
  final DateTime arrivalTime;

  BusSchedule({required this.arrivalTime});

  int get remainingMinutes {
    final diff = arrivalTime.difference(DateTime.now());
    return diff.inMinutes;
  }

  String get formattedTime => DateFormat.jm().format(arrivalTime);
}

class BusStop {
  final String id;
  final String name;
  final LatLng position;
  final bool isMajorStation;

  BusStop({
    required this.id,
    required this.name,
    required this.position,
    this.isMajorStation = false,
  });
}

class BusRoute {
  final String id;
  final String name;
  final List<BusStop> stops;
  final List<LatLng> polylinePoints;
  final int intervalMinutes;
  final int startHour;
  final int endHour;

  BusRoute({
    required this.id,
    required this.name,
    required this.stops,
    required this.polylinePoints,
    this.intervalMinutes = 6,
    this.startHour = 4,
    this.endHour = 24,
  });

  bool isServiceActive(DateTime now) {
    return now.hour >= startHour && now.hour < endHour;
  }

  List<BusSchedule> getUpcomingBuses(DateTime now, {int count = 5}) {
    if (!isServiceActive(now)) {
      return [];
    }

    final startOfDay = DateTime(now.year, now.month, now.day);
    final serviceStartTime = startOfDay.add(Duration(hours: startHour));
    final minutesSinceServiceStart = now.difference(serviceStartTime).inMinutes;

    int nextIntervalCount = 0;
    if (minutesSinceServiceStart > 0) {
      nextIntervalCount = (minutesSinceServiceStart / intervalMinutes).ceil();
    }

    List<BusSchedule> schedules = [];
    for (int index = 0; index < count; index++) {
      final arrivalTime = serviceStartTime.add(
        Duration(minutes: (nextIntervalCount + index) * intervalMinutes),
      );
      final serviceEndTime = startOfDay.add(Duration(hours: endHour));
      if (arrivalTime.isBefore(serviceEndTime) || arrivalTime.isAtSameMomentAs(serviceEndTime)) {
        schedules.add(BusSchedule(arrivalTime: arrivalTime));
      }
    }
    return schedules;
  }
}

final List<BusRoute> kBusRoutes = [
  BusRoute(
    id: 'mashair_route',
    name: 'Mashair Metro Connect',
    intervalMinutes: 6,
    startHour: 4,
    endHour: 24,
    stops: [
      BusStop(
        id: 'arafat_1',
        name: 'Arafat Station 1',
        position: const LatLng(21.3512, 39.9829),
        isMajorStation: true,
      ),
      BusStop(
        id: 'arafat_2',
        name: 'Arafat Station 2',
        position: const LatLng(21.3582, 39.9667),
      ),
      BusStop(
        id: 'arafat_3',
        name: 'Arafat Station 3',
        position: const LatLng(21.3653, 39.9505),
      ),
      BusStop(
        id: 'muzdalifah_1',
        name: 'Muzdalifah Station 1',
        position: const LatLng(21.3778, 39.9320),
      ),
      BusStop(
        id: 'muzdalifah_2',
        name: 'Muzdalifah Station 2',
        position: const LatLng(21.3848, 39.9220),
      ),
      BusStop(
        id: 'muzdalifah_3',
        name: 'Muzdalifah Station 3',
        position: const LatLng(21.3918, 39.9120),
      ),
      BusStop(
        id: 'mina_1',
        name: 'Mina Station 1',
        position: const LatLng(21.4080, 39.8960),
      ),
      BusStop(
        id: 'mina_2',
        name: 'Mina Station 2',
        position: const LatLng(21.4150, 39.8860),
      ),
      BusStop(
        id: 'jamarat',
        name: 'Jamarat Station',
        position: const LatLng(21.4220, 39.8760),
        isMajorStation: true,
      ),
    ],
    polylinePoints: const [
      LatLng(21.3512, 39.9829),
      LatLng(21.3582, 39.9667),
      LatLng(21.3653, 39.9505),
      LatLng(21.3778, 39.9320),
      LatLng(21.3848, 39.9220),
      LatLng(21.3918, 39.9120),
      LatLng(21.4080, 39.8960),
      LatLng(21.4150, 39.8860),
      LatLng(21.4220, 39.8760),
    ],
  ),
];
