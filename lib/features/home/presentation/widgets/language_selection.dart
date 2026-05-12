import 'package:flutter/material.dart';
import 'package:hajj_app/providers/locale_provider.dart';
import 'package:provider/provider.dart';

class LanguageSelection extends StatelessWidget {
  const LanguageSelection({super.key});

  @override
  Widget build(BuildContext context) {
    final localeProvider = Provider.of<LocaleProvider>(context);
    final Map<String, String> languagesMap = {
      'en': 'Eng',
      'ur': 'Urd',
      'ar': 'Ara',
      'tr': 'Tur',
      'fr': 'Fra',
      'bn': 'Ben',
      'id': 'Ind',
    };

    final currentLanguage = languagesMap[localeProvider.locale.languageCode] ?? 'Eng';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(50),
      ),
      child: Center(
        child: DropdownButton<String>(
          borderRadius: BorderRadius.circular(20),
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
          underline: const SizedBox(),
          value: currentLanguage,
          items: languagesMap.values
              .map(
                (language) => DropdownMenuItem(
                  value: language,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text(language),
                  ),
                ),
              )
              .toList(),
          onChanged: (value) {
            if (value != null) {
              final selectedCode = languagesMap.entries
                  .firstWhere((entry) => entry.value == value)
                  .key;
              localeProvider.setLocale(Locale(selectedCode));
            }
          },
        ),
      ),
    );
  }
}
