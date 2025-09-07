import 'package:shared_preferences/shared_preferences.dart';
import '../models/settings_model.dart';

class SettingsRepository {
  static const String _settingsKey = 'app_settings';

  Future<SettingsModel> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_settingsKey);
    
    if (jsonString != null) {
      final map = Map<String, dynamic>.from(json.decode(jsonString));
      return SettingsModel.fromMap(map);
    }
    
    return SettingsModel(
      isDarkTheme: false,
      userName: '',
      showHints: false,
    );
  }

  Future<void> saveSettings(SettingsModel settings) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = json.encode(settings.toMap());
    await prefs.setString(_settingsKey, jsonString);
  }
}