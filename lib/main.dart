import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hajj_app/l10n/app_localizations.dart';
import 'core/config/app_config.dart';
import 'core/theme/app_theme.dart';
import 'features/home/presentation/pages/home_screen.dart';
import 'providers/prayer_provider.dart';
import 'providers/locale_provider.dart';
import 'providers/location_provider.dart';
import 'core/services/voice_service.dart';
import 'providers/manasik_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppConfig.load();
  runApp(
    MultiProvider(
      providers: [
        // LocationProvider must come first so PrayerServices can depend on it.
        ChangeNotifierProvider(create: (_) => LocationProvider()..startTracking()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => VoiceService()),
        ChangeNotifierProvider(create: (_) => ManasikProvider()),

        // PrayerServices updates its prayer times whenever LocationProvider
        // reports a new GPS fix (real or mock).
        ChangeNotifierProxyProvider<LocationProvider, PrayerServices>(
          create: (_) => PrayerServices()..getPrayerTimings(),
          update: (_, locationProvider, prayerServices) {
            final pos = locationProvider.currentPosition;
            prayerServices!.updateLocation(pos?.latitude, pos?.longitude);
            return prayerServices;
          },
        ),
      ],
      child: const HajjApp(),
    ),
  );
}


class HajjApp extends StatelessWidget {
  const HajjApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LocaleProvider>(
      builder: (context, localeProvider, child) {
        return MaterialApp(
          title: 'Hajj Companion',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          locale: localeProvider.locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: const HomeScreen(),
        );
      },
    );
  }
}
