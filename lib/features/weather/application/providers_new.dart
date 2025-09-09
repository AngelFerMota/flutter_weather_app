import 'dart:async';

import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/config/app_config.dart';
import '../data/models/weather.dart';
import '../data/weather_api.dart';
import '../domain/repositories.dart';
import 'weather_repository_impl.dart';

part 'providers_new.g.dart';

// =============================================================================
// Infrastructure Providers
// =============================================================================

@riverpod
SharedPreferences sharedPreferences(SharedPreferencesRef ref) {
  throw UnimplementedError();
}

@riverpod
WeatherApi weatherApi(WeatherApiRef ref) {
  return WeatherApi(
    baseUrl: AppConfig.apiBaseUrl,
    apiKey: AppConfig.apiKey,
  );
}

@riverpod
WeatherRepository weatherRepository(WeatherRepositoryRef ref) {
  return WeatherRepositoryImpl(
    api: ref.read(weatherApiProvider),
  );
}

@riverpod
SettingsRepository settingsRepository(SettingsRepositoryRef ref) {
  return SettingsRepositoryImpl(
    prefs: ref.read(sharedPreferencesProvider),
  );
}

// =============================================================================
// Settings Providers
// =============================================================================

@riverpod
class AppThemeMode extends _$AppThemeMode {
  @override
  Future<ThemeMode> build() async {
    final repository = ref.read(settingsRepositoryProvider);
    final savedTheme = await repository.getThemeMode();
    
    switch (savedTheme) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final repository = ref.read(settingsRepositoryProvider);
    final themeString = mode.toString().split('.').last;
    await repository.setThemeMode(themeString);
    state = AsyncValue.data(mode);
  }
}

@riverpod
class AppLocale extends _$AppLocale {
  @override
  Future<Locale> build() async {
    final repository = ref.read(settingsRepositoryProvider);
    final savedLocale = await repository.getLocale();
    
    if (savedLocale == null) {
      // Get system locale
      final systemLocale = WidgetsBinding.instance.platformDispatcher.locale;
      const supportedLocales = [Locale('en'), Locale('es')];
      
      // Check if system locale is supported
      if (supportedLocales.any((locale) => locale.languageCode == systemLocale.languageCode)) {
        return systemLocale;
      }
      return const Locale('en');
    }
    return Locale(savedLocale);
  }

  Future<void> setLocale(Locale locale) async {
    final repository = ref.read(settingsRepositoryProvider);
    await repository.setLocale(locale.languageCode);
    state = AsyncValue.data(locale);
  }
}

// =============================================================================
// Location Providers
// =============================================================================

@riverpod
class AppCurrentCity extends _$AppCurrentCity {
  @override
  Future<String?> build() async {
    final repository = ref.read(settingsRepositoryProvider);
    return await repository.getCurrentCity();
  }

  Future<void> setCurrentCity(String city) async {
    final repository = ref.read(settingsRepositoryProvider);
    await repository.setCurrentCity(city);
    state = AsyncValue.data(city);
  }

  Future<void> clearCurrentCity() async {
    final repository = ref.read(settingsRepositoryProvider);
    await repository.clearCurrentCity();
    state = const AsyncValue.data(null);
  }
}

@riverpod
class AppCurrentLocation extends _$AppCurrentLocation {
  @override
  Future<(double, double)?> build() async {
    final repository = ref.read(settingsRepositoryProvider);
    final location = await repository.getCurrentLocation();
    if (location != null && location.length == 2) {
      return (location[0], location[1]);
    }
    return null;
  }

  Future<void> setCurrentLocation(double lat, double lon) async {
    final repository = ref.read(settingsRepositoryProvider);
    await repository.setCurrentLocation([lat, lon]);
    state = AsyncValue.data((lat, lon));
  }

  Future<void> clearCurrentLocation() async {
    final repository = ref.read(settingsRepositoryProvider);
    await repository.clearCurrentLocation();
    state = const AsyncValue.data(null);
  }
}

// =============================================================================
// Weather Providers
// =============================================================================

@riverpod
class AppCurrentWeather extends _$AppCurrentWeather {
  @override
  Future<Weather?> build() async {
    final city = await ref.watch(appCurrentCityProvider.future);
    final location = await ref.watch(appCurrentLocationProvider.future);
    final repository = ref.read(weatherRepositoryProvider);

    if (city != null) {
      try {
        return await repository.getWeatherByCity(city);
      } catch (e) {
        // If city fails, try location
        if (location != null) {
          return await repository.getWeatherByCoordinates(location.$1, location.$2);
        }
        rethrow;
      }
    }

    if (location != null) {
      return await repository.getWeatherByCoordinates(location.$1, location.$2);
    }

    return null;
  }

  Future<void> refreshWeather() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final city = await ref.read(appCurrentCityProvider.future);
      final location = await ref.read(appCurrentLocationProvider.future);
      final repository = ref.read(weatherRepositoryProvider);

      if (city != null) {
        try {
          return await repository.getWeatherByCity(city);
        } catch (e) {
          // If city fails, try location
          if (location != null) {
            return await repository.getWeatherByCoordinates(location.$1, location.$2);
          }
          rethrow;
        }
      }

      if (location != null) {
        return await repository.getWeatherByCoordinates(location.$1, location.$2);
      }

      return null;
    });
  }
}

@riverpod
class AppWeatherForecast extends _$AppWeatherForecast {
  @override
  Future<WeatherForecast?> build() async {
    final city = await ref.watch(appCurrentCityProvider.future);
    final location = await ref.watch(appCurrentLocationProvider.future);
    final repository = ref.read(weatherRepositoryProvider);

    if (city != null) {
      try {
        return await repository.getForecastByCity(city);
      } catch (e) {
        // If city fails, try location
        if (location != null) {
          return await repository.getForecastByCoordinates(location.$1, location.$2);
        }
        rethrow;
      }
    }

    if (location != null) {
      return await repository.getForecastByCoordinates(location.$1, location.$2);
    }

    return null;
  }

  Future<void> refreshForecast() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      final city = await ref.read(appCurrentCityProvider.future);
      final location = await ref.read(appCurrentLocationProvider.future);
      final repository = ref.read(weatherRepositoryProvider);

      Weather? forecast;
      if (city != null) {
        try {
          forecast = await repository.getForecastByCity(city);
        } catch (e) {
          // If city fails, try location
          if (location != null) {
            forecast = await repository.getForecastByCoordinates(location.$1, location.$2);
          } else {
            rethrow;
          }
        }
      } else if (location != null) {
        forecast = await repository.getForecastByCoordinates(location.$1, location.$2);
      }

      return forecast;
    });
  }
}

// =============================================================================
// Auto-refresh Provider
// =============================================================================

@riverpod
class AppWeatherAutoRefresh extends _$AppWeatherAutoRefresh {
  Timer? _timer;

  @override
  bool build() {
    ref.onDispose(() {
      _timer?.cancel();
    });
    return false;
  }

  void startAutoRefresh() {
    if (state) return;
    
    state = true;
    _timer = Timer.periodic(const Duration(minutes: 10), (timer) {
      ref.read(appCurrentWeatherProvider.notifier).refreshWeather();
      ref.read(appWeatherForecastProvider.notifier).refreshForecast();
    });
  }

  void stopAutoRefresh() {
    if (!state) return;
    
    state = false;
    _timer?.cancel();
    _timer = null;
  }

  void toggleAutoRefresh() {
    if (state) {
      stopAutoRefresh();
    } else {
      startAutoRefresh();
    }
  }
}

// =============================================================================
// Settings Repository Implementation
// =============================================================================

class SettingsRepositoryImpl implements SettingsRepository {
  final SharedPreferences _prefs;
  
  const SettingsRepositoryImpl({required SharedPreferences prefs}) : _prefs = prefs;

  @override
  Future<String?> getThemeMode() async {
    return _prefs.getString('theme_mode');
  }

  @override
  Future<void> setThemeMode(String themeMode) async {
    await _prefs.setString('theme_mode', themeMode);
  }

  @override
  Future<String?> getLocale() async {
    return _prefs.getString('locale');
  }

  @override
  Future<void> setLocale(String locale) async {
    await _prefs.setString('locale', locale);
  }

  @override
  Future<String?> getCurrentCity() async {
    return _prefs.getString('current_city');
  }

  @override
  Future<void> setCurrentCity(String city) async {
    await _prefs.setString('current_city', city);
  }

  @override
  Future<void> clearCurrentCity() async {
    await _prefs.remove('current_city');
  }

  @override
  Future<List<double>?> getCurrentLocation() async {
    final lat = _prefs.getDouble('current_location_lat');
    final lon = _prefs.getDouble('current_location_lon');
    if (lat != null && lon != null) {
      return [lat, lon];
    }
    return null;
  }

  @override
  Future<void> setCurrentLocation(List<double> location) async {
    await _prefs.setDouble('current_location_lat', location[0]);
    await _prefs.setDouble('current_location_lon', location[1]);
  }

  @override
  Future<void> clearCurrentLocation() async {
    await _prefs.remove('current_location_lat');
    await _prefs.remove('current_location_lon');
  }
}
