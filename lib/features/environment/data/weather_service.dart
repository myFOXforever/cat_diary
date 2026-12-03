import 'dart:convert';

import 'package:cat_diary/core/location/location_service.dart';
import 'package:cat_diary/features/environment/domain/weather_snapshot.dart';
import 'package:http/http.dart' as http;

abstract interface class WeatherService {
  /// 按当前位置获取实时温度与相对湿度。
  Future<WeatherSnapshot> currentWeather();
}

/// 面向用户的定位/天气错误。
class WeatherException implements Exception {
  const WeatherException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// 使用设备定位 + Open-Meteo 获取当前天气，无需 API Key。
class OpenMeteoWeatherService implements WeatherService {
  OpenMeteoWeatherService({
    http.Client? client,
    LocationService? locationService,
  }) : _client = client ?? http.Client(),
       _locationService = locationService ?? const DeviceLocationService();

  final http.Client _client;
  final LocationService _locationService;

  @override
  Future<WeatherSnapshot> currentWeather() async {
    final GeoPoint position;
    try {
      position = await _locationService.currentPosition();
    } on LocationServiceException catch (error) {
      throw WeatherException(error.message);
    }

    final uri =
        Uri.https('api.open-meteo.com', '/v1/forecast', <String, String>{
          'latitude': position.latitude.toString(),
          'longitude': position.longitude.toString(),
          'current': 'temperature_2m,relative_humidity_2m',
          'timezone': 'auto',
        });

    final http.Response response;
    try {
      response = await _client
          .get(
            uri,
            headers: const <String, String>{
              'User-Agent': 'CatDiary/1.0 (offline-first pet diary)',
            },
          )
          .timeout(const Duration(seconds: 15));
    } on Object {
      throw const WeatherException('获取天气失败，请检查网络后重试');
    }
    if (response.statusCode != 200) {
      throw const WeatherException('天气服务暂时不可用，请稍后再试');
    }

    try {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException();
      }
      final current = decoded['current'];
      if (current is! Map<String, dynamic>) {
        throw const FormatException();
      }
      final temperature = _doubleOf(current['temperature_2m']);
      final humidity = _doubleOf(current['relative_humidity_2m']);
      if (temperature == null && humidity == null) {
        throw const WeatherException('天气数据不完整，请稍后再试');
      }
      return WeatherSnapshot(
        temperatureC: temperature,
        humidityPct: humidity,
        approximateLocation: position.approximate,
      );
    } on WeatherException {
      rethrow;
    } on Object {
      throw const WeatherException('天气数据解析失败，请稍后再试');
    }
  }

  static double? _doubleOf(Object? value) {
    return value is num ? value.toDouble() : null;
  }
}
