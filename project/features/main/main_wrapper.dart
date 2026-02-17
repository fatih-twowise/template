import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_route_paths.dart';
import 'main_wrapper_controller.dart';

class MainWrapper extends StatelessWidget {
  const MainWrapper({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).matchedLocation;
    final index = path == AppRoutePaths.home ? 0 : 1;
    // Controller getIt ile sağlanıyor; gerekirse context.read<MainWrapperController>()
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) {
          if (i == 0) {
            context.go(AppRoutePaths.home);
          } else {
            context.go(AppRoutePaths.settings);
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
