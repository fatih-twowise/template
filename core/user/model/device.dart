class Device {
  final String platform;
  final String model;
  final String osVersion;
  final String appVersion;

  const Device({
    required this.platform,
    required this.model,
    required this.osVersion,
    required this.appVersion,
  });

  factory Device.fromJson(Map<String, dynamic> json) {
    return Device(
      platform: json['platform'] ?? '',
      model: json['model'] ?? '',
      osVersion: json['os_version'] ?? '',
      appVersion: json['app_version'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'platform': platform,
      'model': model,
      'os_version': osVersion,
      'app_version': appVersion,
    };
  }
}
