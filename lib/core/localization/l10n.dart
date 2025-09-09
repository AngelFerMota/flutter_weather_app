import 'package:flutter/material.dart';

/// App localization setup and configuration
class AppLocalizations {
  static const Locale english = Locale('en');
  static const Locale spanish = Locale('es');
  
  static const List<Locale> supportedLocales = [
    english,
    spanish,
  ];

  /// Delegate for app localizations
  static const LocalizationsDelegate<void> delegate = 
      _AppLocalizationsDelegate();
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<void> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLocalizations.supportedLocales
        .map((l) => l.languageCode)
        .contains(locale.languageCode);
  }

  @override
  Future<void> load(Locale locale) async {
    // App-specific localization loading will be handled by flutter_localizations
    return;
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<void> old) => false;
}
