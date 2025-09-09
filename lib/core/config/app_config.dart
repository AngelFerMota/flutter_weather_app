import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static const String _apiKeyKey = 'OPENWEATHER_API_KEY';
  static const String _baseUrlKey = 'API_BASE_URL';
  static const String _defaultCityKey = 'DEFAULT_CITY';
  static const String _refreshIntervalKey = 'WEATHER_REFRESH_INTERVAL_MINUTES';

  /// Get API key from environment or dart-define
  static String get apiKey {
    // Try dart-define first, then .env file
    const dartDefineKey = String.fromEnvironment(_apiKeyKey);
    if (dartDefineKey.isNotEmpty) {
      return dartDefineKey;
    }
    
    final envKey = dotenv.env[_apiKeyKey];
    if (envKey != null && envKey.isNotEmpty) {
      return envKey;
    }
    
    throw Exception(
      'OpenWeatherMap API key not found. Please set $_apiKeyKey in .env file or use --dart-define.',
    );
  }

  /// Base URL for OpenWeatherMap API
  static String get baseUrl {
    const dartDefineUrl = String.fromEnvironment(_baseUrlKey);
    if (dartDefineUrl.isNotEmpty) {
      return dartDefineUrl;
    }
    
    return dotenv.env[_baseUrlKey] ?? 'https://api.openweathermap.org/data/2.5';
  }

  /// Default city to show when location is not available
  static String get defaultCity {
    const dartDefineCity = String.fromEnvironment(_defaultCityKey);
    if (dartDefineCity.isNotEmpty) {
      return dartDefineCity;
    }
    
    return dotenv.env[_defaultCityKey] ?? 'Madrid';
  }

  /// Weather refresh interval in minutes
  static int get refreshIntervalMinutes {
    const dartDefineInterval = String.fromEnvironment(_refreshIntervalKey);
    if (dartDefineInterval.isNotEmpty) {
      return int.tryParse(dartDefineInterval) ?? 30;
    }
    
    final envInterval = dotenv.env[_refreshIntervalKey];
    if (envInterval != null) {
      return int.tryParse(envInterval) ?? 30;
    }
    
    return 30;
  }

  /// Check if we're in debug mode
  static bool get isDebug => kDebugMode;

  /// Check if API key is configured
  static bool get hasApiKey {
    try {
      return apiKey.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
