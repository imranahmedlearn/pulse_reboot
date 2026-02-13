import 'package:flutter/material.dart';
import 'translations.dart';

class LanguageProvider extends ChangeNotifier {
  String _currentLanguage = "en";

  String get currentLanguage => _currentLanguage;

  // ⭐ THIS is the method your LanguageSelector calls
  void setLanguage(String langCode) {
    _currentLanguage = langCode;
    notifyListeners(); // rebuilds all screens
  }

  // Translation lookup
  String tr(String key) {
    return AppTranslations.translations[_currentLanguage]?[key] ??
        AppTranslations.translations["en"]?[key] ??
        key;
  }

  // RTL / LTR support
  TextDirection get direction {
    return _currentLanguage == "ar"
        ? TextDirection.rtl
        : TextDirection.ltr;
  }
}
