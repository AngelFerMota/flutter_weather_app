import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_weather_app/core/errors/app_exception.dart';

void main() {
  group('AppException', () {
    test('should create NetworkException with message and details', () {
      const exception = NetworkException('Network error', 'Connection failed');
      
      expect(exception.message, 'Network error');
      expect(exception.details, 'Connection failed');
      expect(exception.toString(), 'Network error: Connection failed');
    });

    test('should create NetworkException with message only', () {
      const exception = NetworkException('Network error');
      
      expect(exception.message, 'Network error');
      expect(exception.details, null);
      expect(exception.toString(), 'Network error');
    });

    test('should create WeatherApiException', () {
      const exception = WeatherApiException('API error', 'Invalid response');
      
      expect(exception.message, 'API error');
      expect(exception.details, 'Invalid response');
      expect(exception.toString(), 'API error: Invalid response');
    });

    test('should create LocationException', () {
      const exception = LocationException('Location error', 'Permission denied');
      
      expect(exception.message, 'Location error');
      expect(exception.details, 'Permission denied');
      expect(exception.toString(), 'Location error: Permission denied');
    });

    test('should create DataParsingException', () {
      const exception = DataParsingException('Parsing error', 'Invalid JSON');
      
      expect(exception.message, 'Parsing error');
      expect(exception.details, 'Invalid JSON');
      expect(exception.toString(), 'Parsing error: Invalid JSON');
    });

    test('should create ConfigurationException', () {
      const exception = ConfigurationException('Config error', 'Missing API key');
      
      expect(exception.message, 'Config error');
      expect(exception.details, 'Missing API key');
      expect(exception.toString(), 'Config error: Missing API key');
    });
  });
}
