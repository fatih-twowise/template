import '../../../core/base_state_management/base_change_notifier.dart';
import '../../../core/router/app_route_paths.dart';

import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

@injectable
class SplashController extends BaseChangeNotifier {
  SplashController();

  @override
  Future<void> init() async {
    // Örnek: kısa gecikme sonrası onboarding'e git
    await Future.delayed(const Duration(seconds: 1));
    if (context != null) {
      context!.go(AppRoutePaths.onboarding);
    }
  }
}
