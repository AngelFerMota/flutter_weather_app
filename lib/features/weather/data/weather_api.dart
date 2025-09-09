import 'package:dio/dio.dart';

import '../../../core/networking/dio_client.dart';
import 'dtos/weather_dto.dart';

/// API client for weather data from OpenWeatherMap
class WeatherApi {
  final Dio _dio;

  WeatherApi({Dio? dio}) : _dio = dio ?? DioClient.instance;

  /// Get current weather by city name
  Future<CurrentWeatherDto> getCurrentWeatherByCity(String cityName) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/weather',
      queryParameters: {
        'q': cityName,
      },
    );

    if (response.data == null) {
      throw Exception('No data received from weather API');
    }

    return CurrentWeatherDto.fromJson(response.data!);
  }

  /// Get current weather by coordinates
  Future<CurrentWeatherDto> getCurrentWeatherByCoordinates({
    required double latitude,
    required double longitude,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/weather',
      queryParameters: {
        'lat': latitude,
        'lon': longitude,
      },
    );

    if (response.data == null) {
      throw Exception('No data received from weather API');
    }

    return CurrentWeatherDto.fromJson(response.data!);
  }

  /// Get 5-day weather forecast by city name
  Future<ForecastDto> getForecastByCity(String cityName) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/forecast',
      queryParameters: {
        'q': cityName,
      },
    );

    if (response.data == null) {
      throw Exception('No data received from forecast API');
    }

    return ForecastDto.fromJson(response.data!);
  }

  /// Get 5-day weather forecast by coordinates
  Future<ForecastDto> getForecastByCoordinates({
    required double latitude,
    required double longitude,
  }) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/forecast',
      queryParameters: {
        'lat': latitude,
        'lon': longitude,
      },
    );

    if (response.data == null) {
      throw Exception('No data received from forecast API');
    }

    return ForecastDto.fromJson(response.data!);
  }
}
