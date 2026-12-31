import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/date_utils.dart';
import 'app_strings.dart';

/// The two languages of SemSaver.
enum AppLanguage {
  en('en', 'English'),
  ms('ms', 'Bahasa Melayu');

  final String code;

  /// Name shown in the language picker (always in its own language).
  final String nativeName;
  const AppLanguage(this.code, this.nativeName);

  Locale get locale => Locale(code);

  static AppLanguage fromCode(String? code) => code == 'ms' ? ms : en;

  /// First launch: a phone set to Malay opens in Bahasa Melayu,
  /// any other phone language opens in English.
  static AppLanguage fromDevice(Locale deviceLocale) => fromCode(deviceLocale.languageCode);
}

/// Holds the chosen language and saves it on the phone
/// (shared_preferences), so it also works before logging in.
class LanguageProvider extends ChangeNotifier {
  static const storageKey = 'app_language';

  AppLanguage _language;
  LanguageProvider(this._language) {
    _apply(_language);
  }

  AppLanguage get language => _language;
  Locale get locale => _language.locale;
  bool get isMalay => _language == AppLanguage.ms;

  /// Reads the saved choice, or follows the phone language the first time.
  static Future<LanguageProvider> load() async {
    String? saved;
    try {
      final prefs = await SharedPreferences.getInstance();
      saved = prefs.getString(storageKey);
    } catch (e) {
      debugPrint('[SemSaver] Could not read the saved language: $e');
    }
    final language =
        saved == null ? AppLanguage.fromDevice(PlatformDispatcher.instance.locale) : AppLanguage.fromCode(saved);
    return LanguageProvider(language);
  }

  Future<void> setLanguage(AppLanguage language) async {
    if (language == _language) return;
    _language = language;
    _apply(language);
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(storageKey, language.code);
    } catch (e) {
      // Not critical: the app still switches now, it just will not remember.
      debugPrint('[SemSaver] Could not save the language: $e');
    }
  }

  /// Text outside widgets (dates, notifications, error messages) reads these.
  static void _apply(AppLanguage language) {
    S.current = language == AppLanguage.ms ? S.ms : S.en;
    AppDates.malay = language == AppLanguage.ms;
  }
}
