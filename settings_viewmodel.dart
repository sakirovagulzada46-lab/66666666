// settings_viewmodel.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsViewModel extends ChangeNotifier {
  bool isDarkTheme = false;
  int launchCount = 0;

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    isDarkTheme = prefs.getBool('darkTheme') ?? false;

    launchCount = prefs.getInt('launchCount') ?? 0;

    launchCount++;

    await prefs.setInt('launchCount', launchCount);

    notifyListeners();
  }

  Future<void> changeTheme(bool value) async {
    isDarkTheme = value;

    notifyListeners();

    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('darkTheme', value);
  }
}
