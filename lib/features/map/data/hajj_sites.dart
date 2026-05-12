import 'package:google_maps_flutter/google_maps_flutter.dart';

enum SiteCategory { mosque, plain, transport, accommodation }

class HajjSite {
  final String id;
  final String name;
  final String zone;
  final LatLng position;
  final SiteCategory category;
  final String description;
  final List<String> transportOptions;
  final Map<String, String>? schedules;
  final String? busRouteId;

  const HajjSite({
    required this.id,
    required this.name,
    required this.zone,
    required this.position,
    required this.category,
    required this.description,
    this.transportOptions = const ['Bus', 'Train'],
    this.schedules,
    this.busRouteId,
  });
}

const List<HajjSite> kHajjSites = [
  HajjSite(
    id: 'arafat_1',
    name: 'Arafat Station 1',
    zone: 'Arafat',
    position: LatLng(21.3512, 39.9829),
    category: SiteCategory.transport,
    description: 'Main arrival point on the day of Arafat.',
    busRouteId: 'mashair_route',
    schedules: {'Train': 'Every 5 min', 'Bus': 'Every 10 min'},
  ),
  HajjSite(
    id: 'arafat_2',
    name: 'Arafat Station 2',
    zone: 'Arafat',
    position: LatLng(21.3582, 39.9667),
    category: SiteCategory.transport,
    description: 'Secondary Arafat transit hub.',
    busRouteId: 'mashair_route',
    schedules: {'Train': 'Every 5 min', 'Bus': 'Every 12 min'},
  ),
  HajjSite(
    id: 'arafat_3',
    name: 'Arafat Station 3',
    zone: 'Arafat',
    position: LatLng(21.3653, 39.9505),
    category: SiteCategory.transport,
    description: 'Arafat North transit hub.',
    busRouteId: 'mashair_route',
    schedules: {'Train': 'Every 5 min', 'Bus': 'Every 15 min'},
  ),
  HajjSite(
    id: 'muzdalifah_1',
    name: 'Muzdalifah Station 1',
    zone: 'Muzdalifah',
    position: LatLng(21.3778, 39.9320),
    category: SiteCategory.transport,
    description: 'Overnight ritual area transit point.',
    busRouteId: 'mashair_route',
    schedules: {'Train': 'Every 8 min', 'Bus': 'Every 15 min'},
  ),
  HajjSite(
    id: 'muzdalifah_2',
    name: 'Muzdalifah Station 2',
    zone: 'Muzdalifah',
    position: LatLng(21.3848, 39.9220),
    category: SiteCategory.transport,
    description: 'Central Muzdalifah transit point.',
    busRouteId: 'mashair_route',
    schedules: {'Train': 'Every 8 min', 'Bus': 'Every 15 min'},
  ),
  HajjSite(
    id: 'muzdalifah_3',
    name: 'Muzdalifah Station 3',
    zone: 'Muzdalifah',
    position: LatLng(21.3918, 39.9120),
    category: SiteCategory.transport,
    description: 'Muzdalifah West transit point.',
    busRouteId: 'mashair_route',
    schedules: {'Train': 'Every 8 min', 'Bus': 'Every 15 min'},
  ),
  HajjSite(
    id: 'mina_1',
    name: 'Mina Station 1',
    zone: 'Mina',
    position: LatLng(21.4080, 39.8960),
    category: SiteCategory.transport,
    description: 'Main tent city hub in Mina.',
    busRouteId: 'mashair_route',
    schedules: {'Train': 'Every 6 min', 'Bus': 'Every 10 min'},
  ),
  HajjSite(
    id: 'mina_2',
    name: 'Mina Station 2',
    zone: 'Mina',
    position: LatLng(21.4150, 39.8860),
    category: SiteCategory.transport,
    description: 'Central Mina transit hub.',
    busRouteId: 'mashair_route',
    schedules: {'Train': 'Every 6 min', 'Bus': 'Every 12 min'},
  ),
  HajjSite(
    id: 'jamarat',
    name: 'Jamarat Station',
    zone: 'Mina',
    position: LatLng(21.4220, 39.8760),
    category: SiteCategory.transport,
    description: 'Near the stoning area in Mina.',
    busRouteId: 'mashair_route',
    schedules: {'Train': 'Every 5 min', 'Bus': 'Every 8 min'},
  ),
];
