import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../network/api_service.dart';
import '../../locator.dart';

// -------------------------------------------------------------
// Aşağıdaki import ve kod blokları eski projeden taşındı.
// Şu anda template'te aktif değiller; ihtiyacın olduğunda
// ilgili paketleri `pubspec.yaml`'a ekleyip yorumdan çıkarabilirsin.
// -------------------------------------------------------------
//
// import 'dart:developer' show log;
// import 'dart:io';
//
// import 'package:adapty_flutter/adapty_flutter.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_crashlytics/firebase_crashlytics.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/foundation.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:your_app/core/environment/app_env.dart';
// import 'package:your_app/core/service/adapty/adapty_service.dart';
// import 'package:your_app/core/service/adapty/model/adapty_config.dart';
// import 'package:your_app/core/service/appsflyer/appsflyer.dart';
// import 'package:your_app/core/service/fcm/fcm_background_handler.dart';
// import 'package:your_app/core/service/fcm/fcm_service.dart';
// import 'package:your_app/core/service/meta/meta_service.dart';
// import 'package:your_app/firebase_options.dart';
//

final class AppInitialize {
  AppInitialize._();

  static Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    await configureDependencies();

    // Örnek: cihaz yönlendirmesini dikey olarak kilitle
    // İstersen bunu ayrı bir service'e taşıyabilirsin.
    await SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp],
    );

    // API servisinin temel initialization'ı
    ApiService.instance.init();

    // -------------------------------------------------------------
    // Eski projeden gelen Adapty / AppsFlyer / Meta / Firebase /
    // Crashlytics / FCM init akışı.
    // Gerekli paketleri ekleyip ihtiyacına göre açıp düzenleyebilirsin.
    // -------------------------------------------------------------
    //
    // if (Platform.isIOS) {
    //   final status = await Permission.appTrackingTransparency.status;
    //   if (status == PermissionStatus.denied) {
    //     await Permission.appTrackingTransparency.request();
    //   }
    // }
    //
    // AdaptyService.setup(
    //   AdaptyConfig(
    //     logLevel: kDebugMode ? AdaptyLogLevel.debug : AdaptyLogLevel.error,
    //     apiKey: AppEnv.instance.adaptyApiKey,
    //   ),
    // );
    // await AdaptyService.instance.init();
    // if (kDebugMode) {
    //   AdaptyService.instance.adapty.setupAfterHotRestart();
    // }
    //
    // await AppsFlyerService.instance.init();
    // MetaService.instance.init();
    //
    // await Firebase.initializeApp(
    //   options: DefaultFirebaseOptions.currentPlatform,
    // );
    //
    // FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    //
    // await FCMService.instance.init(
    //   onTokenRefresh: (token) {
    //     log('FCMService: Token refreshed - $token');
    //   },
    //   onForegroundMessage: (message) async {
    //     log(
    //       'FCMService: Foreground message - '
    //       '${message.notification?.title ?? 'No title'}',
    //     );
    //   },
    // );
    //
    // FlutterError.onError = (errorDetails) {
    //   unawaited(
    //     FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails),
    //   );
    // };
    //
    // PlatformDispatcher.instance.onError = (error, stack) {
    //   unawaited(
    //     FirebaseCrashlytics.instance.recordError(error, stack, fatal: true),
    //   );
    //   return true;
    // };
  }
}
