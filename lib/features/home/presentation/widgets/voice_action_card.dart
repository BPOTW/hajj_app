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
        final bool isListening = voiceService.isListening;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          width: double.infinity,
          height: 155,
          decoration: BoxDecoration(
            gradient: isListening
                ? const LinearGradient(
                    colors: [Color(0xFFD4AF37), Color(0xFFB89118)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : const LinearGradient(
                    colors: [AppColors.primary, Color(0xFF0F766E)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: isListening
                    ? const Color(0xFFD4AF37).withValues(alpha: 0.35)
                    : AppColors.primary.withValues(alpha: 0.15),
                blurRadius: 16,
                offset: const Offset(0, 6),
                spreadRadius: isListening ? 2 : 0,
              ),
            ],
          ),
          child: Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Stack(
                children: [
                  // Decorative Geometric background circles
                  Positioned(
                    right: -20,
                    top: -20,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.04),
                      ),
                    ),
                  ),
                  Positioned(
                    left: -40,
                    bottom: -30,
                    child: Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.03),
                      ),
                    ),
                  ),

                  // Main Interactive Layer
                  Material(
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
                                    final localSite = LocationMatcher.match(
                                      words,
                                    );
                                    if (localSite != null) {
                                      _navigateToSite(context, localSite);
                                      return;
                                    }

                                    // Use Gemini AI if local fails
                                    voiceService.setProcessing(true);
                                    try {
                                      final stationId =
                                          await AiService.extractStationId(
                                            words,
                                          );
                                      if (!context.mounted) return;
                                      if (stationId != null) {
                                        final aiSite = kHajjSites.firstWhere(
                                          (s) => s.id == stationId,
                                        );
                                        _navigateToSite(context, aiSite);
                                      } else {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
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
                      borderRadius: BorderRadius.circular(24),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 36,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _ListeningPulseCircle(
                              isListening: isListening,
                              child: Container(
                                width: 52,
                                height: 52,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: isLoading
                                      ? const SizedBox(
                                          width: 24,
                                          height: 24,
                                          child: CircularProgressIndicator(
                                            color: AppColors.primary,
                                            strokeWidth: 3,
                                          ),
                                        )
                                      : Icon(
                                          isListening
                                              ? Icons.graphic_eq_rounded
                                              : Icons.mic_rounded,
                                          color: isListening
                                              ? const Color(0xFFB89118)
                                              : AppColors.primary,
                                          size: 26,
                                        ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              isLoading
                                  ? "Analyzing request..."
                                  : isListening
                                  ? "Listening..."
                                  : l10n.tapToSpeak,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                letterSpacing: 0.3,
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (voiceService.lastWords.isNotEmpty && !isLoading)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                ),
                                child: Text(
                                  '"${voiceService.lastWords}"',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontStyle: FontStyle.italic,
                                    fontSize: 11,
                                  ),
                                ),
                              )
                            else
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  "Try: \"Take me to Mina 1\" or \"Search Jamarat\"",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 0.3,
                                  ),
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
          ),
        );
      },
    );
  }
}

class _ListeningPulseCircle extends StatefulWidget {
  final bool isListening;
  final Widget child;
  const _ListeningPulseCircle({required this.isListening, required this.child});

  @override
  State<_ListeningPulseCircle> createState() => _ListeningPulseCircleState();
}

class _ListeningPulseCircleState extends State<_ListeningPulseCircle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );
    if (widget.isListening) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant _ListeningPulseCircle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isListening && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.isListening && _controller.isAnimating) {
      _controller.stop();
      _controller.reset();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            if (widget.isListening) ...[
              Positioned(
                width: 52 + (60 * _controller.value),
                height: 52 + (60 * _controller.value),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(
                      alpha: 0.22 * (1.0 - _controller.value),
                    ),
                  ),
                ),
              ),
              Positioned(
                width: 52 + (30 * _controller.value),
                height: 52 + (30 * _controller.value),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(
                      alpha: 0.32 * (1.0 - _controller.value),
                    ),
                  ),
                ),
              ),
            ],
            widget.child,
          ],
        );
      },
    );
  }
}
