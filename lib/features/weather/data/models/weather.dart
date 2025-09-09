import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather.freezed.dart';

/// Domain entity representing current weather data
@freezed
class Weather with _$Weather {
  const factory Weather({
    required String cityName,
    required String country,
    required double latitude,
    required double longitude,
    required double temperature,
    required double feelsLike,
    required double minTemperature,
    required double maxTemperature,
    required int humidity,
    required int pressure,
    required double windSpeed,
    required int windDirection,
    required String weatherCondition,
    required String weatherDescription,
    required String weatherIcon,
    required int visibility,
    required int cloudiness,
    required DateTime dateTime,
    required DateTime? sunrise,
    required DateTime? sunset,
  }) = _Weather;

  const Weather._();

  /// Get icon URL for weather condition
  String get iconUrl => 'https://openweathermap.org/img/wn/$weatherIcon@2x.png';

  /// Check if it's currently daytime
  bool get isDaytime {
    if (sunrise == null || sunset == null) return true;
    final now = DateTime.now();
    return now.isAfter(sunrise!) && now.isBefore(sunset!);
  }
}

/// Domain entity representing weather forecast item
@freezed
class ForecastItem with _$ForecastItem {
  const factory ForecastItem({
    required DateTime dateTime,
    required double temperature,
    required double minTemperature,
    required double maxTemperature,
    required String weatherCondition,
    required String weatherDescription,
    required String weatherIcon,
    required int humidity,
    required double windSpeed,
    required double precipitationProbability,
  }) = _ForecastItem;

  const ForecastItem._();

  /// Get icon URL for weather condition
  String get iconUrl => 'https://openweathermap.org/img/wn/$weatherIcon@2x.png';
}

/// Domain entity representing weather forecast
@freezed
class WeatherForecast with _$WeatherForecast {
  const factory WeatherForecast({
    required String cityName,
    required String country,
    required List<ForecastItem> items,
  }) = _WeatherForecast;

  const WeatherForecast._();

  /// Get daily forecast (one item per day)
  List<ForecastItem> get dailyForecast {
    final Map<String, ForecastItem> dailyItems = {};
    
    for (final item in items) {
      final dateKey = '${item.dateTime.year}-${item.dateTime.month}-${item.dateTime.day}';
      
      // Keep the item closest to midday for each day
      if (!dailyItems.containsKey(dateKey) || 
          (item.dateTime.hour - 12).abs() < (dailyItems[dateKey]!.dateTime.hour - 12).abs()) {
        dailyItems[dateKey] = item;
      }
    }
    
    return dailyItems.values.toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }
}

/// Domain entity for location coordinates
@freezed
class Coordinates with _$Coordinates {
  const factory Coordinates({
    required double latitude,
    required double longitude,
  }) = _Coordinates;
}
