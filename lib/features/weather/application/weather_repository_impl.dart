import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/errors/app_exception.dart';
import '../data/dtos/weather_dto.dart';
import '../data/models/weather.dart';
import '../data/weather_api.dart';
import '../domain/repositories.dart';

/// Implementation of WeatherRepository
class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherApi _weatherApi;

  WeatherRepositoryImpl(this._weatherApi);

  @override
  Future<Weather> getWeatherByCity(String cityName) async {
    try {
      final dto = await _weatherApi.getCurrentWeatherByCity(cityName);
      return _mapCurrentWeatherDtoToEntity(dto);
    } catch (e) {
      if (e is WeatherApiException || e is NetworkException) {
        rethrow;
      }
      throw WeatherApiException('Failed to get weather data', e.toString());
    }
  }

  @override
  Future<Weather> getWeatherByCoordinates(double latitude, double longitude) async {
    try {
      final dto = await _weatherApi.getCurrentWeatherByCoordinates(
        latitude: latitude,
        longitude: longitude,
      );
      return _mapCurrentWeatherDtoToEntity(dto);
    } catch (e) {
      if (e is WeatherApiException || e is NetworkException) {
        rethrow;
      }
      throw WeatherApiException('Failed to get weather data', e.toString());
    }
  }

  @override
  Future<WeatherForecast> getForecastByCity(String cityName) async {
    try {
      final dto = await _weatherApi.getForecastByCity(cityName);
      return _mapForecastDtoToEntity(dto);
    } catch (e) {
      if (e is WeatherApiException || e is NetworkException) {
        rethrow;
      }
      throw WeatherApiException('Failed to get forecast data', e.toString());
    }
  }

  @override
  @override
  Future<WeatherForecast> getForecastByCoordinates(double latitude, double longitude) async {
    try {
      final dto = await _weatherApi.getForecastByCoordinates(
        latitude: latitude,
        longitude: longitude,
      );
      return _mapForecastDtoToEntity(dto);
    } catch (e) {
      if (e is WeatherApiException || e is NetworkException) {
        rethrow;
      }
      throw WeatherApiException('Failed to get forecast data', e.toString());
    }
  }

  /// Map CurrentWeatherDto to Weather entity
  Weather _mapCurrentWeatherDtoToEntity(CurrentWeatherDto dto) {
    return Weather(
      cityName: dto.name,
      country: dto.sys.country ?? '',
      latitude: dto.coord.lat,
      longitude: dto.coord.lon,
      temperature: dto.main.temp,
      feelsLike: dto.main.feelsLike,
      minTemperature: dto.main.tempMin,
      maxTemperature: dto.main.tempMax,
      humidity: dto.main.humidity,
      pressure: dto.main.pressure,
      windSpeed: dto.wind.speed,
      windDirection: dto.wind.deg,
      weatherCondition: dto.weather.first.main,
      weatherDescription: dto.weather.first.description,
      weatherIcon: dto.weather.first.icon,
      visibility: dto.visibility,
      cloudiness: dto.clouds.all,
      dateTime: DateTime.fromMillisecondsSinceEpoch(dto.dt * 1000),
      sunrise: dto.sys.sunrise != null 
          ? DateTime.fromMillisecondsSinceEpoch(dto.sys.sunrise! * 1000)
          : null,
      sunset: dto.sys.sunset != null 
          ? DateTime.fromMillisecondsSinceEpoch(dto.sys.sunset! * 1000)
          : null,
    );
  }

  /// Map ForecastDto to WeatherForecast entity
  WeatherForecast _mapForecastDtoToEntity(ForecastDto dto) {
    final items = dto.list.map((item) => ForecastItem(
      dateTime: DateTime.fromMillisecondsSinceEpoch(item.dt * 1000),
      temperature: item.main.temp,
      minTemperature: item.main.tempMin,
      maxTemperature: item.main.tempMax,
      weatherCondition: item.weather.first.main,
      weatherDescription: item.weather.first.description,
      weatherIcon: item.weather.first.icon,
      humidity: item.main.humidity,
      windSpeed: item.wind.speed,
      precipitationProbability: item.pop,
    )).toList();

    return WeatherForecast(
      cityName: dto.city.name,
      country: dto.city.country,
      items: items,
    );
  }
}

/// Implementation of LocationRepository
class LocationRepositoryImpl implements LocationRepository {
  @override
  Future<Coordinates> getCurrentLocation() async {
    final serviceEnabled = await isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw const LocationException(
        'Location services are disabled',
        'Please enable location services to use this feature.',
      );
    }

    final hasPermission = await hasLocationPermission();
    if (!hasPermission) {
      final permissionGranted = await requestLocationPermission();
      if (!permissionGranted) {
        throw const LocationException(
          'Location permission denied',
          'Please grant location permission to use this feature.',
        );
      }
    }

    try {
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 10),
      );

      return Coordinates(
        latitude: position.latitude,
        longitude: position.longitude,
      );
    } catch (e) {
      throw LocationException(
        'Failed to get current location',
        e.toString(),
      );
    }
  }

  @override
  Future<bool> hasLocationPermission() async {
    final permission = await Geolocator.checkPermission();
    return permission == LocationPermission.always ||
           permission == LocationPermission.whileInUse;
  }

  @override
  Future<bool> requestLocationPermission() async {
    final permission = await Geolocator.requestPermission();
    return permission == LocationPermission.always ||
           permission == LocationPermission.whileInUse;
  }

  @override
  Future<bool> isLocationServiceEnabled() async {
    return Geolocator.isLocationServiceEnabled();
  }
}

/// Implementation of SettingsRepository
class SettingsRepositoryImpl implements SettingsRepository {
  final SharedPreferences _prefs;

  SettingsRepositoryImpl(this._prefs);

  static const String _currentCityKey = 'current_city';
  static const String _currentLocationLatKey = 'current_location_lat';
  static const String _currentLocationLonKey = 'current_location_lon';
  static const String _themeModeKey = 'theme_mode';
  static const String _localeKey = 'locale';

  @override
  Future<String?> getCurrentCity() async {
    return _prefs.getString(_currentCityKey);
  }

  @override
  Future<void> setCurrentCity(String city) async {
    await _prefs.setString(_currentCityKey, city);
  }

  @override
  Future<void> clearCurrentCity() async {
    await _prefs.remove(_currentCityKey);
  }

  @override
  Future<List<double>?> getCurrentLocation() async {
    final lat = _prefs.getDouble(_currentLocationLatKey);
    final lon = _prefs.getDouble(_currentLocationLonKey);
    if (lat != null && lon != null) {
      return [lat, lon];
    }
    return null;
  }

  @override
  Future<void> setCurrentLocation(List<double> location) async {
    await _prefs.setDouble(_currentLocationLatKey, location[0]);
    await _prefs.setDouble(_currentLocationLonKey, location[1]);
  }

  @override
  Future<void> clearCurrentLocation() async {
    await _prefs.remove(_currentLocationLatKey);
    await _prefs.remove(_currentLocationLonKey);
  }

  @override
  Future<String?> getThemeMode() async {
    return _prefs.getString(_themeModeKey);
  }

  @override
  Future<void> setThemeMode(String themeMode) async {
    await _prefs.setString(_themeModeKey, themeMode);
  }

  @override
  Future<String?> getLocale() async {
    return _prefs.getString(_localeKey);
  }

  @override
  Future<void> setLocale(String locale) async {
    await _prefs.setString(_localeKey, locale);
  }
}
