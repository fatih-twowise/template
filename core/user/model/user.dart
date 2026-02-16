import 'device.dart';

class User {
  final String id;
  final String deviceId;
  final Device device;
  final String? name;
  final int? gender;
  final int credit;
  final int subCredit;
  final bool isPremium;
  final DateTime? subscriptionExpiresAt;
  final DateTime? lastSubCreditAt;
  final String? language;
  final bool suspend;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  int get totalCredit => credit + subCredit;

  const User({
    required this.id,
    required this.deviceId,
    required this.device,
    this.name,
    this.gender,
    required this.credit,
    required this.subCredit,
    this.isPremium = false,
    this.subscriptionExpiresAt,
    this.lastSubCreditAt,
    this.language,
    this.suspend = false,
    this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? '',
      deviceId: json['device_id'] ?? '',
      device: json['device'] != null
          ? Device.fromJson(json['device'])
          : const Device(
              platform: '',
              model: '',
              osVersion: '',
              appVersion: '',
            ),
      name: json['name'],
      gender: json['gender'],
      credit: json['credit'] ?? 0,
      subCredit: json['subCredit'] ?? 0,
      isPremium: json['isPro'] ?? false,
      subscriptionExpiresAt: json['subscriptionExpiresAt'] != null
          ? DateTime.tryParse(json['subscriptionExpiresAt'])
          : null,
      lastSubCreditAt: json['lastSubCreditAt'] != null
          ? DateTime.tryParse(json['lastSubCreditAt'].toString())
          : null,
      language: json['language'],
      suspend: json['suspend'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'])
          : null,
    );
  }

  User copyWith({
    String? id,
    String? deviceId,
    Device? device,
    String? name,
    int? gender,
    int? credit,
    int? subCredit,
    bool? isPremium,
    DateTime? subscriptionExpiresAt,
    DateTime? lastSubCreditAt,
    String? language,
    bool? suspend,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      deviceId: deviceId ?? this.deviceId,
      device: device ?? this.device,
      name: name ?? this.name,
      gender: gender ?? this.gender,
      credit: credit ?? this.credit,
      subCredit: subCredit ?? this.subCredit,
      isPremium: isPremium ?? this.isPremium,
      subscriptionExpiresAt:
          subscriptionExpiresAt ?? this.subscriptionExpiresAt,
      lastSubCreditAt: lastSubCreditAt ?? this.lastSubCreditAt,
      language: language ?? this.language,
      suspend: suspend ?? this.suspend,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'device_id': deviceId,
      'device': device.toJson(),
      'name': name,
      'gender': gender,
      'credit': credit,
      'subCredit': subCredit,
      'isPro': isPremium,
      'subscriptionExpiresAt': subscriptionExpiresAt?.toIso8601String(),
      'lastSubCreditAt': lastSubCreditAt?.toIso8601String(),
      'language': language,
      'suspend': suspend,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }
}
