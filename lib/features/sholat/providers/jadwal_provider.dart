import 'package:flutter/material.dart';
import '../../../data/models/jadwal_model.dart';
import '../../../data/services/api_service.dart';
import '../../../data/services/location_service.dart';

class JadwalProvider with ChangeNotifier {
  JadwalModel? jadwal;
  bool isLoading = true;

  JadwalProvider() {
    loadJadwal();
  }

  Future<void> loadJadwal() async {
    isLoading = true;
    notifyListeners();

    try {
      final location = await LocationService.getCurrentCity();
      jadwal = await ApiService.fetchJadwalSholat(location);
    } catch (e) {
      jadwal = null;
    }

    isLoading = false;
    notifyListeners();
  }
}
