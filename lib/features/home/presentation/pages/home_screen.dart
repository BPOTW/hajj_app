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
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<HajjSite> _searchResults = [];
  bool _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => SiteTransportPage(site: site)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        leadingWidth: 75,
        leading: const Padding(
          padding: EdgeInsets.only(top: 9, bottom: 9, left: 7),
          child: LanguageSelection(),
        ),
        title: Text(
          l10n.appTitle,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColors.surface,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.primary,
        actions: [
          Consumer<LocationProvider>(
            builder: (context, lp, _) => IconButton(
              icon: Icon(
                lp.useMockLocation ? Icons.location_on : Icons.location_on_outlined,
                color: lp.useMockLocation ? AppColors.secondary : Colors.white,
              ),
              onPressed: () {
                if (lp.useMockLocation) {
                  lp.disableMockLocation();
                } else {
                  lp.setMockLocation(21.4225, 39.8262); // Haram
                }
              },
              tooltip: 'Toggle Makkah Simulation',
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const VoiceActionCard(),
            const SizedBox(height: 16),
            _buildSearchField(context, l10n),
            if (_isSearching) _buildSearchResultsList(),
            const SizedBox(height: 18),
            const PrayerStatusCard(),
            const SizedBox(height: 40),
            Text(
              l10n.keySites,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const KeySitesGrid(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField(BuildContext context, AppLocalizations l10n) {
    return TextField(
      controller: _searchController,
      onChanged: _onSearchChanged,
      decoration: InputDecoration(
        hintText: l10n.searchHint,
        hintStyle: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
        ),
        prefixIcon: const Icon(Icons.search, color: AppColors.primary),
        suffixIcon: _searchController.text.isNotEmpty
            ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  _onSearchChanged('');
                },
              )
            : null,
        filled: true,
        fillColor: const Color(0xFFEFF4FF),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Color(0xFFD1DDF5)),
        ),
      ),
    );
  }

  Widget _buildSearchResultsList() {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: _searchResults.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(16),
              child: Center(
                child: Text('No stations found matching your keyword',
                    style: TextStyle(color: AppColors.textSecondary)),
              ),
            )
          : Column(
              children: _searchResults.map((site) {
                return ListTile(
                  leading: const Icon(Icons.location_on, color: AppColors.primary),
                  title: Text(site.name,
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(site.zone,
                      style: const TextStyle(fontSize: 12)),
                  trailing: const Icon(Icons.chevron_right, size: 20),
                  onTap: () => _navigateToSite(site),
                );
              }).toList(),
            ),
    );
  }
}


