import 'package:shared_preferences/shared_preferences.dart';

class RiwayatHelper {
  static const _keySurah = 'last_surah';
  static const _keyAyat = 'last_ayat';

  static Future<void> save(int surah, int ayat) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keySurah, surah);
    await prefs.setInt(_keyAyat, ayat);
  }

  static Future<Map<String, int>> get() async {
    final prefs = await SharedPreferences.getInstance();
    final surah = prefs.getInt(_keySurah) ?? 1;
    final ayat = prefs.getInt(_keyAyat) ?? 1;
    return {'surah': surah, 'ayat': ayat};
  }
}
