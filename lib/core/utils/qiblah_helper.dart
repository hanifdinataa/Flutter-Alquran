import 'package:flutter_qiblah/flutter_qiblah.dart';

class QiblahHelper {
  static Future<bool> checkSensorSupport() async {
    return await FlutterQiblah.androidDeviceSensorSupport();
  }

  static Stream<QiblahDirection> get directionStream {
    return FlutterQiblah.qiblahStream;
  }
}
