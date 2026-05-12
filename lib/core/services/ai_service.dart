import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:hajj_app/core/config/app_config.dart';
import 'package:hajj_app/features/map/data/hajj_sites.dart';

class AiService {
  static final GenerativeModel _model = GenerativeModel(
    model: 'gemini-2.5-flash-lite',
    apiKey: AppConfig.geminiApiKey,
  );

  static Future<String?> extractStationId(String transcript) async {
    final stations = kHajjSites
        .map((s) => '${s.id}: ${s.name} (${s.zone})')
        .join('\n');

    final prompt =
        '''
You are a Hajj navigation assistant. The user is trying to find a station. 
Based on their transcript, identify which station they want to go to.
Even if the transcription has spelling mistakes (e.g., "meena" instead of "Mina"), find the best match.

Available Stations:
$stations

User Transcript: "$transcript"

Respond ONLY with the station ID (e.g., "arafat_1") or "null" if no match is found.
''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      final text = response.text?.trim().toLowerCase();

      if (text == null || text == 'null') return null;

      return kHajjSites.any((s) => s.id == text) ? text : null;
    } catch (e) {
      print('AiService Error: $e');
      return null;
    }
  }
}
