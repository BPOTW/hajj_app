import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:hajj_app/core/theme/app_colors.dart';
import 'package:hajj_app/providers/location_provider.dart';
import 'package:hajj_app/features/map/data/hajj_sites.dart';
import 'package:hajj_app/features/transport/data/bus_data.dart';
import 'package:hajj_app/features/transport/services/directions_service.dart';
import 'package:hajj_app/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:hajj_app/features/transport/presentation/pages/route_stations_page.dart';

class SiteTransportPage extends StatefulWidget {
  final HajjSite site;

  const SiteTransportPage({super.key, required this.site});

  @override
  State<SiteTransportPage> createState() => _SiteTransportPageState();
}

class _SiteTransportPageState extends State<SiteTransportPage> {
  GoogleMapController? _mapController;
  bool _isLoading = false;
  Set<Polyline> _polylines = {};
  Set<Marker> _markers = {};
  BusRoute? _routeData;
  BusStop? _nearestStation;
  List<BusSchedule> _liveBuses = [];
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _routeData = kBusRoutes.firstWhere(
      (r) => r.id == widget.site.busRouteId,
      orElse: () => kBusRoutes.first,
    );
    _cleanupAndRefillBuses();
    _loadTransportHub();
    _startTimer();
  }

  void _cleanupAndRefillBuses() {
    if (_routeData != null) {
      _liveBuses = _routeData!.getUpcomingBuses(DateTime.now());
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 10), (timer) {
      if (mounted) {
        setState(() {
          _cleanupAndRefillBuses();
        });
      }
    });
  }

  Future<void> _loadTransportHub() async {
    if (mounted) setState(() => _isLoading = true);

    final locProvider = context.read<LocationProvider>();
    final userPos = locProvider.currentPosition;

    await _buildBusRouteVisuals();

    // Find Nearest Station and User Route
    if (userPos != null && _routeData != null) {
      _nearestStation = _findNearestStation(
        LatLng(userPos.latitude, userPos.longitude),
      );

      if (_nearestStation != null) {
        final result = await DirectionsService.getRoute(
          origin: LatLng(userPos.latitude, userPos.longitude),
          destination: _nearestStation!.position,
          mode: 'walking',
        );

        if (result != null && mounted) {
          setState(() {
            _updatePolylinesAndMarkers(
              LatLng(userPos.latitude, userPos.longitude),
              result,
            );
          });
        }
      }
    }

    if (mounted) {
      setState(() => _isLoading = false);
      _fitAllOnMap();
    }
  }

  void _updatePolylinesAndMarkers(LatLng userPos, DirectionsResult route) {
    // Add user-to-station polyline
    _polylines.add(
      Polyline(
        polylineId: const PolylineId('user_to_station'),
        points: route.polylinePoints,
        color: Colors.orange,
        width: 4,
        patterns: [PatternItem.dash(10), PatternItem.gap(10)],
      ),
    );

    // Add user marker
    _markers.add(
      Marker(
        markerId: const MarkerId('user'),
        position: userPos,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        infoWindow: const InfoWindow(
          title: 'YOU ARE HERE',
          snippet: 'Your current location',
        ),
      ),
    );
  }

  Future<void> _buildBusRouteVisuals() async {
    if (_routeData == null) return;

    // Fetch the street route for the bus
    final result = await DirectionsService.getRoute(
      origin: _routeData!.stops.first.position,
      destination: _routeData!.stops.last.position,
      waypoints: _routeData!.stops.length > 2
          ? _routeData!.stops
                .sublist(1, _routeData!.stops.length - 1)
                .map((s) => s.position)
                .toList()
          : [],
      mode: 'driving',
    );

    if (mounted) {
      setState(() {
        // Main Bus Route Polyline (Thick Blue)
        _polylines.add(
          Polyline(
            polylineId: PolylineId(_routeData!.id),
            points: result?.polylinePoints ?? _routeData!.polylinePoints,
            color: AppColors.primary,
            width: 7,
          ),
        );

        // Map bus stops to markers with labels
        _markers.addAll(
          _routeData!.stops.map((stop) {
            return Marker(
              markerId: MarkerId(stop.id),
              position: stop.position,
              icon: BitmapDescriptor.defaultMarkerWithHue(
                stop.isMajorStation
                    ? BitmapDescriptor.hueAzure
                    : BitmapDescriptor.hueCyan,
              ),
              infoWindow: InfoWindow(
                title: stop.name,
                snippet: stop.isMajorStation ? 'MAJOR STATION' : 'BUS STOP',
              ),
            );
          }),
        );
      });
    }
  }

  BusStop? _findNearestStation(LatLng userPos) {
    if (_routeData == null) return null;

    BusStop? closest;
    double minDistance = double.infinity;

    for (final stop in _routeData!.stops) {
      final dist =
          context.read<LocationProvider>().distanceTo(
            stop.position.latitude,
            stop.position.longitude,
          ) ??
          999;
      if (dist < minDistance) {
        minDistance = dist;
        closest = stop;
      }
    }
    return closest;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _mapController?.dispose();
    super.dispose();
  }

  void _fitAllOnMap() {
    if (_mapController == null || _routeData == null) return;

    final points = <LatLng>[];
    if (_routeData != null) {
      points.addAll(_routeData!.stops.map((s) => s.position));
    }
    if (context.read<LocationProvider>().currentPosition != null) {
      final pos = context.read<LocationProvider>().currentPosition!;
      points.add(LatLng(pos.latitude, pos.longitude));
    }

    double minLat = points.first.latitude, maxLat = points.first.latitude;
    double minLng = points.first.longitude, maxLng = points.first.longitude;
    for (final p in points) {
      if (p.latitude < minLat) minLat = p.latitude;
      if (p.latitude > maxLat) maxLat = p.latitude;
      if (p.longitude < minLng) minLng = p.longitude;
      if (p.longitude > maxLng) maxLng = p.longitude;
    }

    _mapController?.animateCamera(
      CameraUpdate.newLatLngBounds(
        LatLngBounds(
          southwest: LatLng(minLat, minLng),
          northeast: LatLng(maxLat, maxLng),
        ),
        60,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final site = widget.site;
    final route = _routeData;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: AppColors.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: site.position,
                      zoom: 14,
                    ),
                    markers: _markers,
                    polylines: _polylines,
                    onMapCreated: (c) => _mapController = c,
                    zoomControlsEnabled: false,
                    myLocationButtonEnabled: false,
                    myLocationEnabled: true,
                    padding: const EdgeInsets.only(top: 30),
                    gestureRecognizers: {
                      Factory<OneSequenceGestureRecognizer>(
                        () => EagerGestureRecognizer(),
                      ),
                    },
                  ),
                  Positioned(
                    bottom: 16,
                    left: 16,
                    child: FloatingActionButton.small(
                      heroTag: 'locate_user',
                      backgroundColor: Colors.white,
                      onPressed: () {
                        final pos = context
                            .read<LocationProvider>()
                            .currentPosition;
                        if (pos != null) {
                          _mapController?.animateCamera(
                            CameraUpdate.newLatLng(
                              LatLng(pos.latitude, pos.longitude),
                            ),
                          );
                        }
                      },
                      child: const Icon(
                        Icons.my_location,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  if (_isLoading)
                    const Center(child: CircularProgressIndicator()),
                ],
              ),
            ),
            title: Text(
              site.name,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
            iconTheme: const IconThemeData(color: AppColors.textPrimary),
          ),

          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nearest Station Info
                  Consumer<LocationProvider>(
                    builder: (context, locProvider, _) {
                      final userPos = locProvider.currentPosition;
                      if (userPos == null || _nearestStation == null) {
                        return const SizedBox.shrink();
                      }

                      // Recalculate distances dynamically
                      final distToNearest = locProvider.distanceTo(
                        _nearestStation!.position.latitude,
                        _nearestStation!.position.longitude,
                      );
                      final distToSelected = locProvider.distanceTo(
                        widget.site.position.latitude,
                        widget.site.position.longitude,
                      );

                      // Find next station in the route sequence
                      BusStop? nextStop;
                      final currentIndex = _routeData?.stops.indexWhere((s) => s.id == widget.site.id) ?? -1;
                      if (currentIndex != -1 && _routeData != null && currentIndex + 1 < _routeData!.stops.length) {
                        nextStop = _routeData!.stops[currentIndex + 1];
                      }

                      final distToNext = nextStop != null
                          ? locProvider.distanceTo(
                              nextStop.position.latitude,
                              nextStop.position.longitude,
                            )
                          : null;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 1. Distance to Selected Station
                          Text(
                            AppLocalizations.of(context)!.destinationDistance,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.04),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                              border: Border.all(
                                color: AppColors.primary.withValues(alpha: 0.1),
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: IntrinsicHeight(
                                child: Row(
                                  children: [
                                    Container(
                                      width: 6,
                                      color: AppColors.primary,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                                        child: Row(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.all(10),
                                              decoration: BoxDecoration(
                                                color: AppColors.primary.withValues(alpha: 0.1),
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Icon(
                                                Icons.flag_rounded,
                                                color: AppColors.primary,
                                                size: 24,
                                              ),
                                            ),
                                            const SizedBox(width: 16),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    widget.site.name,
                                                    style: const TextStyle(
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 16,
                                                      color: AppColors.textPrimary,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    AppLocalizations.of(context)!.walkAway(
                                                      distToSelected != null
                                                          ? '${distToSelected.toStringAsFixed(1)} km'
                                                          : 'Calculating...',
                                                    ),
                                                    style: const TextStyle(
                                                      color: AppColors.textSecondary,
                                                      fontSize: 12,
                                                      fontWeight: FontWeight.w500,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            TextButton.icon(
                                              style: TextButton.styleFrom(
                                                backgroundColor: AppColors.primary.withValues(alpha: 0.08),
                                                foregroundColor: AppColors.primary,
                                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius.circular(20),
                                                  side: BorderSide(
                                                    color: AppColors.primary.withValues(alpha: 0.15),
                                                  ),
                                                ),
                                              ),
                                              icon: const Icon(
                                                Icons.directions_rounded,
                                                size: 16,
                                              ),
                                              label: Text(
                                                AppLocalizations.of(context)!.directions,
                                                style: const TextStyle(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              onPressed: () async {
                                                final url = Uri.parse(
                                                  'https://www.google.com/maps/dir/?api=1&destination=${widget.site.position.latitude},${widget.site.position.longitude}',
                                                );
                                                if (await canLaunchUrl(url)) {
                                                  await launchUrl(url, mode: LaunchMode.externalApplication);
                                                } else {
                                                  if (context.mounted) {
                                                    ScaffoldMessenger.of(context).showSnackBar(
                                                      SnackBar(
                                                        content: Text('Could not open maps to ${widget.site.name}'),
                                                        backgroundColor: Colors.redAccent,
                                                      ),
                                                    );
                                                  }
                                                }
                                              },
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),

                          // 2. Next Station
                          Text(
                            nextStop != null
                                ? AppLocalizations.of(context)!.nextStation
                                : AppLocalizations.of(context)!.lastStation,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.04),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                              border: Border.all(
                                color: (nextStop != null ? AppColors.tertiary : AppColors.secondary).withValues(alpha: 0.15),
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => RouteStationsPage(
                                          route: _routeData!,
                                          initialStopId: widget.site.id,
                                        ),
                                      ),
                                    );
                                  },
                                  child: IntrinsicHeight(
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 6,
                                          color: nextStop != null ? AppColors.tertiary : AppColors.secondary,
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                                            child: Row(
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets.all(10),
                                                  decoration: BoxDecoration(
                                                    color: (nextStop != null ? AppColors.tertiary : AppColors.secondary).withValues(alpha: 0.1),
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: Icon(
                                                    nextStop != null
                                                        ? Icons.arrow_forward_rounded
                                                        : Icons.flag_circle_rounded,
                                                    color: nextStop != null ? AppColors.tertiary : AppColors.secondary,
                                                    size: 24,
                                                  ),
                                                ),
                                                const SizedBox(width: 16),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        nextStop != null
                                                            ? nextStop.name
                                                            : AppLocalizations.of(context)!.lastStation,
                                                        style: const TextStyle(
                                                          fontWeight: FontWeight.bold,
                                                          fontSize: 16,
                                                          color: AppColors.textPrimary,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 2),
                                                      Text(
                                                        nextStop != null
                                                            ? AppLocalizations.of(context)!.walkAway(
                                                                distToNext != null
                                                                    ? '${distToNext.toStringAsFixed(1)} km'
                                                                    : 'Calculating...',
                                                              )
                                                            : 'This is the final stop on this route.',
                                                        style: const TextStyle(
                                                          color: AppColors.textSecondary,
                                                          fontSize: 12,
                                                          fontWeight: FontWeight.w500,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // 3. Nearest Boarding Point (Hidden for now as requested by user)
                          if (false) ...[
                            const SizedBox(height: 24),
                            Text(
                              AppLocalizations.of(context)!.nearestBoarding,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.04),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                                border: Border.all(
                                  color: Colors.orange.withValues(alpha: 0.15),
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
                                child: IntrinsicHeight(
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 6,
                                        color: Colors.orange,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                                          child: Row(
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                  color: Colors.orange.withValues(alpha: 0.1),
                                                  shape: BoxShape.circle,
                                                ),
                                                child: const Icon(
                                                  Icons.directions_walk_rounded,
                                                  color: Colors.orange,
                                                  size: 24,
                                                ),
                                              ),
                                              const SizedBox(width: 16),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      _nearestStation!.name,
                                                      style: const TextStyle(
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: 16,
                                                        color: AppColors.textPrimary,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 2),
                                                    Text(
                                                      AppLocalizations.of(context)!.walkAway(
                                                        distToNearest != null
                                                            ? '${distToNearest.toStringAsFixed(1)} km'
                                                            : 'Calculating...',
                                                      ),
                                                      style: const TextStyle(
                                                        color: AppColors.textSecondary,
                                                        fontSize: 12,
                                                        fontWeight: FontWeight.w500,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              IconButton(
                                                icon: const Icon(
                                                  Icons.refresh_rounded,
                                                  color: AppColors.primary,
                                                ),
                                                onPressed: _loadTransportHub,
                                                tooltip: 'Refresh Route',
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 32),

                  // Next 5 Buses Section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.upcomingBuses,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.primary.withValues(alpha: 0.15),
                          ),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.history_toggle_off_rounded,
                              size: 14,
                              color: AppColors.primary,
                            ),
                            SizedBox(width: 4),
                            Text(
                              "4:00 AM - 12:00 AM",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Trains leave every 6 minutes",
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (route != null && !route.isServiceActive(DateTime.now()))
                    _buildClosedServiceCard(context)
                  else if (route != null)
                    ..._liveBuses
                        .map(
                          (bus) =>
                              _BusScheduleCard(bus: bus, routeName: route.name),
                        ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClosedServiceCard(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    String closedMsg;
    try {
      closedMsg = l10n.trainsClosed;
    } catch (_) {
      closedMsg = "Trains are closed now and will reopen at 4am";
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.amber.withValues(alpha: 0.08),
            Colors.orange.withValues(alpha: 0.03),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.amber.withValues(alpha: 0.2),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.schedule_rounded,
              color: Colors.amber,
              size: 32,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            closedMsg,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: AppColors.textPrimary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Service hours: 4:00 AM - 12:00 AM",
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _BusScheduleCard extends StatelessWidget {
  final BusSchedule bus;
  final String routeName;
  const _BusScheduleCard({required this.bus, required this.routeName});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final remaining = bus.remainingMinutes;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: AppColors.outline.withValues(alpha: 0.8)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Container(
                width: 5,
                color: AppColors.primary,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.directions_railway_filled_rounded, color: AppColors.primary),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.arrival(bus.formattedTime),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              routeName,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      _buildRemainingBadge(remaining),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRemainingBadge(int remaining) {
    if (remaining <= 0) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.green.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            const Text(
              'Boarding',
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ],
        ),
      );
    }

    if (remaining <= 5) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.orange.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
        ),
        child: Text(
          '$remaining min',
          style: const TextStyle(
            color: Colors.orange,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$remaining min',
        style: const TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
      ),
    );
  }
}
