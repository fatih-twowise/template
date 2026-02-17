import 'package:template_name/core/user/model/device.dart';
import 'package:template_name/core/user/model/user.dart';

class CreateUserResponse extends User {
  final String token;

  const CreateUserResponse({
    required super.id,
    required super.deviceId,
    required super.device,
    required super.name,
    required super.gender,
    required super.credit,
    required super.subCredit,
    required this.token,
    required super.isPremium,
    required super.subscriptionExpiresAt,
    required super.lastSubCreditAt,
    required super.language,
    required super.suspend,
    required super.createdAt,
    required super.updatedAt,
  });

  factory CreateUserResponse.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>? ?? json;
    return CreateUserResponse(
      token: json['token'] ?? '',
      id: user['_id'] ?? '',
      deviceId: user['device_id'] ?? '',
      device: user['device'] != null
          ? Device.fromJson(user['device'])
          : const Device(
              platform: '',
              model: '',
              osVersion: '',
              appVersion: '',
            ),
      name: user['name'],
      gender: user['gender'],
      credit: user['credit'] ?? 0,
      subCredit: user['subCredit'] ?? 0,
      isPremium: user['isPro'] ?? false,
      subscriptionExpiresAt: user['subscriptionExpiresAt'] != null
          ? DateTime.tryParse(user['subscriptionExpiresAt'])
          : null,
      lastSubCreditAt: user['lastSubCreditAt'] != null
          ? DateTime.tryParse(user['lastSubCreditAt'].toString())
          : null,
      language: user['language'],
      suspend: user['suspend'] ?? false,
      createdAt: user['createdAt'] != null
          ? DateTime.tryParse(user['createdAt'])
          : null,
      updatedAt: user['updatedAt'] != null
          ? DateTime.tryParse(user['updatedAt'])
          : null,
    );
  }
}
