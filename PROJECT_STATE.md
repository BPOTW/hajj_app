# Project State: Hajj Companion (Bus Navigator Pivot)

## Current Phase: Phase 11 (Hajj Bus Navigator Pivot)

### Completed Features
- **Phase 1-6**: Core UI, Prayer Times, and Multi-lingual support (English/Urdu).
- **Phase 11: Bus Navigator Pivot**:
    - **Architecture Cleanup**: Removed multi-tab navigation, Map page, and Routes page. App is now focused on the Home Screen as the primary dashboard.
    - **Prayer Integration**: Linked Prayer Status card directly to the full Prayer Times schedule.
    - **Bus Transport Hub**: Rebuilt `SiteTransportPage` as a dedicated Hajj Bus tracking center.
        - **Full Route Mapping**: Visualizes entire bus routes (e.g., Mina to Arafat) as polylines with all intermediate stops.
        - **Nearest Station Routing**: Automatically detects and draws a walking path to the closest boarding point from the user's location.
        - **Live Bus/Train Schedules**: Implemented real-time arrival countdowns and automatic schedule rotation. Upgraded frequency to 6 minutes, set active operational window (4:00 AM to 12:00 AM Midnight), and added a custom "Service Closed" display state when offline.
        - **Premium Card Upgrades**: Completely redesigned station distance, walking path, and schedule cards with dynamic borders, pulsing live badges, and left-edge accents.
    - **Premium Dashboard Redesign**:
        - **Custom Welcome Headers**: Created custom transparent appbar and layered emerald top gradient panels with multilingual greeting strings.
        - **Glassmorphic Floating Search**: Implemented soft-shadow search cards with active-focus color states and zone-tinted vertical stripes in result lists.
        - **Dynamic Pulse Voice Card**: Designed high-end `VoiceActionCard` animations that draw double-ripple rings when active listening is triggered, with built-in action helper text.
        - **Interactive Prayer Timeline**: Integrated horizontal linear indicators tracking elapsed time since last prayer, complete with color warning alerts under 30 minutes.
        - **Zone-Themed Key Sites Grid**: Custom color-coded holy sites grid (Arafat gold sand, Muzdalifah indigo night, Mina emerald valley) with left vertical stripes.
    - **Data Layer Refactor**: Implemented `bus_data.dart` with high-fidelity route coordinates, active window checking, and dynamic 6-minute frequency.
    - **Localization**: Added Urdu, Arabic, Turkish, French, Indonesian, and Bengali support for the new "Service Closed" schedule state, and generated localizations with `flutter gen-l10n`.
    - **Cleanup**: Deleted over 15 obsolete files and folders related to the previous multi-purpose architecture.
    - **Saudi & Hajj Emergency Contacts**:
        - Integrated a premium, horizontal scrolling, custom-themed Emergency Contacts Hub on the home screen.
        - Installed and configured `url_launcher` to handle platform-native telephone dialing.
        - Crafted gorgeous HSL color gradients matching each emergency entity (Security, Red Crescent, Health, Hajj Ministry, Civil Defense).
        - Engineered an interactive, glassmorphic "Confirm Call" dialog to prevent accidental clicks.
        - Handled full localization for all emergency entity names and subtitles across all 7 supported languages (English, Urdu, Arabic, Turkish, French, Bengali, Indonesian).
        - Successfully verified zero compiler issues or warnings in the new code.
    - **Chronological Hajj Manasik Guide & Simulation Override Suite**:
        - Created `ManasikRitual` data model detailing canonical Hajj rituals from Day 8 to Day 13 (Dhul-Hijjah).
        - Designed a dynamic `ManasikProvider` featuring automatic Hajj day calculation based on calendar times and a robust "Hajj Day Override" tester mode.
        - Implemented the `HomeManasikSection` dashboard widget displaying filtered, active Hajj rituals on the home page, complete with a beautiful interactive Day Override Switcher button to cycle Days 8–13 for testing on the fly.
        - Built the full-screen `ManasikGuidePage` presenting a comprehensive guide of all Hajj rituals grouped chronologically by day headers with accent border themes.
        - Redesigned `KeySitesGrid` into a symmetrical, dense 3x3 station grid (3 columns instead of 2) with scaled down icons and responsive fonts to avoid overflow.
        - Compacted `PrayerStatusCard` vertical footprint, merging remaining time details into a single-line view and resolving a baseline layout render constraint exception.
        - Solved the `VoiceActionCard` pulsing soundwaves layout overflow issue by converting animated outer ripple containers to absolute positioned children with unconstrained overflow.
        - **Hajj Manasik Multilingual Localization**:
            - Developed a centralized `ManasikLocalizations` dictionary with translated titles, descriptions, and times for all 15 Hajj rituals.
            - Handled full translation in all 7 supported languages: English, Urdu, Arabic, Turkish, French, Bengali, and Indonesian.
            - Appended all necessary UI localization keys across all 7 `.arb` files and compiled using `flutter gen-l10n` successfully.
            - Integrated translations directly into `HomeManasikSection` and `ManasikGuidePage`.
- **Maps Key Integration**: Built a dynamic injection script in `build.gradle.kts` to automatically pass the `GOOGLE_MAPS_API_KEY` from `.env` to `local.properties` at build time, ensuring keys are never hardcoded in version control.
- **Voice Command & Microphone Listening Optimizations**:
    - Fixed the location matching algorithm in `LocationMatcher` to sort phrases by length descending before executing contains-matching, preventing sub-phrases like "meen" from overriding more specific matches like "meena 2".
    - Upgraded `VoiceService` configuration by extending `listenFor` to 60 seconds (listening as long as speaking) and set `pauseFor` to 5 seconds of silence before turning off.
- **Interactive Train Route Overview Page**:
    - Created a separate, highly polished `RouteStationsPage` containing a comprehensive interactive vertical station timeline.
    - The selected station in the timeline pulses dynamically in emerald green, with neutral gray nodes representing other stations.
    - Tapping any station in the timeline dynamically updates the focus and recalculates the "Previous" and "Next" stations on the fly.
    - Calculated dynamic walking distances from the user's live coordinates for all stations in the timeline.
    - Linked the "Next Station" card on the `SiteTransportPage` to the `RouteStationsPage` with a slide-up transition, passing the current station to pre-select it instantly.
    - Localized all UI labels ("Route Overview", "Previous Station", "Route Stations", etc.) in English, Urdu, Arabic, Turkish, French, Bengali, and Indonesian.
    - **Hajj 2026 Auto-Detection Alignment**:
        - Shifted the chronological reference start date in `ManasikProvider` from June 4, 2025 to **May 25, 2026** (8th of Dhul-Hijjah 1447 AH).
        - Upgraded the algorithm to align Gregorian date differences at midnight, guaranteeing clean daily transitions exactly at local midnight.
### Next Steps
- **Functional Search**: Implement bus route and site search on the Home Screen.
- **Persistent Locale**: Save the user's language preference using `shared_preferences`.
- **iOS Configuration**: Setup Maps SDK and permissions for iOS.

