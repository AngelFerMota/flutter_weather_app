// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Weather App';

  @override
  String get searchCity => 'Search city...';

  @override
  String get currentLocation => 'Current Location';

  @override
  String get temperature => 'Temperature';

  @override
  String get feelsLike => 'Feels like';

  @override
  String get humidity => 'Humidity';

  @override
  String get wind => 'Wind';

  @override
  String get pressure => 'Pressure';

  @override
  String get visibility => 'Visibility';

  @override
  String get uvIndex => 'UV Index';

  @override
  String get forecast => '5-Day Forecast';

  @override
  String get today => 'Today';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get retry => 'Retry';

  @override
  String get refresh => 'Refresh';

  @override
  String get settings => 'Settings';

  @override
  String get theme => 'Theme';

  @override
  String get language => 'Language';

  @override
  String get lightTheme => 'Light';

  @override
  String get darkTheme => 'Dark';

  @override
  String get systemTheme => 'System';

  @override
  String get english => 'English';

  @override
  String get spanish => 'Español';

  @override
  String get noInternetConnection => 'No internet connection';

  @override
  String get noInternetConnectionDescription =>
      'Please check your internet connection and try again.';

  @override
  String get cityNotFound => 'City not found';

  @override
  String get cityNotFoundDescription =>
      'Please check the city name and try again.';

  @override
  String get locationPermissionDenied => 'Location permission denied';

  @override
  String get locationPermissionDeniedDescription =>
      'Please enable location permission in settings to use this feature.';

  @override
  String get genericError => 'Something went wrong';

  @override
  String get genericErrorDescription =>
      'An unexpected error occurred. Please try again.';

  @override
  String lastUpdated(String time) {
    return 'Last updated: $time';
  }

  @override
  String get pullToRefresh => 'Pull to refresh';
}
