import 'package:dio/dio.dart';

/// Base class for all app exceptions
abstract class AppException implements Exception {
  const AppException(this.message, [this.details]);

  final String message;
  final String? details;

  @override
  String toString() => details != null ? '$message: $details' : message;
}

/// Network-related exceptions
class NetworkException extends AppException {
  const NetworkException(super.message, [super.details]);

  factory NetworkException.fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkException(
          'Connection timeout',
          'Please check your internet connection and try again.',
        );
      case DioExceptionType.badResponse:
        final statusCode = dioException.response?.statusCode;
        switch (statusCode) {
          case 401:
            return const NetworkException(
              'Invalid API key',
              'Please check your OpenWeatherMap API key configuration.',
            );
          case 404:
            return const NetworkException(
              'City not found',
              'Please check the city name and try again.',
            );
          case 429:
            return const NetworkException(
              'Too many requests',
              'Please wait a moment before trying again.',
            );
          default:
            if (statusCode != null && statusCode >= 500) {
              return const NetworkException(
                'Server error',
                'The weather service is temporarily unavailable.',
              );
            }
            return NetworkException(
              'Network error',
              'HTTP $statusCode: ${dioException.response?.statusMessage}',
            );
        }
      case DioExceptionType.cancel:
        return const NetworkException(
          'Request cancelled',
          'The request was cancelled.',
        );
      case DioExceptionType.unknown:
        return const NetworkException(
          'Network error',
          'Please check your internet connection.',
        );
      default:
        return NetworkException(
          'Unexpected error',
          dioException.message,
        );
    }
  }
}

/// Weather API specific exceptions
class WeatherApiException extends AppException {
  const WeatherApiException(super.message, [super.details]);
}

/// Location permission exceptions
class LocationException extends AppException {
  const LocationException(super.message, [super.details]);
}

/// Data parsing exceptions
class DataParsingException extends AppException {
  const DataParsingException(super.message, [super.details]);
}

/// Configuration exceptions
class ConfigurationException extends AppException {
  const ConfigurationException(super.message, [super.details]);
}
