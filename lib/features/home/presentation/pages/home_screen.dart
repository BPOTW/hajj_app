import 'package:flutter/material.dart';
import 'package:hajj_app/l10n/app_localizations.dart';
import 'package:hajj_app/core/theme/app_colors.dart';
import 'package:hajj_app/features/home/presentation/widgets/language_selection.dart';
import 'package:hajj_app/features/home/presentation/widgets/voice_action_card.dart';
import 'package:hajj_app/features/home/presentation/widgets/prayer_status_card.dart';
import 'package:hajj_app/features/home/presentation/widgets/key_sites_grid.dart';
import 'package:hajj_app/providers/location_provider.dart';
import 'package:hajj_app/core/utils/location_matcher.dart';
import 'package:hajj_app/features/map/data/hajj_sites.dart';
import 'package:hajj_app/features/transport/presentation/pages/site_transport_page.dart';
import 'package:hajj_app/features/home/presentation/widgets/emergency_contacts_section.dart';
import 'package:hajj_app/features/home/presentation/widgets/home_manasik_section.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  List<HajjSite> _searchResults = [];
  bool _isSearching = false;
  double _scrollOffset = 0.0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      setState(() {
        _scrollOffset = _scrollController.offset;
      });
    }
  }

  void _onSearchChanged(String query) {
    setState(() {
      _isSearching = query.isNotEmpty;
      _searchResults = LocationMatcher.findMatches(query);
    });
  }

  void _navigateToSite(HajjSite site) {
    _searchController.clear();
    setState(() {
      _isSearching = false;
      _searchResults = [];
    });
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => SiteTransportPage(site: site)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final double headerHeight = (250.0 - _scrollOffset).clamp(110.0, 250.0);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leadingWidth: 75,
        leading: const Padding(
          padding: EdgeInsets.only(top: 9, bottom: 9, left: 7),
          child: LanguageSelection(),
        ),
        title: Text(
          l10n.appTitle,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: [
          // Consumer<LocationProvider>(
          //   builder: (context, lp, _) => IconButton(
          //     icon: Icon(
          //       lp.useMockLocation
          //           ? Icons.location_on
          //           : Icons.location_on_outlined,
          //       color: lp.useMockLocation ? AppColors.secondary : Colors.white,
          //     ),
          //     onPressed: () {
          //       if (lp.useMockLocation) {
          //         lp.disableMockLocation();
          //       } else {
          //         lp.setMockLocation(21.4225, 39.8262); // Haram
          //       }
          //     },
          //     tooltip: 'Toggle Makkah Simulation',
          //   ),
          // ),
        ],
      ),
      body: Stack(
        children: [
          // Elegant top background gradient
          Container(
            height: headerHeight,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, Color(0xFF044E39)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
          ),

          // Main content
          SafeArea(
            child: SingleChildScrollView(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildGreetingHeader(context, l10n),
                  const SizedBox(height: 16),
                  const VoiceActionCard(),
                  const SizedBox(height: 16),
                  _buildSearchField(context, l10n),
                  if (_isSearching) _buildSearchResultsList(),
                  const SizedBox(height: 18),
                  const PrayerStatusCard(),
                  const SizedBox(height: 32),
                  Text(
                    l10n.keySites,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const KeySitesGrid(),
                  const SizedBox(height: 32),
                  const HomeManasikSection(),
                  const SizedBox(height: 32),
                  const EmergencyContactsSection(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGreetingHeader(BuildContext context, AppLocalizations l10n) {
    String greeting = "Assalamu Alaikum";
    final locale = Localizations.localeOf(context).languageCode;
    if (locale == 'ar') {
      greeting = "السلام عليكم";
    } else if (locale == 'ur') {
      greeting = "السلام علیکم";
    }

    return Consumer<LocationProvider>(
      builder: (context, lp, _) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0, top: 4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    greeting,
                    style: const TextStyle(
                      fontFamily: 'serif',
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  // Text(
                  //   lp.useMockLocation
                  //       ? "Simulation Active • Haram"
                  //       : "Hajj Guide Mode Active",
                  //   style: const TextStyle(
                  //     color: Colors.white70,
                  //     fontSize: 12,
                  //     fontWeight: FontWeight.w500,
                  //   ),
                  // ),
                ],
              ),
              if (lp.useMockLocation)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.secondary.withValues(alpha: 0.4),
                    ),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.sensors_rounded,
                        color: AppColors.secondary,
                        size: 14,
                      ),
                      SizedBox(width: 4),
                      Text(
                        "LIVE",
                        style: TextStyle(
                          color: AppColors.secondary,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSearchField(BuildContext context, AppLocalizations l10n) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: _onSearchChanged,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 15,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: l10n.searchHint,
          hintStyle: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 14,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: AppColors.primary,
          ),
          suffixIcon: _searchController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear_rounded),
                  onPressed: () {
                    _searchController.clear();
                    _onSearchChanged('');
                  },
                )
              : null,
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.05)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchResultsList() {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.15)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: _searchResults.isEmpty
            ? const Padding(
                padding: EdgeInsets.all(20),
                child: Center(
                  child: Text(
                    'No stations found matching your keyword',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              )
            : Column(
                children: _searchResults.map((site) {
                  Color zoneColor = AppColors.primary;
                  if (site.id.contains('arafat')) {
                    zoneColor = AppColors.secondary;
                  } else if (site.id.contains('muzdalifah')) {
                    zoneColor = Colors.indigo;
                  }

                  return Container(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.black.withValues(alpha: 0.04),
                        ),
                      ),
                    ),
                    child: IntrinsicHeight(
                      child: Row(
                        children: [
                          Container(width: 5, color: zoneColor),
                          Expanded(
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 4,
                              ),
                              leading: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: zoneColor.withValues(alpha: 0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.location_on_rounded,
                                  color: zoneColor,
                                  size: 20,
                                ),
                              ),
                              title: Text(
                                site.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              subtitle: Text(
                                site.zone,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              trailing: const Icon(
                                Icons.chevron_right_rounded,
                                color: AppColors.textSecondary,
                                size: 20,
                              ),
                              onTap: () => _navigateToSite(site),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
      ),
    );
  }
}
