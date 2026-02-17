import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';

import '../network/api_service.dart';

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
}
