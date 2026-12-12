import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesPlugin {
  static Future<SharedPreferences> _getPrefs() async {
    return await SharedPreferences.getInstance();
  }

  static Future<void> setString(
      {required String key, required String value}) async {
    final prefs = await _getPrefs();

    await prefs.setString(key, value);
  }

  static Future<String> getString({required String key}) async {
    final prefs = await _getPrefs();

    return prefs.getString(key) ?? "";
  }

  static Future<void> setInt({required String key, required int value}) async {
    final prefs = await _getPrefs();

    await prefs.setInt(key, value);
  }

  static Future<int> getInt({required String key}) async {
    final prefs = await _getPrefs();

    return prefs.getInt(key) ?? 0;
  }

  static Future<void> setBool(
      {required String key, required bool value}) async {
    final prefs = await _getPrefs();

    await prefs.setBool(key, value);
  }

  static Future<bool> getBool({required String key}) async {
    final prefs = await _getPrefs();

    return prefs.getBool(key) ?? false;
  }
}
