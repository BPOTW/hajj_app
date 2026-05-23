import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hajj_app/core/theme/app_colors.dart';
import 'package:hajj_app/features/manasik/data/manasik_ritual.dart';
import 'package:hajj_app/features/manasik/data/manasik_localizations.dart';
import 'package:hajj_app/features/map/data/hajj_sites.dart';
import 'package:hajj_app/features/transport/presentation/pages/site_transport_page.dart';
import 'package:hajj_app/providers/manasik_provider.dart';
import 'package:hajj_app/features/manasik/presentation/pages/manasik_guide_page.dart';
import 'package:hajj_app/l10n/app_localizations.dart';

class HomeManasikSection extends StatelessWidget {
  const HomeManasikSection({super.key});

  String _getLocalizedDayName(BuildContext context, int day) {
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
    final l10n = AppLocalizations.of(context)!;

    return Consumer<ManasikProvider>(
      builder: (context, provider, _) {
        final rituals = provider.ritualsForActiveDay;
        final day = provider.activeDay;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Section Header ──────────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.manasikTitle,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _getLocalizedDayName(context, day),
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                // ── Day cycle/test button ───────────────────────────────────
                GestureDetector(
                  onTap: () => provider.cycleDay(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: provider.isOverridden
                          ? AppColors.primary.withValues(alpha: 0.1)
                          : AppColors.secondary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: provider.isOverridden
                            ? AppColors.primary.withValues(alpha: 0.3)
                            : AppColors.secondary.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          provider.isOverridden
                              ? Icons.science_rounded
                              : Icons.today_rounded,
                          size: 12,
                          color: provider.isOverridden
                              ? AppColors.primary
                              : AppColors.secondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          l10n.hajjDay(day),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: provider.isOverridden
                                ? AppColors.primary
                                : AppColors.secondary,
                          ),
                        ),
                        const SizedBox(width: 3),
                        Icon(
                          Icons.swap_horiz_rounded,
                          size: 12,
                          color: provider.isOverridden
                              ? AppColors.primary
                              : AppColors.secondary,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // ── Day label pill ──────────────────────────────────────────────
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, Color(0xFF044E39)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                l10n.dhulHijjah(day),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                  letterSpacing: 0.4,
                ),
              ),
            ),
            const SizedBox(height: 14),

            // ── Ritual cards ────────────────────────────────────────────────
            if (rituals.isEmpty)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.outline),
                ),
                child: Center(
                  child: Text(
                    l10n.noRituals,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ),
              )
            else
              ...rituals.map((r) => _RitualCard(ritual: r)),

            // ── View All button ─────────────────────────────────────────────
            const SizedBox(height: 8),
            InkWell(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ManasikGuidePage()),
              ),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 13),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.3),
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.menu_book_rounded,
                      size: 15,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      l10n.viewAll,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      size: 13,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// ─── Individual ritual card ───────────────────────────────────────────────────
class _RitualCard extends StatelessWidget {
  final ManasikRitual ritual;
  const _RitualCard({required this.ritual});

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
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(color: color.withValues(alpha: 0.15)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: IntrinsicHeight(
          child: Row(
            children: [
              // Accent stripe
              Container(width: 4, color: color),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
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
                          // Time badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              timeOfDay.split('–').first.trim(),
                              style: TextStyle(
                                color: color,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Description
                      Text(
                        description,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                          height: 1.45,
                        ),
                      ),
                      // Deep-link button
                      if (ritual.linkedSiteId != null) ...[
                        const SizedBox(height: 8),
                        GestureDetector(
                          onTap: () => _navigateToSite(context),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.directions_bus_rounded,
                                size: 12,
                                color: color,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                l10n.checkTransport,
                                style: TextStyle(
                                  color: color,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(width: 2),
                              Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 9,
                                color: color,
                              ),
                            ],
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
