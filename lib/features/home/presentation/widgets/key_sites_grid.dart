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
      _SiteGridItem(id: 'arafat_1', name: l10n.arafat1, info: 'Station 1', icon: Icons.landscape_rounded),
      _SiteGridItem(id: 'arafat_2', name: l10n.arafat2, info: 'Station 2', icon: Icons.landscape_outlined),
      _SiteGridItem(id: 'arafat_3', name: l10n.arafat3, info: 'Station 3', icon: Icons.landscape_outlined),
      _SiteGridItem(id: 'muzdalifah_1', name: l10n.muzdalifah1, info: 'Station 1', icon: Icons.nightlight_round),
      _SiteGridItem(id: 'muzdalifah_2', name: l10n.muzdalifah2, info: 'Station 2', icon: Icons.nightlight_outlined),
      _SiteGridItem(id: 'muzdalifah_3', name: l10n.muzdalifah3, info: 'Station 3', icon: Icons.nightlight_outlined),
      _SiteGridItem(id: 'mina_1', name: l10n.mina1, info: 'Station 1', icon: Icons.holiday_village_rounded),
      _SiteGridItem(id: 'mina_2', name: l10n.mina2, info: 'Station 2', icon: Icons.holiday_village_outlined),
      _SiteGridItem(id: 'jamarat', name: l10n.jamarat, info: 'Main Station', icon: Icons.architecture_rounded),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.3,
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
  _SiteGridItem({required this.id, required this.name, required this.info, required this.icon});
}

class _GridTile extends StatelessWidget {
  final _SiteGridItem item;
  const _GridTile({required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        try {
          final site = kHajjSites.firstWhere((s) => s.id == item.id);
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => SiteTransportPage(site: site)),
          );
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Information for ${item.name} coming soon!')),
          );
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.outline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(item.icon, color: AppColors.primary, size: 20),
            ),
            const SizedBox(height: 8),
            Text(
              item.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              item.info,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
