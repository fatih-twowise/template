// lib/core/base/base_view.dart
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:pixo/locator.dart';
import 'package:pixo/core/base_state_management/base_change_notifier.dart';
import 'package:provider/provider.dart';

abstract class BaseView<T extends BaseChangeNotifier> extends StatefulWidget {
  const BaseView({super.key, this.controllerBuilder});

  final T Function(BuildContext context)? controllerBuilder;

  @override
  State<BaseView<T>> createState() => _BaseViewState<T>();

  Widget buildView(BuildContext context, T controller);
}

class _BaseViewState<T extends BaseChangeNotifier> extends State<BaseView<T>> {
  late final T controller;

  @override
  void initState() {
    super.initState();
    if (widget.controllerBuilder != null) {
      controller = widget.controllerBuilder!(context);
    } else {
      controller = getIt<T>();
    }

    controller.initController();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        controller.setContext(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<T>.value(
      value: controller,
      child: widget.buildView(context, controller),
    );
  }
}
