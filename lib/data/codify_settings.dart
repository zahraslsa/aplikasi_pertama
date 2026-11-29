import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CodifySettingsController extends ChangeNotifier {
  CodifySettingsController._();

  static final CodifySettingsController instance = CodifySettingsController._();

  static const _darkModeKey = 'codify.settings.darkMode';
  static const _soundEffectsKey = 'codify.settings.soundEffects';

  ThemeMode _themeMode = ThemeMode.light;
  bool _soundEffectsEnabled = true;

  ThemeMode get themeMode => _themeMode;
  bool get soundEffectsEnabled => _soundEffectsEnabled;

  Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    _themeMode = preferences.getBool(_darkModeKey) == true
        ? ThemeMode.dark
        : ThemeMode.light;
    _soundEffectsEnabled = preferences.getBool(_soundEffectsKey) ?? true;
    notifyListeners();
  }

  Future<void> setDarkMode(bool enabled) async {
    final preferences = await SharedPreferences.getInstance();
    if (!await preferences.setBool(_darkModeKey, enabled)) {
      throw StateError('Pengaturan tema tidak berhasil disimpan.');
    }
    _themeMode = enabled ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  Future<void> setSoundEffectsEnabled(bool enabled) async {
    final preferences = await SharedPreferences.getInstance();
    if (!await preferences.setBool(_soundEffectsKey, enabled)) {
      throw StateError('Pengaturan efek suara tidak berhasil disimpan.');
    }
    _soundEffectsEnabled = enabled;
    notifyListeners();
  }

  Future<void> playClick() async {
    if (!_soundEffectsEnabled) {
      return;
    }
    try {
      await SystemSound.play(SystemSoundType.click);
    } catch (_) {
      // Some platforms and widget tests do not provide a system click sound.
    }
  }
}
