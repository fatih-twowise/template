import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'app_route_paths.dart';
export 'app_route_paths.dart';
import '../../locator.dart';
import '../../features/contacts/view/contacts_view.dart';
import '../../features/home/view/home_view.dart';
import '../../features/main/main_wrapper.dart';
import '../../features/main/main_wrapper_controller.dart';
import '../../features/onboarding/view/onboarding_view.dart';
import '../../features/settings/view/settings_view.dart';
import '../../features/splash/view/splash_view.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: AppRoutePaths.splash,
  routes: [
    GoRoute(
      path: AppRoutePaths.splash,
      builder: (context, state) => const SplashView(),
    ),
    GoRoute(
      path: AppRoutePaths.onboarding,
      builder: (context, state) => const OnboardingView(),
    ),
    ShellRoute(
      builder: (context, state, child) => ChangeNotifierProvider(
        create: (_) => getIt<MainWrapperController>(),
        child: MainWrapper(child: child),
      ),
      routes: [
        GoRoute(
          path: AppRoutePaths.home,
          builder: (context, state) => const HomeView(),
        ),
        GoRoute(
          path: AppRoutePaths.settings,
          builder: (context, state) => const SettingsView(),
          routes: [
            GoRoute(
              path: AppRoutePaths.contacts,
              builder: (context, state) => const ContactsView(),
            ),
          ],
        ),
      ],
    ),
  ],
);
