import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hajj_app/l10n/app_localizations.dart';
import 'package:hajj_app/core/services/voice_service.dart';
import 'package:hajj_app/core/services/ai_service.dart';
import 'package:hajj_app/core/utils/location_matcher.dart';
import 'package:hajj_app/features/map/data/hajj_sites.dart';
import 'package:hajj_app/features/transport/presentation/pages/site_transport_page.dart';
import '../../../../core/theme/app_colors.dart';

class VoiceActionCard extends StatelessWidget {
  const VoiceActionCard({super.key});

  void _navigateToSite(BuildContext context, HajjSite site) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => SiteTransportPage(site: site)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Consumer<VoiceService>(
      builder: (context, voiceService, _) {
        final bool isLoading = voiceService.isProcessing;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: double.infinity,
          height: 140,
          decoration: BoxDecoration(
            color: voiceService.isListening
                ? AppColors.secondary
                : AppColors.primary,
            borderRadius: BorderRadius.circular(15),
            boxShadow: voiceService.isListening
                ? [
                    BoxShadow(
                      color: AppColors.secondary.withValues(alpha: 0.4),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ]
                : [],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: isLoading
                  ? null
                  : () async {
                      if (voiceService.isListening) {
                        await voiceService.stopListening();
                      } else {
                        await voiceService.startListening(
                          onResult: (words) async {
                            // Try Local Matcher first (Fast & Offline)
                            final localSite = LocationMatcher.match(words);
                            if (localSite != null) {
                              _navigateToSite(context, localSite);
                              return;
                            }

                            // Use Gemini AI if local fails
                            voiceService.setProcessing(true);
                            try {
                              final stationId =
                                  await AiService.extractStationId(words);
                              if (stationId != null) {
                                final aiSite = kHajjSites.firstWhere(
                                  (s) => s.id == stationId,
                                );
                                _navigateToSite(context, aiSite);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "Could not find station for: '$words'",
                                    ),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              }
                            } finally {
                              voiceService.setProcessing(false);
                            }
                          },
                        );
                      }
                    },
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: isLoading
                            ? const SizedBox(
                                width: 32,
                                height: 32,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 3,
                                ),
                              )
                            : Icon(
                                voiceService.isListening
                                    ? Icons.graphic_eq_rounded
                                    : Icons.mic_rounded,
                                color: Colors.white,
                                size: 32,
                              ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        isLoading
                            ? "Analyzing request..."
                            : voiceService.isListening
                            ? "Listening..."
                            : l10n.tapToSpeak,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      if (voiceService.lastWords.isNotEmpty && !isLoading)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          child: Text(
                            '"${voiceService.lastWords}"',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontStyle: FontStyle.italic,
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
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
