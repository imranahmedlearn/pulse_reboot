import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../localization/language_provider.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LanguageProvider>(context);

    // Visible names mapped to language codes
    final Map<String, String> languageMap = {
      "NZ English": "en",
      "NZ Te Reo Māori": "mi",
      "العربية": "ar",
      "हिंदी": "hi",
      "中文": "zh",
    };

    // Reverse lookup: code → visible name
    final String selectedName = languageMap.entries
        .firstWhere((entry) => entry.value == provider.currentLanguage)
        .key;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedName,
          dropdownColor: const Color(0xFF0A1A2F),
          icon: const Icon(Icons.language, color: Colors.white),
          style: const TextStyle(color: Colors.white),
          items: languageMap.keys.map((lang) {
            return DropdownMenuItem(
              value: lang,
              child: Row(
                children: [
                  if (lang == selectedName)
                    const Icon(Icons.check, color: Colors.white, size: 18),
                  if (lang == selectedName) const SizedBox(width: 8),
                  Text(lang, style: const TextStyle(color: Colors.white)),
                ],
              ),
            );
          }).toList(),
          onChanged: (value) {
            if (value == null) return;

            final code = languageMap[value]!;

            // Update provider language
            provider.setLanguage(code);
          },
        ),
      ),
    );
  }
}
