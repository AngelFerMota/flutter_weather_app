import 'package:intl/intl.dart';

/// Utility class for formatting various data types
class Formatters {
  /// Format temperature with degree symbol
  static String temperature(double temperature) {
    return '${temperature.round()}°';
  }

  /// Format temperature with unit
  static String temperatureWithUnit(double temperature) {
    return '${temperature.round()}°C';
  }

  /// Format wind speed
  static String windSpeed(double speed) {
    return '${speed.toStringAsFixed(1)} m/s';
  }

  /// Format humidity percentage
  static String humidity(int humidity) {
    return '$humidity%';
  }

  /// Format pressure
  static String pressure(int pressure) {
    return '$pressure hPa';
  }

  /// Format visibility
  static String visibility(int visibility) {
    if (visibility >= 1000) {
      return '${(visibility / 1000).toStringAsFixed(1)} km';
    }
    return '$visibility m';
  }

  /// Format date and time
  static String dateTime(DateTime dateTime) {
    return DateFormat('MMM dd, HH:mm').format(dateTime);
  }

  /// Format date only
  static String date(DateTime date) {
    return DateFormat('MMM dd').format(date);
  }

  /// Format time only
  static String time(DateTime time) {
    return DateFormat('HH:mm').format(time);
  }

  /// Format day of week
  static String dayOfWeek(DateTime date) {
    return DateFormat('EEEE').format(date);
  }

  /// Format short day of week
  static String shortDayOfWeek(DateTime date) {
    return DateFormat('EEE').format(date);
  }

  /// Capitalize first letter of each word
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    
    return text
        .split(' ')
        .map((word) => word.isEmpty 
            ? word 
            : word[0].toUpperCase() + word.substring(1).toLowerCase())
        .join(' ');
  }

  /// Convert wind direction from degrees to cardinal direction
  static String windDirection(int degrees) {
    const directions = [
      'N', 'NNE', 'NE', 'ENE',
      'E', 'ESE', 'SE', 'SSE',
      'S', 'SSW', 'SW', 'WSW',
      'W', 'WNW', 'NW', 'NNW'
    ];
    
    final index = ((degrees + 11.25) / 22.5).floor() % 16;
    return directions[index];
  }

  /// Format UV index with description
  static String uvIndex(double uv) {
    String description;
    if (uv <= 2) {
      description = 'Low';
    } else if (uv <= 5) {
      description = 'Moderate';
    } else if (uv <= 7) {
      description = 'High';
    } else if (uv <= 10) {
      description = 'Very High';
    } else {
      description = 'Extreme';
    }
    
    return '${uv.toStringAsFixed(1)} ($description)';
  }
}
