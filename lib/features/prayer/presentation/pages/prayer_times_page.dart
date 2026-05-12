import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../providers/prayer_provider.dart';
import '../../../../core/theme/app_colors.dart';

class PrayerTimesPage extends StatelessWidget {
  const PrayerTimesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prayer Times'),
        centerTitle: true,
      ),
      body: Consumer<PrayerServices>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return Column(
            children: [
              _buildNextPrayerCard(context, provider),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(24),
                  itemCount: provider.prayers.length,
                  separatorBuilder: (_, _i) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final prayer = provider.prayers[index];
                    final isNext = provider.next?.name == prayer.name;
                    return _buildPrayerTile(context, prayer, isNext);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildNextPrayerCard(BuildContext context, PrayerServices provider) {
    final next = provider.next;
    if (next == null) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'NEXT PRAYER',
            style: TextStyle(
              color: Colors.white70,
              letterSpacing: 2,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            next.name,
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            next.time,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.secondary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            'Remaining: ${provider.remaining}',
            style: const TextStyle(color: Colors.white, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerTile(BuildContext context, PrayerModal prayer, bool isNext) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isNext ? AppColors.secondary : AppColors.outline,
          width: isNext ? 2 : 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            prayer.name,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: isNext ? FontWeight.bold : FontWeight.normal,
                  color: isNext ? AppColors.primary : AppColors.textPrimary,
                ),
          ),
          Text(
            prayer.time,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: isNext ? FontWeight.bold : FontWeight.normal,
                  color: isNext ? AppColors.secondary : AppColors.textSecondary,
                ),
          ),
        ],
      ),
    );
  }
}
