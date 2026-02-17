import 'package:template_name/core/user/model/device.dart';

class CreateUserRequestDto {
  final String deviceId;
  final Device device;

  const CreateUserRequestDto({
    required this.deviceId,
    required this.device,
  });

  Map<String, dynamic> toJson() {
    return {
      'device_id': deviceId,
      'device': device.toJson(),
    };
  }
}
