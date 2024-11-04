// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_day.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WeatherDay _$WeatherDayFromJson(Map<String, dynamic> json) => WeatherDay(
      time: json['time'] as String,
      weatherCode: (json['weatherCode'] as num).toDouble(),
      temperature2mMax: (json['temperature2mMax'] as num).toDouble(),
      temperature2mMin: (json['temperature2mMin'] as num).toDouble(),
      sunrise: DateTime.parse(json['sunrise'] as String),
      sunset: DateTime.parse(json['sunset'] as String),
      daylightDuration: (json['daylightDuration'] as num).toDouble(),
      precipitationSum: (json['precipitationSum'] as num).toDouble(),
      uvIndexMax: (json['uvIndexMax'] as num).toDouble(),
    );

Map<String, dynamic> _$WeatherDayToJson(WeatherDay instance) =>
    <String, dynamic>{
      'time': instance.time,
      'weatherCode': instance.weatherCode,
      'temperature2mMax': instance.temperature2mMax,
      'temperature2mMin': instance.temperature2mMin,
      'sunrise': instance.sunrise.toIso8601String(),
      'sunset': instance.sunset.toIso8601String(),
      'daylightDuration': instance.daylightDuration,
      'precipitationSum': instance.precipitationSum,
      'uvIndexMax': instance.uvIndexMax,
    };
