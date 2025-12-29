import 'package:flutter/material.dart';
import '../../../data/models/surah_model.dart';
import '../../../data/models/ayat_model.dart';
import '../../../data/services/api_service.dart';

class QuranProvider with ChangeNotifier {
  List<SurahModel> _surahs = [];
  List<AyatModel> _ayats = [];

  List<SurahModel> get surahs => _surahs;
  List<AyatModel> get ayats => _ayats;

  Future<void> loadSurahList() async {
    _surahs = await ApiService.fetchSurahList();
    notifyListeners();
  }

  Future<void> loadAyatBySurah(int surahNumber) async {
    _ayats = await ApiService.fetchAyatBySurah(surahNumber);
    notifyListeners();
  }
}
