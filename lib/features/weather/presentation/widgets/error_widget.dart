import 'package:flutter/material.dart';

import '../../../../core/errors/app_exception.dart';

class WeatherErrorWidget extends StatelessWidget {
  final Object error;
  final VoidCallback onRetry;

  const WeatherErrorWidget({
    required this.error,
    required this.onRetry,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final (title, description, icon) = _getErrorDetails(error);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 64,
              color: colorScheme.error,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: theme.textTheme.headlineSmall?.copyWith(
                color: colorScheme.error,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  (String, String, IconData) _getErrorDetails(Object error) {
    if (error is NetworkException) {
      switch (error.message) {
        case 'Connection timeout':
          return (
            'Connection Timeout',
            'Please check your internet connection and try again.',
            Icons.wifi_off,
          );
        case 'City not found':
          return (
            'City Not Found',
            'Please check the city name and try again.',
            Icons.location_off,
          );
        case 'Invalid API key':
          return (
            'Configuration Error',
            'Please check your API key configuration.',
            Icons.key_off,
          );
        case 'Too many requests':
          return (
            'Too Many Requests',
            'Please wait a moment before trying again.',
            Icons.timer,
          );
        case 'Server error':
          return (
            'Server Error',
            'The weather service is temporarily unavailable.',
            Icons.cloud_off,
          );
        default:
          return (
            'Network Error',
            error.details ?? 'Please check your internet connection.',
            Icons.signal_wifi_connected_no_internet_4,
          );
      }
    } else if (error is LocationException) {
      return (
        'Location Error',
        error.details ?? 'Unable to access your location.',
        Icons.location_disabled,
      );
    } else if (error is WeatherApiException) {
      return (
        'Weather Data Error',
        error.details ?? 'Unable to fetch weather data.',
        Icons.cloud_off,
      );
    } else if (error is ConfigurationException) {
      return (
        'Configuration Error',
        error.details ?? 'App configuration issue.',
        Icons.settings,
      );
    } else {
      return (
        'Something Went Wrong',
        'An unexpected error occurred. Please try again.',
        Icons.error_outline,
      );
    }
  }
}
