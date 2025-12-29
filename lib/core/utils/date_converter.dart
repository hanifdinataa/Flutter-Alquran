import 'package:intl/intl.dart';

class DateConverter {
  static String formatToTime(String time) {
    try {
      final dt = DateFormat("HH:mm").parse(time);
      return DateFormat("hh:mm a").format(dt);
    } catch (e) {
      return time;
    }
  }

  static String formatToDate(DateTime date) {
    return DateFormat("EEEE, d MMMM yyyy", 'id_ID').format(date);
  }
}
