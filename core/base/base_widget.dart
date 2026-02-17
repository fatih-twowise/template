// lib/core/base/reactive_base_widget.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:template_name/core/base_state_management/base_change_notifier.dart';

abstract class ReactiveBaseWidget<T extends BaseChangeNotifier>
    extends StatelessWidget {
  const ReactiveBaseWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<T>(
      builder: (context, controller, child) {
        return buildWidget(context, controller);
      },
    );
  }

  Widget buildWidget(BuildContext context, T controller);
}
