// settings_repository.dart
import 'package:shared_preferences/shared_preferences.dart';
import '../models/settings_model.dart';

class SettingsRepository {
  final SharedPreferences prefs;

  SettingsRepository({required this.prefs});

  static const String _themeKey = 'isDarkTheme';
  static const String _userNameKey = 'userName';
  static const String _showPhotosKey = 'showPhotos';

  Future<SettingsModel> loadSettings() async {
    try {
      final isDarkTheme = prefs.getBool(_themeKey) ?? false;
      final userName = prefs.getString(_userNameKey) ?? '';
      final showPhotos = prefs.getBool(_showPhotosKey) ?? false;

      return SettingsModel(
        isDarkTheme: isDarkTheme,
        userName: userName,
        showPhotos: showPhotos,
      );
    } catch (e) {
      return SettingsModel(
        isDarkTheme: false,
        userName: '',
        showPhotos: false,
      );
    }
  }

  Future<void> saveSettings(SettingsModel settings) async {
    try {
      await prefs.setBool(_themeKey, settings.isDarkTheme);
      await prefs.setString(_userNameKey, settings.userName);
      await prefs.setBool(_showPhotosKey, settings.showPhotos);
    } catch (e) {
      throw Exception('Ошибка сохранения настроек: $e');
    }
  }
}