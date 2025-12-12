import 'package:intl/intl.dart';

class Constants {
  static String formatDateVN(DateTime dateStr) {
    String datepare = dateStr.toIso8601String().split('T')[0];
    try {
      DateTime date = DateTime.parse(datepare);
      return "${date.day}/${date.month}";
    } catch (e) {
      return datepare;
    }
  }

  static String getDayOfWeek(DateTime dateStr) {
    String datepare = dateStr.toIso8601String().split('T')[0];
    DateTime date = DateTime.parse(datepare);
    switch (date.weekday) {
      case 1:
        return "Thứ 2";
      case 2:
        return "Thứ 3";
      case 3:
        return "Thứ 4";
      case 4:
        return "Thứ 5";
      case 5:
        return "Thứ 6";
      case 6:
        return "Thứ 7";
      case 7:
        return "Chủ Nhật";
      default:
        return "";
    }
  }

  static String removeDiacritics(String str) {
    String cleanCity = str.toLowerCase();
    const vietnamese = {
      'a': 'áàảãạăắằẳẵặâấầẩẫậ',
      'd': 'đ',
      'e': 'éèẻẽẹêếềểễệ',
      'i': 'íìỉĩị',
      'o': 'óòỏõọôốồổỗộơớờởỡợ',
      'u': 'úùủũụưứừửữự',
      'y': 'ýỳỷỹỵ',
    };
    vietnamese.forEach((key, value) {
      for (int i = 0; i < value.length; i++) {
        cleanCity = cleanCity.replaceAll(value[i], key);
      }
    });
    cleanCity = cleanCity.replaceAll('thanh pho', '');
    cleanCity = cleanCity.replaceAll('thành phố', '');
    return cleanCity.trim();
  }

  static String getTemperature(double temp, bool isCelsius) {
    if (isCelsius) {
      return "${temp.round()}°C";
    } else {
      final tempF = (temp * 1.8) + 32;
      return "${tempF.round()}°F";
    }
  }

  static String getWindSpeed(double speed, bool isMs) {
    if (isMs) {
      return "$speed m/s";
    } else {
      final speedKmh = speed * 3.6;
      return "${speedKmh.toStringAsFixed(1)} km/h";
    }
  }

  static String getTime(DateTime time, bool is24h) {
    if (is24h) {
      return DateFormat('HH:mm').format(time);
    } else {
      return DateFormat('h:mm a').format(time);
    }
  }

  static bool isDangerousWeather(String condition) {
    const dangerousConditions = [
      'Thunderstorm',
      'Tornado',
      'Squall',
      'Ash', 'Dust', 'Sand',
      'Heavy rain',
    ];

    return dangerousConditions.contains(condition);
  }
}