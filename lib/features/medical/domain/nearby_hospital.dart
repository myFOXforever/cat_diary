/// 定位搜索到的附近宠物医院。
class NearbyHospital {
  const NearbyHospital({required this.name, this.address, this.distanceMeters});

  final String name;
  final String? address;
  final double? distanceMeters;
}

/// 一次附近医院搜索的结果。
class NearbyHospitalSearchResult {
  const NearbyHospitalSearchResult({
    required this.hospitals,
    this.approximateLocation = false,
  });

  final List<NearbyHospital> hospitals;

  /// 定位来自公网 IP 估算，而非设备定位。
  final bool approximateLocation;
}
