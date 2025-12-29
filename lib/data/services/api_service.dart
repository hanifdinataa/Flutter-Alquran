import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/surah_model.dart';
import '../models/ayat_model.dart';
import '../../core/config/api_config.dart';

class ApiService {
  static Future<List<SurahModel>> fetchSurahList() async {
    final response = await http.get(Uri.parse('${ApiConfig.baseQuran}surah'));
    final data = jsonDecode(response.body);
    final List list = data['data'];

    return list.map((json) => SurahModel.fromJson(json)).toList();
  }

  static Future<List<AyatModel>> fetchAyatBySurah(int surahNumber) async {
    final response = await http.get(Uri.parse('${ApiConfig.baseQuran}surah/$surahNumber'));
    final data = jsonDecode(response.body);
    final List list = data['data']['verses'];

    return list.map((json) => AyatModel.fromJson(json)).toList();
  }
}
