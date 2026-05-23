import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:hajj_app/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../providers/prayer_provider.dart';
import '../../../prayer/presentation/pages/prayer_times_page.dart';

class PrayerStatusCard extends StatelessWidget {
  const PrayerStatusCard({super.key});

  double _getProgressRatio(PrayerServices provider) {
    if (provider.current == null || provider.next == null) return 0.0;
    final now = DateTime.now();
    var startTime = provider.current!.dateTime;
    var endTime = provider.next!.dateTime;
    if (endTime.isBefore(now)) endTime = endTime.add(const Duration(days: 1));
    if (startTime.isAfter(endTime))
      startTime = startTime.subtract(const Duration(days: 1));
    if (startTime.isAfter(now))
      startTime = startTime.subtract(const Duration(days: 1));
    final total = endTime.difference(startTime).inSeconds;
    if (total <= 0) return 0.0;
    return (now.difference(startTime).inSeconds / total).clamp(0.0, 1.0);
  }

  bool _isNearNextPrayer(PrayerServices provider) {
    if (provider.next == null) return false;
    var target = provider.next!.dateTime;
    if (target.isBefore(DateTime.now()))
      target = target.add(const Duration(days: 1));
    return target.difference(DateTime.now()).inMinutes < 30;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Consumer<PrayerServices>(
      builder: (context, provider, child) {
        final currentTime = DateFormat('hh:mm a').format(DateTime.now());
        final double progress = _getProgressRatio(provider);
        final bool isNear = _isNearNextPrayer(provider);

        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
            border: Border.all(
              color: AppColors.secondary.withValues(alpha: 0.15),
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  // Container(width: 6, color: AppColors.secondary),
                  Expanded(
                    child: InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PrayerTimesPage(),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header row
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(5),
                                  decoration: BoxDecoration(
                                    color: AppColors.secondary.withValues(
                                      alpha: 0.12,
                                    ),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.access_time_filled_rounded,
                                    color: AppColors.secondary,
                                    size: 13,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  l10n.prayerTimes,
                                  style: const TextStyle(
                                    color: AppColors.secondary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                                const Spacer(),
                                if (provider.current != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withValues(
                                        alpha: 0.08,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      l10n.currentPrayer(
                                        provider.current!.name,
                                      ),
                                      style: const TextStyle(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                const SizedBox(width: 6),
                                const Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  size: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),

                            // Time row
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  currentTime,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textPrimary,
                                    fontSize: 24,
                                    letterSpacing: -0.5,
                                  ),
                                ),
                                const Spacer(),
                                if (provider.next != null)
                                  Row(
                                    children: [
                                      if (isNear)
                                        const Icon(
                                          Icons.warning_amber_rounded,
                                          color: Colors.redAccent,
                                          size: 14,
                                        ),
                                      if (isNear) const SizedBox(width: 3),
                                      Text(
                                        "${l10n.nextPrayer(provider.next!.name)} • ${provider.remaining}",
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600,
                                          color: isNear
                                              ? Colors.redAccent
                                              : AppColors.textSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),

                            // Progress bar
                            if (provider.next != null &&
                                provider.current != null) ...[
                              Row(
                                children: [
                                  Text(
                                    provider.current!.name,
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: AppColors.textSecondary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    provider.next!.time,
                                    style: const TextStyle(
                                      fontSize: 10,
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  value: progress,
                                  minHeight: 5,
                                  backgroundColor: AppColors.outline.withValues(
                                    alpha: 0.6,
                                  ),
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                        AppColors.secondary,
                                      ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
