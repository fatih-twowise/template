import '../network/api_service.dart';
import '../storage/i_storage_service.dart';
import '../storage/storage_service.dart';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

@module
abstract class RegisterModule {
  @preResolve
  Future<HiveInterface> get hive async {
    await Hive.initFlutter();
    // Kendi adapter'larınızı ekleyin:
    // Hive.registerAdapter<MediaWaitingModel>(MediaWaitingModelAdapter());
    // Hive.registerAdapter<MediaLocalModel>(MediaLocalModelAdapter());
    return Hive;
  }

  @lazySingleton
  ApiService get apiService => ApiService.instance;

  @lazySingleton
  IStorageService get storageService => StorageService.instance;
}
