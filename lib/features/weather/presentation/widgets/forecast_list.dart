import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/formatters.dart';
import '../../data/models/weather.dart';
import '../theming/theme.dart';

class ForecastList extends StatelessWidget {
  final WeatherForecast forecast;

  const ForecastList({
    required this.forecast,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dailyForecast = forecast.dailyForecast.take(5).toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '5-Day Forecast',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ...dailyForecast.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isLast = index == dailyForecast.length - 1;
              
              return Column(
                children: [
                  ForecastListItem(
                    item: item,
                    isToday: index == 0,
                  ),
                  if (!isLast) 
                    const Divider(height: AppSpacing.md),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}

class ForecastListItem extends StatelessWidget {
  final ForecastItem item;
  final bool isToday;

  const ForecastListItem({
    required this.item,
    this.isToday = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          // Day
          Expanded(
            flex: 2,
            child: Text(
              isToday ? 'Today' : Formatters.shortDayOfWeek(item.dateTime),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                color: isToday ? colorScheme.primary : null,
              ),
            ),
          ),
          
          // Weather icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer.withOpacity(0.3),
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Icon(
              _getWeatherIcon(item.weatherCondition),
              size: 24,
              color: colorScheme.primary,
            ),
          ),
          
          const SizedBox(width: AppSpacing.md),
          
          // Precipitation probability
          if (item.precipitationProbability > 0) ...[
            Row(
              children: [
                Icon(
                  Icons.water_drop,
                  size: 16,
                  color: colorScheme.primary,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  '${(item.precipitationProbability * 100).round()}%',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(width: AppSpacing.md),
          ],
          
          // Temperature range
          Text(
            '${Formatters.temperature(item.maxTemperature)} / ${Formatters.temperature(item.minTemperature)}',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getWeatherIcon(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return Icons.wb_sunny;
      case 'clouds':
        return Icons.cloud;
      case 'rain':
        return Icons.grain;
      case 'drizzle':
        return Icons.grain;
      case 'thunderstorm':
        return Icons.flash_on;
      case 'snow':
        return Icons.ac_unit;
      case 'mist':
      case 'fog':
        return Icons.foggy;
      default:
        return Icons.wb_cloudy;
    }
  }
}
