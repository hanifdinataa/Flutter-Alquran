import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class QiblahProvider with ChangeNotifier {
  bool isLoading = true;

  QiblahProvider() {
    initQiblah();
  }

  Future<void> initQiblah() async {
    final status = await Permission.locationWhenInUse.request();
    if (status.isGranted) {
      isLoading = false;
    }
    notifyListeners();
  }
}
