import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  AppConfig._();

  static Future<void> load() async {
    await dotenv.load(fileName: '.env');
  }

  static String get mapsApiKey => dotenv.env['GOOGLE_MAPS_API_KEY'] ?? '';

  static String get geminiApiKey => dotenv.env['GEMINI_API_KEY'] ?? '';
}
