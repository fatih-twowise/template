import 'package:injectable/injectable.dart';

import '../../../core/base_state_management/base_change_notifier.dart';

@injectable
class SettingsController extends BaseChangeNotifier {
  SettingsController();

  @override
  Future<void> init() async {}
}
