import 'package:freezed_annotation/freezed_annotation.dart';

part 'weather_dto.freezed.dart';
part 'weather_dto.g.dart';

/// Data Transfer Object for current weather API response
@freezed
class CurrentWeatherDto with _$CurrentWeatherDto {
  const factory CurrentWeatherDto({
    required CoordinatesDto coord,
    required List<WeatherDescriptionDto> weather,
    required String base,
    required MainWeatherDataDto main,
    required int visibility,
    required WindDto wind,
    required CloudsDto clouds,
    required int dt,
    required SysDto sys,
    required int timezone,
    required int id,
    required String name,
    required int cod,
  }) = _CurrentWeatherDto;

  factory CurrentWeatherDto.fromJson(Map<String, dynamic> json) =>
      _$CurrentWeatherDtoFromJson(json);
}

/// Data Transfer Object for weather forecast API response
@freezed
class ForecastDto with _$ForecastDto {
  const factory ForecastDto({
    required String cod,
    required int message,
    required int cnt,
    required List<ForecastItemDto> list,
    required CityDto city,
  }) = _ForecastDto;

  factory ForecastDto.fromJson(Map<String, dynamic> json) =>
      _$ForecastDtoFromJson(json);
}

/// Data Transfer Object for individual forecast item
@freezed
class ForecastItemDto with _$ForecastItemDto {
  const factory ForecastItemDto({
    required int dt,
    required MainWeatherDataDto main,
    required List<WeatherDescriptionDto> weather,
    required CloudsDto clouds,
    required WindDto wind,
    required int visibility,
    required double pop,
    required SysDto sys,
    @JsonKey(name: 'dt_txt') required String dtTxt,
  }) = _ForecastItemDto;

  factory ForecastItemDto.fromJson(Map<String, dynamic> json) =>
      _$ForecastItemDtoFromJson(json);
}

/// Data Transfer Object for coordinates
@freezed
class CoordinatesDto with _$CoordinatesDto {
  const factory CoordinatesDto({
    required double lon,
    required double lat,
  }) = _CoordinatesDto;

  factory CoordinatesDto.fromJson(Map<String, dynamic> json) =>
      _$CoordinatesDtoFromJson(json);
}

/// Data Transfer Object for weather description
@freezed
class WeatherDescriptionDto with _$WeatherDescriptionDto {
  const factory WeatherDescriptionDto({
    required int id,
    required String main,
    required String description,
    required String icon,
  }) = _WeatherDescriptionDto;

  factory WeatherDescriptionDto.fromJson(Map<String, dynamic> json) =>
      _$WeatherDescriptionDtoFromJson(json);
}

/// Data Transfer Object for main weather data
@freezed
class MainWeatherDataDto with _$MainWeatherDataDto {
  const factory MainWeatherDataDto({
    required double temp,
    @JsonKey(name: 'feels_like') required double feelsLike,
    @JsonKey(name: 'temp_min') required double tempMin,
    @JsonKey(name: 'temp_max') required double tempMax,
    required int pressure,
    required int humidity,
    @JsonKey(name: 'sea_level') int? seaLevel,
    @JsonKey(name: 'grnd_level') int? grndLevel,
  }) = _MainWeatherDataDto;

  factory MainWeatherDataDto.fromJson(Map<String, dynamic> json) =>
      _$MainWeatherDataDtoFromJson(json);
}

/// Data Transfer Object for wind data
@freezed
class WindDto with _$WindDto {
  const factory WindDto({
    required double speed,
    required int deg,
    double? gust,
  }) = _WindDto;

  factory WindDto.fromJson(Map<String, dynamic> json) =>
      _$WindDtoFromJson(json);
}

/// Data Transfer Object for clouds data
@freezed
class CloudsDto with _$CloudsDto {
  const factory CloudsDto({
    required int all,
  }) = _CloudsDto;

  factory CloudsDto.fromJson(Map<String, dynamic> json) =>
      _$CloudsDtoFromJson(json);
}

/// Data Transfer Object for system data
@freezed
class SysDto with _$SysDto {
  const factory SysDto({
    int? type,
    int? id,
    String? country,
    int? sunrise,
    int? sunset,
    @JsonKey(name: 'pod') String? partOfDay,
  }) = _SysDto;

  factory SysDto.fromJson(Map<String, dynamic> json) =>
      _$SysDtoFromJson(json);
}

/// Data Transfer Object for city data
@freezed
class CityDto with _$CityDto {
  const factory CityDto({
    required int id,
    required String name,
    required CoordinatesDto coord,
    required String country,
    required int population,
    required int timezone,
    required int sunrise,
    required int sunset,
  }) = _CityDto;

  factory CityDto.fromJson(Map<String, dynamic> json) =>
      _$CityDtoFromJson(json);
}
