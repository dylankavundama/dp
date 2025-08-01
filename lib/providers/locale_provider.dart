// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class LocaleProvider extends ChangeNotifier {
//   Locale _locale;

//   LocaleProvider(this._locale);

//   Locale get locale => _locale;

//   Future<void> setLocale(Locale newLocale) async {
//     if (_locale.languageCode == newLocale.languageCode) return;
    
//     _locale = newLocale;
    
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('languageCode', newLocale.languageCode);
    
//     // Force la notification même si le widget n'écoute pas explicitement
//     notifyListeners();
//   }
// }