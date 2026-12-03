import 'dart:convert';

import 'package:cat_diary/core/location/location_service.dart';
import 'package:cat_diary/features/environment/data/weather_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('按定位从 Open-Meteo 解析当前温湿度', () async {
    late Uri requestUri;
    final client = MockClient((request) async {
      requestUri = request.url;
      return http.Response(
        jsonEncode(<String, dynamic>{
          'latitude': 39.9,
          'longitude': 116.4,
          'current': <String, dynamic>{
            'temperature_2m': 12.5,
            'relative_humidity_2m': 48,
          },
        }),
        200,
        headers: <String, String>{
          'content-type': 'application/json; charset=utf-8',
        },
      );
    });

    final service = OpenMeteoWeatherService(
      client: client,
      locationService: const _FakeLocationService(),
    );
    final weather = await service.currentWeather();

    expect(weather.temperatureC, 12.5);
    expect(weather.humidityPct, 48);
    expect(weather.approximateLocation, isFalse);
    expect(requestUri.host, 'api.open-meteo.com');
    expect(requestUri.queryParameters['latitude'], '39.9');
    expect(requestUri.queryParameters['longitude'], '116.4');
    expect(
      requestUri.queryParameters['current'],
      'temperature_2m,relative_humidity_2m',
    );
  });

  test('网络大致定位会标记在天气结果上', () async {
    final service = OpenMeteoWeatherService(
      client: MockClient(
        (request) async => http.Response(
          jsonEncode(<String, dynamic>{
            'current': <String, dynamic>{
              'temperature_2m': 8.0,
              'relative_humidity_2m': 70,
            },
          }),
          200,
        ),
      ),
      locationService: const _FakeLocationService(approximate: true),
    );

    final weather = await service.currentWeather();

    expect(weather.temperatureC, 8);
    expect(weather.humidityPct, 70);
    expect(weather.approximateLocation, isTrue);
  });

  test('定位失败时转换为天气错误', () async {
    final service = OpenMeteoWeatherService(
      client: MockClient((request) async => http.Response('{}', 500)),
      locationService: const _FailingLocationService(),
    );

    await expectLater(
      service.currentWeather(),
      throwsA(isA<WeatherException>()),
    );
  });

  test('天气接口失败时抛出可展示的错误', () async {
    final service = OpenMeteoWeatherService(
      client: MockClient((request) async => http.Response('oops', 500)),
      locationService: const _FakeLocationService(),
    );

    await expectLater(
      service.currentWeather(),
      throwsA(isA<WeatherException>()),
    );
  });
}

class _FakeLocationService implements LocationService {
  const _FakeLocationService({this.approximate = false});

  final bool approximate;

  @override
  Future<GeoPoint> currentPosition() async {
    return GeoPoint(latitude: 39.9, longitude: 116.4, approximate: approximate);
  }
}

class _FailingLocationService implements LocationService {
  const _FailingLocationService();

  @override
  Future<GeoPoint> currentPosition() async {
    throw const LocationServiceException('没有定位权限');
  }
}
