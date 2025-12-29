import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static Future<void> saveLastRead(int surah, int ayat) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('last_surah', surah);
    await prefs.setInt('last_ayat', ayat);
  }

  static Future<Map<String, int>> getLastRead() async {
    final prefs = await SharedPreferences.getInstance();
    final surah = prefs.getInt('last_surah') ?? 1;
    final ayat = prefs.getInt('last_ayat') ?? 1;

    return {'surah': surah, 'ayat': ayat};
  }
}
