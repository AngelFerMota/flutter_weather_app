import '../data/models/weather.dart';

/// Repository interface for weather data
abstract class WeatherRepository {
  /// Get current weather for a specific city
  Future<Weather> getWeatherByCity(String cityName);

  /// Get current weather for specific coordinates
  Future<Weather> getWeatherByCoordinates(double latitude, double longitude);

  /// Get weather forecast for a specific city
  Future<WeatherForecast> getForecastByCity(String cityName);

  /// Get weather forecast for specific coordinates
  Future<WeatherForecast> getForecastByCoordinates(double latitude, double longitude);
}

/// Repository interface for location services
abstract class LocationRepository {
  /// Get current device location
  Future<Coordinates> getCurrentLocation();

  /// Check if location permission is granted
  Future<bool> hasLocationPermission();

  /// Request location permission
  Future<bool> requestLocationPermission();

  /// Check if location services are enabled
  Future<bool> isLocationServiceEnabled();
}

/// Repository interface for app settings
abstract class SettingsRepository {
  /// Get theme mode preference
  Future<String?> getThemeMode();

  /// Set theme mode preference
  Future<void> setThemeMode(String themeMode);

  /// Get locale preference
  Future<String?> getLocale();

  /// Set locale preference
  Future<void> setLocale(String locale);

  /// Get current city
  Future<String?> getCurrentCity();

  /// Set current city
  Future<void> setCurrentCity(String city);

  /// Clear current city
  Future<void> clearCurrentCity();

  /// Get current location
  Future<List<double>?> getCurrentLocation();

  /// Set current location
  Future<void> setCurrentLocation(List<double> location);

  /// Clear current location
  Future<void> clearCurrentLocation();
}
