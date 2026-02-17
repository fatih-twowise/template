import 'package:injectable/injectable.dart';

import '../../../core/base_state_management/base_change_notifier.dart';

@injectable
class MainWrapperController extends BaseChangeNotifier {
  MainWrapperController();

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  void setIndex(int index) {
    if (_currentIndex != index) {
      _currentIndex = index;
      safeNotifyListeners();
    }
  }

  @override
  Future<void> init() async {}
}
