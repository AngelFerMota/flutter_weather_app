import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../application/providers.dart';
import '../widgets/current_weather_card.dart';
import '../widgets/error_widget.dart';
import '../widgets/forecast_list.dart';
import '../widgets/search_bar.dart';
import '../widgets/settings_button.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentWeather = ref.watch(appCurrentWeatherProvider);
    final forecast = ref.watch(appWeatherForecastProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        actions: const [
          SettingsButton(),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await Future.wait([
            ref.read(appCurrentWeatherProvider.notifier).refreshWeather(),
            ref.read(appWeatherForecastProvider.notifier).refreshForecast(),
          ]);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Search bar
              const WeatherSearchBar(),
              const SizedBox(height: 24),
              
              // Current weather card
              currentWeather.when(
                data: (weather) => weather != null 
                    ? CurrentWeatherCard(weather: weather)
                    : const Card(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: Center(
                            child: Text('No weather data available'),
                          ),
                        ),
                      ),
                loading: () => const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                ),
                error: (error, stackTrace) => WeatherErrorWidget(
                  error: error,
                  onRetry: () => ref.read(appCurrentWeatherProvider.notifier).refreshWeather(),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Forecast section
              Text(
                'Forecast',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              
              forecast.when(
                data: (forecastData) => forecastData != null
                    ? ForecastList(forecast: forecastData)
                    : const Card(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: Center(
                            child: Text('No forecast data available'),
                          ),
                        ),
                      ),
                loading: () => const Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                ),
                error: (error, stackTrace) => WeatherErrorWidget(
                  error: error,
                  onRetry: () => ref.read(appWeatherForecastProvider.notifier).refreshForecast(),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ref.read(appCurrentLocationProvider.notifier).clearCurrentLocation();
        },
        tooltip: 'Get current location',
        child: const Icon(Icons.my_location),
      ),
    );
  }
}
