import 'package:flutter/material.dart';
import 'package:hajj_app/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../features/map/data/hajj_sites.dart';
import '../../../../features/transport/presentation/pages/site_transport_page.dart';

class KeySitesGrid extends StatelessWidget {
  const KeySitesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final List<_SiteGridItem> sites = [
      _SiteGridItem(
        id: 'arafat_1',
        name: l10n.arafat1,
        info: 'Station 1',
        icon: Icons.landscape_rounded,
      ),
      _SiteGridItem(
        id: 'arafat_2',
        name: l10n.arafat2,
        info: 'Station 2',
        icon: Icons.landscape_outlined,
      ),
      _SiteGridItem(
        id: 'arafat_3',
        name: l10n.arafat3,
        info: 'Station 3',
        icon: Icons.landscape_outlined,
      ),
      _SiteGridItem(
        id: 'muzdalifah_1',
        name: l10n.muzdalifah1,
        info: 'Station 1',
        icon: Icons.nightlight_round,
      ),
      _SiteGridItem(
        id: 'muzdalifah_2',
        name: l10n.muzdalifah2,
        info: 'Station 2',
        icon: Icons.nightlight_outlined,
      ),
      _SiteGridItem(
        id: 'muzdalifah_3',
        name: l10n.muzdalifah3,
        info: 'Station 3',
        icon: Icons.nightlight_outlined,
      ),
      _SiteGridItem(
        id: 'mina_1',
        name: l10n.mina1,
        info: 'Station 1',
        icon: Icons.holiday_village_rounded,
      ),
      _SiteGridItem(
        id: 'mina_2',
        name: l10n.mina2,
        info: 'Station 2',
        icon: Icons.holiday_village_outlined,
      ),
      _SiteGridItem(
        id: 'jamarat',
        name: l10n.jamarat,
        info: 'Main Station',
        icon: Icons.architecture_rounded,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.95,
      ),
      itemCount: sites.length,
      itemBuilder: (context, index) {
        final item = sites[index];
        return _GridTile(item: item);
      },
    );
  }
}

class _SiteGridItem {
  final String id;
  final String name;
  final String info;
  final IconData icon;
  _SiteGridItem({
    required this.id,
    required this.name,
    required this.info,
    required this.icon,
  });
}

class _GridTile extends StatelessWidget {
  final _SiteGridItem item;
  const _GridTile({required this.item});

  Color _getZoneColor(String id) {
    if (id.contains('arafat')) {
      return AppColors.secondary;
    } else if (id.contains('muzdalifah')) {
      return Colors.indigo;
    } else {
      return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color zoneColor = _getZoneColor(item.id);

    return InkWell(
      onTap: () {
        try {
          final site = kHajjSites.firstWhere((s) => s.id == item.id);
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => SiteTransportPage(site: site)),
          );
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Information for ${item.name} coming soon!'),
            ),
          );
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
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
          border: Border.all(color: zoneColor.withValues(alpha: 0.12)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: IntrinsicHeight(
            child: Row(
              children: [
                // Left accent stripe matching the transport details
                // Container(width: 4.5, color: zoneColor),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 8,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: zoneColor.withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                item.icon,
                                color: zoneColor,
                                size: 14,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: zoneColor.withValues(alpha: 0.06),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                item.info.split(' ').last,
                                style: TextStyle(
                                  color: zoneColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 9,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                            fontSize: 10.5,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          item.info,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 8.5,
                            fontWeight: FontWeight.w500,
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
    );
  }
}
