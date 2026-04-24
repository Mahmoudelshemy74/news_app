import 'package:flutter/material.dart';
import 'package:news_app/utils/shared_preferences_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppConfigProvider extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;
  void changeThemeMode(ThemeMode newTheme) async {
    if (themeMode == newTheme) {
      return;
    } else {
      themeMode = newTheme;
    }
    notifyListeners();
    final pref = await SharedPreferences.getInstance();
    pref.setBool(
      SharedPreferencesKeys.isDark.value,
      themeMode == ThemeMode.dark,
    );
  }

  void toggleThemeMode() {
    if (themeMode == ThemeMode.light) {
      changeThemeMode(ThemeMode.dark);
    } else {
      changeThemeMode(ThemeMode.light);
    }
  }

  bool get isDark => themeMode == ThemeMode.dark;

  String locale = 'en';
  void changeLocale(String newLocale) async {
    if (locale == newLocale) {
      return;
    } else {
      locale = newLocale;
    }
    notifyListeners();
    final pref = await SharedPreferences.getInstance();
    pref.setString(SharedPreferencesKeys.locale.value, locale);
  }

  void toggleLocale() {
    if (locale == 'en') {
      changeLocale('ar');
    } else {
      changeLocale('en');
    }
  }

  bool get isEn => locale == 'en';
}
