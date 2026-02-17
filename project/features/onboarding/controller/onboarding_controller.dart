import '../../../core/base_state_management/base_change_notifier.dart';
import '../../../core/router/app_route_paths.dart';

import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

@injectable
class OnboardingController extends BaseChangeNotifier {
  OnboardingController();

  @override
  Future<void> init() async {}

  void goToHome() {
    if (context != null) {
      context!.go(AppRoutePaths.home);
    }
  }
}
