import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

abstract final class RouteTransitions {
  static NoTransitionPage fade({
    required GoRouterState state,
    required Widget child,
  }) {
    return NoTransitionPage(
      key: state.pageKey,
      child: child,
    );
  }
}
