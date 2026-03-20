import 'package:flutter/material.dart';

class L10n {
  static const List<Locale> supportedLocales = [
    Locale('pt', 'BR'), // Português Brasileiro
    Locale('en', ''),    // Inglês
  ];

  static const String defaultLocaleCode = 'pt_BR';

  static Locale getDefaultLocale() {
    return const Locale('pt', 'BR');
  }

  static String getLanguageName(String languageCode) {
    switch (languageCode) {
      case 'pt':
        return 'Português';
      case 'en':
        return 'English';
      default:
        return 'Português';
    }
  }

  static String getLanguageCode(String languageName) {
    switch (languageName) {
      case 'Português':
        return 'pt';
      case 'English':
        return 'en';
      default:
        return 'pt';
    }
  }
} 