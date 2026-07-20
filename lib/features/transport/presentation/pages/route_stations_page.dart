import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hajj_app/core/theme/app_colors.dart';
import 'package:hajj_app/providers/location_provider.dart';
import 'package:hajj_app/features/transport/data/bus_data.dart';
import 'package:hajj_app/l10n/app_localizations.dart';

class RouteStationsPage extends StatefulWidget {
  final BusRoute route;
  final String initialStopId;

  const RouteStationsPage({
    super.key,
    required this.route,
    required this.initialStopId,
  });

  @override
  State<RouteStationsPage> createState() => _RouteStationsPageState();
}

class _RouteStationsPageState extends State<RouteStationsPage> {
  late BusStop _selectedStop;

  @override
  void initState() {
    super.initState();
    // Default to the stop the user came from
    _selectedStop = widget.route.stops.firstWhere(
      (s) => s.id == widget.initialStopId,
      orElse: () => widget.route.stops.first,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final stops = widget.route.stops;
    final selectedIndex = stops.indexWhere((s) => s.id == _selectedStop.id);

    // Compute previous and next stops
    BusStop? prevStop = selectedIndex > 0 ? stops[selectedIndex - 1] : null;
    BusStop? nextStop = selectedIndex < stops.length - 1 ? stops[selectedIndex + 1] : null;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          l10n.routeOverview,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // Header Card: Selected Station and Prev/Next details
          SliverToBoxAdapter(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(32),
                ),
              ),
              padding: const EdgeInsets.only(left: 24, right: 24, bottom: 32, top: 8),
              child: Column(
                children: [
                  // Focused Selected Station Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.directions_railway_filled_rounded,
                            color: AppColors.primary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _selectedStop.name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.secondary.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.secondary.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Text(
                            _selectedStop.isMajorStation ? 'MAJOR TRANSIT HUB' : 'METRO STATION',
                            style: const TextStyle(
                              color: AppColors.secondary,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Side-by-Side Previous & Next cards
                  Row(
                    children: [
                      // Previous Station Card
                      Expanded(
                        child: GestureDetector(
                          onTap: prevStop != null
                              ? () => setState(() => _selectedStop = prevStop)
                              : null,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                            decoration: BoxDecoration(
                              color: prevStop != null
                                  ? Colors.white.withValues(alpha: 0.08)
                                  : Colors.white.withValues(alpha: 0.03),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: prevStop != null
                                    ? Colors.white.withValues(alpha: 0.15)
                                    : Colors.white.withValues(alpha: 0.05),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.arrow_back_rounded,
                                      size: 14,
                                      color: prevStop != null ? Colors.white70 : Colors.white24,
                                    ),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        l10n.previousStation,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: prevStop != null ? Colors.white70 : Colors.white24,
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  prevStop != null ? prevStop.name : l10n.startOfRoute,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: prevStop != null ? Colors.white : Colors.white30,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),

                      // Next Station Card
                      Expanded(
                        child: GestureDetector(
                          onTap: nextStop != null
                              ? () => setState(() => _selectedStop = nextStop)
                              : null,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                            decoration: BoxDecoration(
                              color: nextStop != null
                                  ? Colors.white.withValues(alpha: 0.08)
                                  : Colors.white.withValues(alpha: 0.03),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: nextStop != null
                                    ? Colors.white.withValues(alpha: 0.15)
                                    : Colors.white.withValues(alpha: 0.05),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        l10n.nextStation,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: nextStop != null ? Colors.white70 : Colors.white24,
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 14,
                                      color: nextStop != null ? Colors.white70 : Colors.white24,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  nextStop != null ? nextStop.name : l10n.endOfRoute,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: nextStop != null ? Colors.white : Colors.white30,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Timeline Label
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(left: 24, right: 24, top: 32, bottom: 16),
              child: Text(
                l10n.routeTimeline,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
              ),
            ),
          ),

          // Chronological Vertical Timeline list
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final stop = stops[index];
                  final isSelected = stop.id == _selectedStop.id;
                  final isFirst = index == 0;
                  final isLast = index == stops.length - 1;

                  return Consumer<LocationProvider>(
                    builder: (context, locProvider, _) {
                      final dist = locProvider.distanceTo(
                        stop.position.latitude,
                        stop.position.longitude,
                      );

                      return GestureDetector(
                        onTap: () => setState(() => _selectedStop = stop),
                        child: IntrinsicHeight(
                          child: Row(
                            children: [
                              // Timeline Node & Vertical Line
                              SizedBox(
                                width: 40,
                                child: Column(
                                  children: [
                                    // Top half line (not for the first node)
                                    Expanded(
                                      child: Container(
                                        width: 3.5,
                                        color: isFirst
                                            ? Colors.transparent
                                            : AppColors.primary.withValues(alpha: 0.15),
                                      ),
                                    ),
                                    // Circular node indicator
                                    AnimatedContainer(
                                      duration: const Duration(milliseconds: 300),
                                      width: isSelected ? 24 : 14,
                                      height: isSelected ? 24 : 14,
                                      decoration: BoxDecoration(
                                        color: isSelected ? AppColors.primary : Colors.white,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: isSelected
                                              ? AppColors.primary.withValues(alpha: 0.25)
                                              : AppColors.primary.withValues(alpha: 0.35),
                                          width: isSelected ? 5.5 : 3.5,
                                        ),
                                        boxShadow: isSelected
                                            ? [
                                                BoxShadow(
                                                  color: AppColors.primary.withValues(alpha: 0.3),
                                                  blurRadius: 10,
                                                  spreadRadius: 2,
                                                )
                                              ]
                                            : null,
                                      ),
                                    ),
                                    // Bottom half line (not for the last node)
                                    Expanded(
                                      child: Container(
                                        width: 3.5,
                                        color: isLast
                                            ? Colors.transparent
                                            : AppColors.primary.withValues(alpha: 0.15),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),

                              // Timeline Card Content
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 250),
                                    padding: const EdgeInsets.all(16),
                                    decoration: BoxDecoration(
                                      color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.6),
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: isSelected ? 0.06 : 0.02),
                                          blurRadius: isSelected ? 12 : 6,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                      border: Border.all(
                                        color: isSelected
                                            ? AppColors.primary.withValues(alpha: 0.25)
                                            : Colors.transparent,
                                        width: 1.5,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                stop.name,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 15,
                                                  color: isSelected
                                                      ? AppColors.textPrimary
                                                      : AppColors.textPrimary.withValues(alpha: 0.75),
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                dist != null
                                                    ? l10n.walkAway('${dist.toStringAsFixed(1)} km')
                                                    : 'Calculating distance...',
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w500,
                                                  color: isSelected
                                                      ? AppColors.textSecondary
                                                      : AppColors.textSecondary.withValues(alpha: 0.7),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        if (stop.isMajorStation)
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: AppColors.primary.withValues(alpha: 0.08),
                                              borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: const Icon(
                                              Icons.star_rounded,
                                              size: 14,
                                              color: AppColors.primary,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                childCount: stops.length,
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: 40),
          ),
        ],
      ),
    );
  }
}
