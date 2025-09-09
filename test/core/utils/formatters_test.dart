import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_weather_app/core/utils/formatters.dart';

void main() {
  group('Formatters', () {
    group('temperature', () {
      test('should format temperature correctly', () {
        expect(Formatters.temperature(25.6), '26°');
        expect(Formatters.temperature(-5.2), '-5°');
        expect(Formatters.temperature(0.0), '0°');
      });
    });

    group('temperatureWithUnit', () {
      test('should format temperature with unit correctly', () {
        expect(Formatters.temperatureWithUnit(25.6), '26°C');
        expect(Formatters.temperatureWithUnit(-5.2), '-5°C');
      });
    });

    group('windSpeed', () {
      test('should format wind speed correctly', () {
        expect(Formatters.windSpeed(5.5), '5.5 m/s');
        expect(Formatters.windSpeed(10.0), '10.0 m/s');
      });
    });

    group('humidity', () {
      test('should format humidity correctly', () {
        expect(Formatters.humidity(65), '65%');
        expect(Formatters.humidity(100), '100%');
      });
    });

    group('pressure', () {
      test('should format pressure correctly', () {
        expect(Formatters.pressure(1013), '1013 hPa');
        expect(Formatters.pressure(1020), '1020 hPa');
      });
    });

    group('visibility', () {
      test('should format visibility in meters', () {
        expect(Formatters.visibility(500), '500 m');
        expect(Formatters.visibility(999), '999 m');
      });

      test('should format visibility in kilometers', () {
        expect(Formatters.visibility(1000), '1.0 km');
        expect(Formatters.visibility(2500), '2.5 km');
        expect(Formatters.visibility(10000), '10.0 km');
      });
    });

    group('capitalize', () {
      test('should capitalize words correctly', () {
        expect(Formatters.capitalize('clear sky'), 'Clear Sky');
        expect(Formatters.capitalize('scattered clouds'), 'Scattered Clouds');
        expect(Formatters.capitalize(''), '');
        expect(Formatters.capitalize('RAIN'), 'Rain');
      });
    });

    group('windDirection', () {
      test('should convert degrees to cardinal directions', () {
        expect(Formatters.windDirection(0), 'N');
        expect(Formatters.windDirection(90), 'E');
        expect(Formatters.windDirection(180), 'S');
        expect(Formatters.windDirection(270), 'W');
        expect(Formatters.windDirection(45), 'NE');
        expect(Formatters.windDirection(135), 'SE');
        expect(Formatters.windDirection(225), 'SW');
        expect(Formatters.windDirection(315), 'NW');
      });
    });

    group('uvIndex', () {
      test('should format UV index with description', () {
        expect(Formatters.uvIndex(1.5), '1.5 (Low)');
        expect(Formatters.uvIndex(3.0), '3.0 (Moderate)');
        expect(Formatters.uvIndex(6.0), '6.0 (High)');
        expect(Formatters.uvIndex(8.0), '8.0 (Very High)');
        expect(Formatters.uvIndex(11.0), '11.0 (Extreme)');
      });
    });
  });
}
