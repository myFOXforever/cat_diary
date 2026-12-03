/// 从天气服务获取的当前温湿度快照。
class WeatherSnapshot {
  const WeatherSnapshot({
    this.temperatureC,
    this.humidityPct,
    this.approximateLocation = false,
  });

  final double? temperatureC;
  final double? humidityPct;

  /// 定位来自公网 IP 估算，而非设备定位。
  final bool approximateLocation;
}
