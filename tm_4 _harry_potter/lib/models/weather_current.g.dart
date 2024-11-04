// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_current.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WeatherCurrent _$WeatherCurrentFromJson(Map<String, dynamic> json) =>
    WeatherCurrent(
      temperature: (json['temperature_2m'] as num).toDouble(),
      relativeHumidity: (json['relative_humidity_2m'] as num).toDouble(),
      apparentTemperature: (json['apparent_temperature'] as num).toDouble(),
      isDay: (json['is_day'] as num).toInt(),
      precipitation: (json['precipitation'] as num).toDouble(),
      rain: (json['rain'] as num).toDouble(),
      showers: (json['showers'] as num).toDouble(),
      snowfall: (json['snowfall'] as num).toDouble(),
      cloudCover: (json['cloud_cover'] as num).toDouble(),
      pressure: (json['pressure_msl'] as num).toDouble(),
      surfacePressure: (json['surface_pressure'] as num).toDouble(),
      windSpeed: (json['wind_speed_10m'] as num).toDouble(),
      windDirection: (json['wind_direction_10m'] as num).toDouble(),
      windGusts: (json['wind_gusts_10m'] as num).toDouble(),
      weatherCode: (json['weather_code'] as num).toDouble(),
    );

Map<String, dynamic> _$WeatherCurrentToJson(WeatherCurrent instance) =>
    <String, dynamic>{
      'temperature_2m': instance.temperature,
      'relative_humidity_2m': instance.relativeHumidity,
      'apparent_temperature': instance.apparentTemperature,
      'is_day': instance.isDay,
      'precipitation': instance.precipitation,
      'rain': instance.rain,
      'showers': instance.showers,
      'snowfall': instance.snowfall,
      'cloud_cover': instance.cloudCover,
      'pressure_msl': instance.pressure,
      'surface_pressure': instance.surfacePressure,
      'wind_speed_10m': instance.windSpeed,
      'wind_direction_10m': instance.windDirection,
      'wind_gusts_10m': instance.windGusts,
      'weather_code': instance.weatherCode,
    };
