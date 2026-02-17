import 'package:flutter/material.dart';

import '../../../core/base/base_view.dart';
import '../controller/settings_controller.dart';

class SettingsView extends BaseView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget buildView(BuildContext context, SettingsController controller) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: Text(
          'Settings',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
    );
  }
}
