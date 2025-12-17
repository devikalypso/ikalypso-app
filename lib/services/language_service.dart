import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageService extends ChangeNotifier {
  static const String _languageKey = 'selected_language';
  
  Locale _currentLocale = const Locale('en', 'US');
  
  Locale get currentLocale => _currentLocale;
  
  // Supported locales
  static const List<Locale> supportedLocales = [
    Locale('en', 'US'), // English
    Locale('es', 'ES'), // Spanish
    Locale('fr', 'FR'), // French
    Locale('de', 'DE'), // German
    Locale('it', 'IT'), // Italian
    Locale('pt', 'PT'), // Portuguese
    Locale('zh', 'CN'), // Chinese
    Locale('ja', 'JP'), // Japanese
  ];
  
  // Language names mapping
  static const Map<String, Map<String, String>> languageNames = {
    'en': {'name': 'English', 'native': 'English'},
    'es': {'name': 'Spanish', 'native': 'Español'},
    'fr': {'name': 'French', 'native': 'Français'},
    'de': {'name': 'German', 'native': 'Deutsch'},
    'it': {'name': 'Italian', 'native': 'Italiano'},
    'pt': {'name': 'Portuguese', 'native': 'Português'},
    'zh': {'name': 'Chinese', 'native': '中文'},
    'ja': {'name': 'Japanese', 'native': '日本語'},
  };
  
  // Flag emojis mapping
  static const Map<String, String> flagEmojis = {
    'en': '🇺🇸',
    'es': '🇪🇸',
    'fr': '🇫🇷',
    'de': '🇩🇪',
    'it': '🇮🇹',
    'pt': '🇵🇹',
    'zh': '🇨🇳',
    'ja': '🇯🇵',
  };
  
  LanguageService() {
    _loadLanguage();
  }
  
  Future<void> _loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final languageCode = prefs.getString(_languageKey);
    
    if (languageCode != null) {
      // Find the locale from supported locales
      final locale = supportedLocales.firstWhere(
        (locale) => locale.languageCode == languageCode,
        orElse: () => const Locale('en', 'US'),
      );
      _currentLocale = locale;
      notifyListeners();
    }
  }
  
  Future<void> changeLanguage(Locale locale) async {
    if (_currentLocale != locale) {
      _currentLocale = locale;
      notifyListeners();
      
      // Save to preferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languageKey, locale.languageCode);
    }
  }
  
  String getCurrentLanguageName() {
    return languageNames[_currentLocale.languageCode]?['name'] ?? 'English';
  }
  
  String getCurrentLanguageNative() {
    return languageNames[_currentLocale.languageCode]?['native'] ?? 'English';
  }
  
  String getCurrentFlagEmoji() {
    return flagEmojis[_currentLocale.languageCode] ?? '🇺🇸';
  }
}
