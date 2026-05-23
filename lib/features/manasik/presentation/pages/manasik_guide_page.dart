import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hajj_app/core/theme/app_colors.dart';
import 'package:hajj_app/features/manasik/data/manasik_ritual.dart';
import 'package:hajj_app/features/manasik/data/manasik_localizations.dart';
import 'package:hajj_app/features/map/data/hajj_sites.dart';
import 'package:hajj_app/features/transport/presentation/pages/site_transport_page.dart';
import 'package:hajj_app/providers/manasik_provider.dart';
import 'package:hajj_app/l10n/app_localizations.dart';

class ManasikGuidePage extends StatelessWidget {
  const ManasikGuidePage({super.key});

  static const Map<int, Color> _dayAccentColors = {
    8: Color(0xFF2E7D32),
    9: Color(0xFFF9A825),
    10: Color(0xFFBF360C),
    11: Color(0xFF1A237E),
    12: Color(0xFF4A148C),
    13: Color(0xFF006064),
  };

  static String _getLocalizedDayName(BuildContext context, int day) {
    final l10n = AppLocalizations.of(context)!;
    switch (day) {
      case 8:
        return l10n.day8Name;
      case 9:
        return l10n.day9Name;
      case 10:
        return l10n.day10Name;
      case 11:
        return l10n.day11Name;
      case 12:
        return l10n.day12Name;
      case 13:
        return l10n.day13Name;
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ManasikProvider>(context, listen: false);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── Sliver AppBar ─────────────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 160,
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, Color(0xFF044E39)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 48, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          l10n.manasikTitle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Complete chronological guide — Days 8 to 13',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              collapseMode: CollapseMode.parallax,
            ),
          ),

          // ── Body: days grouped ────────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate((context, dayIndex) {
                final day = provider.allDays[dayIndex];
                final rituals = provider.ritualsForDay(day);
                final dayColor = _dayAccentColors[day] ?? AppColors.primary;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (dayIndex > 0) const SizedBox(height: 28),
                    // Day group header
                    _DayGroupHeader(
                      day: day,
                      dayColor: dayColor,
                      provider: provider,
                    ),
                    const SizedBox(height: 12),
                    ...rituals.map((r) => _GuideRitualCard(ritual: r)),
                  ],
                );
              }, childCount: provider.allDays.length),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Day group header ─────────────────────────────────────────────────────────
class _DayGroupHeader extends StatelessWidget {
  final int day;
  final Color dayColor;
  final ManasikProvider provider;

  const _DayGroupHeader({
    required this.day,
    required this.dayColor,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [dayColor, dayColor.withValues(alpha: 0.7)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: dayColor.withValues(alpha: 0.2),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              l10n.hajjDay(day),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.dhulHijjah(day),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                Text(
                  ManasikGuidePage._getLocalizedDayName(context, day),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Full detail ritual card for the guide page ───────────────────────────────
class _GuideRitualCard extends StatelessWidget {
  final ManasikRitual ritual;
  const _GuideRitualCard({required this.ritual});

  void _navigateToSite(BuildContext context) {
    if (ritual.linkedSiteId == null) return;
    try {
      final site = kHajjSites.firstWhere((s) => s.id == ritual.linkedSiteId);
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => SiteTransportPage(site: site)));
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final color = ritual.accentColor;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    final title = ManasikLocalizations.getTitle(locale, ritual.id, ritual.title);
    final description = ManasikLocalizations.getDescription(locale, ritual.id, ritual.description);
    final timeOfDay = ManasikLocalizations.getTime(locale, ritual.id, ritual.timeOfDay);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: color.withValues(alpha: 0.12)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title row
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(7),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(ritual.icon, color: color, size: 16),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      // Time badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.07),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.schedule_rounded,
                              size: 11,
                              color: color,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              timeOfDay,
                              style: TextStyle(
                                color: color,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Description
                      Text(
                        description,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12.5,
                          height: 1.5,
                        ),
                      ),
                      // Transport deep-link
                      if (ritual.linkedSiteId != null) ...[
                        const SizedBox(height: 10),
                        GestureDetector(
                          onTap: () => _navigateToSite(context),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.07),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: color.withValues(alpha: 0.2),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.directions_bus_rounded,
                                  size: 13,
                                  color: color,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  l10n.viewTransportAndSchedule,
                                  style: TextStyle(
                                    color: color,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                  ),
                                ),
                                const SizedBox(width: 3),
                                Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  size: 9,
                                  color: color,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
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
}
