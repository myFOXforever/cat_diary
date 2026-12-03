import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

/// 与 geolocator 解耦的坐标，便于测试和复用。
class GeoPoint {
  const GeoPoint({
    required this.latitude,
    required this.longitude,
    this.approximate = false,
  });

  final double latitude;
  final double longitude;

  /// 是否为公网 IP 估算的大致位置。
  final bool approximate;
}

class LocationServiceException implements Exception {
  const LocationServiceException(this.message);

  final String message;

  @override
  String toString() => message;
}

abstract interface class LocationService {
  Future<GeoPoint> currentPosition();
}

/// 设备定位：检查定位开关和权限，再取一次当前位置。
///
/// 依次尝试高精度融合定位、LocationManager 备用定位和最近一次位置；
/// 设备没有可用位置源时，再使用公网 IP 估算大致坐标（approximate=true）。
class DeviceLocationService implements LocationService {
  const DeviceLocationService({http.Client? client}) : _client = client;

  final http.Client? _client;

  @override
  Future<GeoPoint> currentPosition() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationServiceException('请先开启手机的定位服务');
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.unableToDetermine) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied) {
      throw const LocationServiceException('没有定位权限，无法获取当前位置');
    }
    if (permission == LocationPermission.deniedForever) {
      throw const LocationServiceException('定位权限已被拒绝，请在系统设置中开启');
    }

    Position? position;
    try {
      position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 10),
        ),
      );
    } on TimeoutException {
      debugPrint('定位超时，尝试备用定位方式');
    } on LocationServiceDisabledException {
      throw const LocationServiceException('定位服务已关闭，请开启 GPS 或网络定位后重试');
    } on PermissionDeniedException {
      throw const LocationServiceException('定位权限已被拒绝，请在系统设置中开启');
    } on PermissionDefinitionsNotFoundException {
      throw const LocationServiceException('应用缺少定位权限配置，请更新到最新版本');
    } on Object catch (error, stackTrace) {
      debugPrint('获取当前位置失败: $error\n$stackTrace');
    }

    if (position == null) {
      try {
        position = await Geolocator.getCurrentPosition(
          locationSettings: AndroidSettings(
            accuracy: LocationAccuracy.low,
            forceLocationManager: true,
            timeLimit: const Duration(seconds: 8),
          ),
        );
      } on Object catch (error, stackTrace) {
        debugPrint('备用定位失败: $error\n$stackTrace');
      }
    }

    if (position == null) {
      try {
        position = await Geolocator.getLastKnownPosition(
          forceAndroidLocationManager: true,
        );
      } on Object catch (error, stackTrace) {
        debugPrint('读取最近位置失败: $error\n$stackTrace');
      }
    }

    if (position != null) {
      return GeoPoint(
        latitude: position.latitude,
        longitude: position.longitude,
      );
    }

    final approximate = await _ipLocation();
    if (approximate != null) {
      return approximate;
    }

    throw const LocationServiceException('暂时无法获取位置，请确认系统定位已开启，或检查网络后重试');
  }

  /// 公网 IP 大致定位：设备没有位置源时兜底，精度通常到城市级。
  Future<GeoPoint?> _ipLocation() async {
    final client = _client ?? http.Client();
    try {
      final response = await client
          .get(
            Uri.parse('https://ipwho.is/'),
            headers: const <String, String>{
              'User-Agent': 'CatDiary/1.0 (offline-first pet diary)',
            },
          )
          .timeout(const Duration(seconds: 6));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic> && decoded['success'] == true) {
          final latitude = _doubleOf(decoded['latitude']);
          final longitude = _doubleOf(decoded['longitude']);
          if (_isValid(latitude, longitude)) {
            return GeoPoint(
              latitude: latitude!,
              longitude: longitude!,
              approximate: true,
            );
          }
        }
      }
    } on Object catch (error) {
      debugPrint('IP 定位失败: $error');
    }

    try {
      final response = await client
          .get(
            Uri.parse('https://ipinfo.io/json'),
            headers: const <String, String>{
              'User-Agent': 'CatDiary/1.0 (offline-first pet diary)',
            },
          )
          .timeout(const Duration(seconds: 6));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes));
        if (decoded is Map<String, dynamic> && decoded['loc'] is String) {
          final parts = (decoded['loc'] as String).split(',');
          if (parts.length == 2) {
            final latitude = double.tryParse(parts[0]);
            final longitude = double.tryParse(parts[1]);
            if (_isValid(latitude, longitude)) {
              return GeoPoint(
                latitude: latitude!,
                longitude: longitude!,
                approximate: true,
              );
            }
          }
        }
      }
    } on Object catch (error) {
      debugPrint('备用 IP 定位失败: $error');
    }

    return null;
  }

  static double? _doubleOf(Object? value) {
    return value is num ? value.toDouble() : null;
  }

  static bool _isValid(double? latitude, double? longitude) {
    if (latitude == null || longitude == null) {
      return false;
    }
    if (latitude == 0 && longitude == 0) {
      return false;
    }
    return latitude >= -90 &&
        latitude <= 90 &&
        longitude >= -180 &&
        longitude <= 180;
  }
}
