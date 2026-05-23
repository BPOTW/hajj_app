import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:hajj_app/core/theme/app_colors.dart';
import 'package:hajj_app/l10n/app_localizations.dart';

class EmergencyContact {
  final String id;
  final String number;
  final String nameKey; // key for fallback
  final IconData icon;
  final List<Color> gradientColors;
  final String defaultName;
  final String defaultDesc;

  const EmergencyContact({
    required this.id,
    required this.number,
    required this.nameKey,
    required this.icon,
    required this.gradientColors,
    required this.defaultName,
    required this.defaultDesc,
  });
}

class EmergencyContactsSection extends StatelessWidget {
  const EmergencyContactsSection({super.key});

  static const List<EmergencyContact> _contacts = [
    EmergencyContact(
      id: 'security',
      number: '911',
      nameKey: 'unifiedEmergency',
      icon: Icons.security_rounded,
      gradientColors: [Color(0xFFE53935), Color(0xFFB71C1C)],
      defaultName: 'Security & Police',
      defaultDesc: 'Unified Emergency Services',
    ),
    EmergencyContact(
      id: 'ambulance',
      number: '997',
      nameKey: 'redCrescent',
      icon: Icons.medical_services_rounded,
      gradientColors: [Color(0xFFFF5252), Color(0xFFFF1744)],
      defaultName: 'Red Crescent',
      defaultDesc: 'Ambulance & Medical Rescue',
    ),
    EmergencyContact(
      id: 'health',
      number: '937',
      nameKey: 'healthMinistry',
      icon: Icons.health_and_safety_rounded,
      gradientColors: [Color(0xFF009688), Color(0xFF004D40)],
      defaultName: 'Ministry of Health',
      defaultDesc: '24/7 Medical Consultations',
    ),
    EmergencyContact(
      id: 'hajj_ministry',
      number: '920002814',
      nameKey: 'hajjMinistry',
      icon: Icons.mosque_rounded,
      gradientColors: [Color(0xFFFFA000), Color(0xFFFF6F00)],
      defaultName: 'Hajj Ministry Support',
      defaultDesc: 'Pilgrim Enquiries & Assistance',
    ),
    EmergencyContact(
      id: 'fire',
      number: '998',
      nameKey: 'civilDefense',
      icon: Icons.local_fire_department_rounded,
      gradientColors: [Color(0xFFFF5722), Color(0xFFD84315)],
      defaultName: 'Civil Defense',
      defaultDesc: 'Fire Emergencies & Rescue',
    ),
  ];

  Future<void> _makePhoneCall(BuildContext context, EmergencyContact contact, String localizedName) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: contact.number,
    );

    // Show a premium confirmation dialog to avoid accidental calls
    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Warning icon banner
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: contact.gradientColors[0].withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    contact.icon,
                    color: contact.gradientColors[0],
                    size: 40,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Confirm Call',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 12),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.4,
                    ),
                    children: [
                      const TextSpan(text: 'Are you sure you want to dial '),
                      TextSpan(
                        text: '${contact.number} ($localizedName)',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const TextSpan(text: '?\nStandard local call rates may apply.'),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          side: BorderSide(color: Colors.grey.shade300),
                        ),
                        onPressed: () => Navigator.of(context).pop(false),
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: contact.gradientColors,
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () => Navigator.of(context).pop(true),
                          child: const Text(
                            'Call Now',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );

    if (confirm == true) {
      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Could not place call to ${contact.number}'),
              backgroundColor: Colors.redAccent,
            ),
          );
        }
      }
    }
  }

  // Get dynamic localizations safely
  String _getLocalizedName(BuildContext context, EmergencyContact contact) {
    final l10n = AppLocalizations.of(context)!;
    switch (contact.id) {
      case 'security':
        return l10n.unifiedEmergency;
      case 'ambulance':
        return l10n.redCrescent;
      case 'health':
        return l10n.healthMinistry;
      case 'hajj_ministry':
        return l10n.hajjMinistry;
      case 'fire':
        return l10n.civilDefense;
      default:
        return contact.defaultName;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.emergencyTitle,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.emergencySubtitle,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.red.withValues(alpha: 0.2),
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.phone_in_talk_rounded,
                      color: Colors.red,
                      size: 13,
                    ),
                    SizedBox(width: 4),
                    Text(
                      "24 HOURS",
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _contacts.length,
          itemBuilder: (context, index) {
            final contact = _contacts[index];
            final String name = _getLocalizedName(context, contact);

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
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
                border: Border.all(
                  color: contact.gradientColors[0].withValues(alpha: 0.12),
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: IntrinsicHeight(
                  child: Row(
                    children: [
                      // Left vertical accent stripe
                      Container(
                        width: 4.5,
                        color: contact.gradientColors[0],
                      ),
                      Expanded(
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            onTap: () => _makePhoneCall(context, contact, name),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Row(
                                children: [
                                  // Leading Icon circle
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: contact.gradientColors[0].withValues(alpha: 0.1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      contact.icon,
                                      color: contact.gradientColors[0],
                                      size: 22,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  // Title & Description
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.textPrimary,
                                            fontSize: 14,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          contact.defaultDesc,
                                          style: const TextStyle(
                                            color: AppColors.textSecondary,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  // Call Badge with gradient
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: contact.gradientColors,
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      borderRadius: BorderRadius.circular(30),
                                      boxShadow: [
                                        BoxShadow(
                                          color: contact.gradientColors[0].withValues(alpha: 0.25),
                                          blurRadius: 6,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.phone_rounded,
                                          color: Colors.white,
                                          size: 12,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          contact.number,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w900,
                                            fontSize: 12,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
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
        ),
      ],
    );
  }
}
