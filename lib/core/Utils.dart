import 'package:intl/intl.dart';

class Utils {

  static String formattedDate(DateTime date) {
    return DateFormat.yMd().format(date);
  }

}