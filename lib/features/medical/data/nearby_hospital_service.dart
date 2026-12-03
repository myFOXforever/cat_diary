import 'dart:convert';
import 'dart:math' as math;

import 'package:cat_diary/core/location/location_service.dart';
import 'package:cat_diary/features/medical/domain/nearby_hospital.dart';
import 'package:http/http.dart' as http;

abstract interface class NearbyHospitalService {
  /// 定位当前位置并返回附近宠物医院，按距离从近到远排序。
  Future<NearbyHospitalSearchResult> findNearby({int radiusMeters = 5000});
}

/// 面向用户的定位/网络错误。
class NearbyHospitalException implements Exception {
  const NearbyHospitalException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// 使用设备定位 + OpenStreetMap Overpass API 搜索附近宠物医院。
///
/// 不需要 API Key；多个公共 Overpass 节点会依次重试。
class OverpassNearbyHospitalService implements NearbyHospitalService {
  OverpassNearbyHospitalService({
    http.Client? client,
    LocationService? locationService,
  }) : _client = client ?? http.Client(),
       _locationService = locationService ?? const DeviceLocationService();

  final http.Client _client;
  final LocationService _locationService;

  static const List<String> _endpoints = <String>[
    'https://overpass-api.de/api/interpreter',
    'https://overpass.kumi.systems/api/interpreter',
    'https://overpass.private.coffee/api/interpreter',
  ];

  @override
  Future<NearbyHospitalSearchResult> findNearby({
    int radiusMeters = 5000,
  }) async {
    final GeoPoint position;
    try {
      position = await _locationService.currentPosition();
    } on LocationServiceException catch (error) {
      throw NearbyHospitalException(error.message);
    }
    // 公网 IP 只能定位到城市级，适当扩大搜索范围。
    final searchRadius = position.approximate
        ? (radiusMeters < 20000 ? 20000 : radiusMeters)
        : radiusMeters;
    final query =
        '''
[out:json][timeout:20];
nwr["amenity"="veterinary"](around:$searchRadius,${position.latitude},${position.longitude});
out center tags;
''';

    final response = await _postQuery(query);
    final elements = response['elements'];
    if (elements is! List) {
      return NearbyHospitalSearchResult(
        hospitals: const <NearbyHospital>[],
        approximateLocation: position.approximate,
      );
    }

    final hospitals = <NearbyHospital>[];
    for (final element in elements) {
      if (element is! Map<String, dynamic>) {
        continue;
      }
      final tags = element['tags'];
      if (tags is! Map<String, dynamic>) {
        continue;
      }
      final name = _nameOf(tags);
      if (name == null) {
        continue;
      }
      final center = element['center'];
      final latitude =
          _doubleOf(element['lat']) ??
          _doubleOf(center is Map ? center['lat'] : null);
      final longitude =
          _doubleOf(element['lon']) ??
          _doubleOf(center is Map ? center['lon'] : null);

      hospitals.add(
        NearbyHospital(
          name: name,
          address: _addressOf(tags),
          distanceMeters: latitude != null && longitude != null
              ? _distanceMeters(
                  position.latitude,
                  position.longitude,
                  latitude,
                  longitude,
                )
              : null,
        ),
      );
    }

    hospitals.sort(
      (a, b) => (a.distanceMeters ?? double.infinity).compareTo(
        b.distanceMeters ?? double.infinity,
      ),
    );
    return NearbyHospitalSearchResult(
      hospitals: hospitals,
      approximateLocation: position.approximate,
    );
  }

  Future<Map<String, dynamic>> _postQuery(String query) async {
    for (final endpoint in _endpoints) {
      try {
        final response = await _client
            .post(
              Uri.parse(endpoint),
              headers: const <String, String>{
                'User-Agent':
                    'CatDiary/1.0 (offline-first pet diary; nearby hospital search)',
              },
              body: <String, String>{'data': query},
            )
            .timeout(const Duration(seconds: 25));
        if (response.statusCode != 200) {
          continue;
        }
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic>) {
          return decoded;
        }
      } on Object {
        // 尝试下一个公共节点。
      }
    }
    throw const NearbyHospitalException('联网查找失败，请检查网络后重试');
  }

  static String? _nameOf(Map<String, dynamic> tags) {
    for (final key in <String>['name:zh', 'name', 'name:zh-Hans', 'name:en']) {
      final value = tags[key];
      if (value is String && value.trim().isNotEmpty) {
        return value.trim();
      }
    }
    return null;
  }

  static String? _addressOf(Map<String, dynamic> tags) {
    final full = tags['addr:full'];
    if (full is String && full.trim().isNotEmpty) {
      return full.trim();
    }
    final parts = <String>[
      for (final key in <String>[
        'addr:city',
        'addr:district',
        'addr:street',
        'addr:housenumber',
      ])
        if (tags[key] is String && (tags[key] as String).trim().isNotEmpty)
          (tags[key] as String).trim(),
    ];
    return parts.isEmpty ? null : parts.join(' ');
  }

  static double? _doubleOf(Object? value) {
    return value is num ? value.toDouble() : null;
  }

  static double _distanceMeters(
    double fromLatitude,
    double fromLongitude,
    double toLatitude,
    double toLongitude,
  ) {
    const earthRadiusMeters = 6371000.0;
    final deltaLatitude = _radians(toLatitude - fromLatitude);
    final deltaLongitude = _radians(toLongitude - fromLongitude);
    final a =
        math.sin(deltaLatitude / 2) * math.sin(deltaLatitude / 2) +
        math.cos(_radians(fromLatitude)) *
            math.cos(_radians(toLatitude)) *
            math.sin(deltaLongitude / 2) *
            math.sin(deltaLongitude / 2);
    return earthRadiusMeters * 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  }

  static double _radians(double degrees) => degrees * math.pi / 180;
}
