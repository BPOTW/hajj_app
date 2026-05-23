import 'package:flutter/material.dart';

class ManasikRitual {
  final String id;
  final String title;
  final String description;
  final String timeOfDay; // e.g. "After Fajr", "Daytime", "After Sunset"
  final int day; // Hajj day number (8–13)
  final IconData icon;
  final Color accentColor;
  final String? linkedSiteId; // optional deep-link to transport page

  const ManasikRitual({
    required this.id,
    required this.title,
    required this.description,
    required this.timeOfDay,
    required this.day,
    required this.icon,
    required this.accentColor,
    this.linkedSiteId,
  });
}

/// Canonical list of Hajj rituals for Days 8–13 (Dhul-Hijjah)
const List<ManasikRitual> kManasikRituals = [
  // ── Day 8: Yawm al-Tarwiyah ───────────────────────────────────────────────
  ManasikRitual(
    id: 'd8_ihram',
    title: 'Enter Ihram',
    description:
        'Put on Ihram garments, make the intention (Niyyah) for Hajj, and recite Talbiyah. Pilgrims begin the sacred state of Ihram from the Miqat.',
    timeOfDay: 'Morning – after Fajr',
    day: 8,
    icon: Icons.self_improvement_rounded,
    accentColor: Color(0xFF1B5E20),
    linkedSiteId: null,
  ),
  ManasikRitual(
    id: 'd8_mina',
    title: 'Proceed to Mina',
    description:
        'Travel to Mina and spend the entire day and night there. Pray Dhuhr, Asr, Maghrib, Isha and Fajr of the next day in Mina (shortened but not combined).',
    timeOfDay: 'After Fajr – night in Mina',
    day: 8,
    icon: Icons.directions_walk_rounded,
    accentColor: Color(0xFF2E7D32),
    linkedSiteId: 'mina_1',
  ),

  // ── Day 9: Yawm al-Arafah ────────────────────────────────────────────────
  ManasikRitual(
    id: 'd9_arafat',
    title: 'Wuquf at Arafat',
    description:
        'The pinnacle of Hajj. Move to the plain of Arafat after sunrise and stand in supplication until sunset. This is the most important pillar of Hajj.',
    timeOfDay: 'After sunrise until sunset',
    day: 9,
    icon: Icons.landscape_rounded,
    accentColor: Color(0xFFF9A825),
    linkedSiteId: 'arafat_1',
  ),
  ManasikRitual(
    id: 'd9_muzdalifah',
    title: 'Proceed to Muzdalifah',
    description:
        'After sunset leave Arafat for Muzdalifah. Pray Maghrib and Isha combined there. Collect 49–70 pebbles for the Rami (stoning). Spend the night in open worship.',
    timeOfDay: 'After sunset – overnight',
    day: 9,
    icon: Icons.nightlight_round,
    accentColor: Color(0xFF283593),
    linkedSiteId: 'muzdalifah_1',
  ),

  // ── Day 10: Yawm al-Nahr (Eid al-Adha) ──────────────────────────────────
  ManasikRitual(
    id: 'd10_rami',
    title: 'Rami — Stone Jamrat al-Aqabah',
    description:
        'After Fajr in Muzdalifah, proceed to Mina and throw 7 pebbles at Jamrat al-Aqabah (the largest Jamrah), saying "Allahu Akbar" with each throw.',
    timeOfDay: 'After Fajr – before noon',
    day: 10,
    icon: Icons.architecture_rounded,
    accentColor: Color(0xFFBF360C),
    linkedSiteId: 'jamarat',
  ),
  ManasikRitual(
    id: 'd10_sacrifice',
    title: 'Hady — Animal Sacrifice',
    description:
        "Offer the Hady (sacrificial animal) in commemoration of Prophet Ibrahim's sacrifice. This is mandatory for Hajj al-Tamattu and Qiran pilgrims.",
    timeOfDay: 'After Rami',
    day: 10,
    icon: Icons.volunteer_activism_rounded,
    accentColor: Color(0xFF880E4F),
    linkedSiteId: null,
  ),
  ManasikRitual(
    id: 'd10_halq',
    title: 'Halq or Taqseer — Hair Shaving',
    description:
        'Men shave (Halq) or shorten (Taqseer) their hair; women cut a fingertip-length. This releases the pilgrim from most Ihram restrictions.',
    timeOfDay: 'After sacrifice',
    day: 10,
    icon: Icons.content_cut_rounded,
    accentColor: Color(0xFF4A148C),
    linkedSiteId: null,
  ),
  ManasikRitual(
    id: 'd10_tawaf_ifadah',
    title: 'Tawaf al-Ifadah',
    description:
        'Perform 7 circuits around the Kaaba (Tawaf al-Ifadah) — a pillar of Hajj. Follow with Sa\'i between Safa and Marwa if not already done.',
    timeOfDay: 'Same day – any time before midnight',
    day: 10,
    icon: Icons.mosque_rounded,
    accentColor: Color(0xFF006064),
    linkedSiteId: null,
  ),
  ManasikRitual(
    id: 'd10_mina_return',
    title: 'Return to Mina',
    description:
        'Return to Mina and spend the Tashriq nights (11th and 12th at minimum). Staying in Mina during these nights is Wajib (mandatory).',
    timeOfDay: 'Evening',
    day: 10,
    icon: Icons.holiday_village_rounded,
    accentColor: Color(0xFF33691E),
    linkedSiteId: 'mina_2',
  ),

  // ── Day 11: First day of Tashriq ──────────────────────────────────────────
  ManasikRitual(
    id: 'd11_rami',
    title: 'Rami — Stone All Three Jamarat',
    description:
        'After Zawal (midday), stone all three Jamarat — Sughra, Wusta, and Aqabah — with 7 pebbles each (21 total). Make du\'a after each of the first two.',
    timeOfDay: 'After Zawal (midday)',
    day: 11,
    icon: Icons.architecture_rounded,
    accentColor: Color(0xFFBF360C),
    linkedSiteId: 'jamarat',
  ),
  ManasikRitual(
    id: 'd11_mina_stay',
    title: 'Stay the Night in Mina',
    description:
        'Remain in Mina overnight. Spend the time in dhikr, Quran recitation and du\'a. The night of Mina is a blessed time for worship.',
    timeOfDay: 'Overnight in Mina',
    day: 11,
    icon: Icons.dark_mode_rounded,
    accentColor: Color(0xFF1A237E),
    linkedSiteId: 'mina_1',
  ),

  // ── Day 12: Second day of Tashriq ─────────────────────────────────────────
  ManasikRitual(
    id: 'd12_rami',
    title: 'Rami — Stone All Three Jamarat',
    description:
        'Repeat stoning of all three Jamarat (21 pebbles total) after Zawal. Pilgrims who wish to leave early (Nafar Awwal) may depart Mina before sunset.',
    timeOfDay: 'After Zawal (midday)',
    day: 12,
    icon: Icons.architecture_rounded,
    accentColor: Color(0xFFBF360C),
    linkedSiteId: 'jamarat',
  ),
  ManasikRitual(
    id: 'd12_nafar',
    title: 'Nafar Awwal (Early Departure) — Optional',
    description:
        'Those who complete stoning before sunset may leave Mina on this day (Nafar Awwal). Those who stay receive extra reward and must stone on Day 13.',
    timeOfDay: 'Before sunset',
    day: 12,
    icon: Icons.directions_bus_rounded,
    accentColor: Color(0xFF37474F),
    linkedSiteId: 'mina_2',
  ),

  // ── Day 13: Third day of Tashriq ──────────────────────────────────────────
  ManasikRitual(
    id: 'd13_rami',
    title: 'Rami — Final Stoning (Day 13)',
    description:
        'For those who stayed (Nafar Thani), perform the final stoning of all three Jamarat (21 pebbles) after Zawal, then depart Mina.',
    timeOfDay: 'After Zawal (midday)',
    day: 13,
    icon: Icons.architecture_rounded,
    accentColor: Color(0xFFBF360C),
    linkedSiteId: 'jamarat',
  ),
  ManasikRitual(
    id: 'd13_tawaf_wada',
    title: "Tawaf al-Wada' — Farewell Tawaf",
    description:
        "The last act before leaving Makkah. Perform 7 circuits around the Ka'bah as a farewell. Obligatory for all pilgrims except menstruating women.",
    timeOfDay: 'Before departing Makkah',
    day: 13,
    icon: Icons.mosque_rounded,
    accentColor: Color(0xFF006064),
    linkedSiteId: null,
  ),
];
