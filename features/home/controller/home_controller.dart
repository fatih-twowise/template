import 'package:injectable/injectable.dart';

import '../../../core/base_state_management/base_change_notifier.dart';

@injectable
class HomeController extends BaseChangeNotifier {
  HomeController();

  @override
  Future<void> init() async {}
}
