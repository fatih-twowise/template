import 'package:flutter/material.dart';

import '../../../core/base/base_view.dart';
import '../controller/home_controller.dart';

class HomeView extends BaseView<HomeController> {
  const HomeView({super.key});

  @override
  Widget buildView(BuildContext context, HomeController controller) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Text(
          'Home',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
