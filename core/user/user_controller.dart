import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:device_uuid/device_uuid.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:pixo/common/widgets/app_dialogs.dart';
import 'package:pixo/core/base_state_management/base_change_notifier.dart';
import 'package:pixo/core/storage/storage_keys.dart';
import 'package:pixo/core/storage/storage_service.dart';
import 'package:pixo/core/user/model/create_user_request_dto.dart';
import 'package:pixo/core/user/model/device.dart';
import 'package:pixo/core/user/model/user.dart';
import 'package:pixo/core/user/repository/user_repository.dart';

final class UserController extends BaseChangeNotifier {
  UserController._();
  final UserRepository _repository = UserRepository();
  final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

  static UserController instance = UserController._();
  bool seenOnboarding = false;
  String? token;
  User? user;
  final _userChangeNotifier = ValueNotifier<User?>(null);
  ValueNotifier<User?> get userChangeNotifier => _userChangeNotifier;

  void updateUser(User newUser) {
    user = newUser;
    _userChangeNotifier.value = newUser;
  }

  Future<void> updateUserCreditsAndStatus() async {
    await flow(() async {
      final result = await _repository.getMe();
      if (result != null) {
        updateUser(result);
      }
    });
  }

  @override
  Future<bool> init() async {
    await readSeenOnboarding();
    return await createUser();
  }

  Future<bool> createUser() async {
    bool success = false;
    await flow(
      onError: (error, stackTrace) async {
        await AppDialogs.showError(
          onRetry: () {
            createUser();
          },
        );
      },
      () async {
        final device = await _initDeviceInfo();
        final guid = await DeviceUuid().getUUID();
        if (guid == null) {
          throw Exception('Device UUID is null');
        }
        final response = await _repository.createUser(
          CreateUserRequestDto(deviceId: guid, device: device),
        );
        if (response != null) {
          updateUser(response);
          token = response.token;
          success = true;
        }
      },
    );
    return success;
  }

  Future<void> readSeenOnboarding() async {
    StorageService.instance.read(StorageKeys.hasSeenOnboarding).then((value) {
      if (value != null && value == "true") {
        seenOnboarding = true;
      }
    });
  }

  Future<void> setSeenOnboarding() async {
    seenOnboarding = true;
    await StorageService.instance.write(StorageKeys.hasSeenOnboarding, "true");
  }

  Future<Device> _initDeviceInfo() async {
    final packageInfo = await PackageInfo.fromPlatform();
    Device? device;
    if (Platform.isAndroid) {
      final androidInfo = await deviceInfo.androidInfo;
      device = Device(
        platform: 'android',
        model: androidInfo.model,
        osVersion: androidInfo.version.release,
        appVersion: packageInfo.version,
      );
    } else if (Platform.isIOS) {
      final iosInfo = await deviceInfo.iosInfo;
      device = Device(
        platform: 'ios',
        model: iosInfo.model,
        osVersion: iosInfo.systemVersion,
        appVersion: packageInfo.version,
      );
    } else {
      device = Device(
        platform: "UNKNOWN",
        model: "UNKNOWN",
        osVersion: "UNKNOWN",
        appVersion: packageInfo.version,
      );
    }
    return device;
  }
}
