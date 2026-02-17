import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_ce/hive.dart';
import 'package:template_name/common/data/media_local_model.dart';
import 'package:template_name/common/repositories/local/media_local_repository.dart';
import 'package:template_name/common/service/media_local_service.dart';
import 'package:template_name/core/router/app_route_paths.dart';
import 'package:template_name/locator.dart';
import 'package:template_name/features/contacts/view/contacts_view.dart';
import 'package:template_name/features/home/controller/home_controller.dart';
import 'package:template_name/features/home/view/home_view.dart';
import 'package:template_name/features/home/view/see_all_view.dart';
import 'package:template_name/features/library/controller/library_controller.dart';
import 'package:template_name/features/library/controller/library_repository.dart';
import 'package:template_name/features/library/view/library_view.dart';
import 'package:template_name/features/main/main_wrapper.dart';
import 'package:template_name/features/main/main_wrapper_controller.dart';
import 'package:template_name/features/media_result/controller/media_result_controller.dart';
import 'package:template_name/features/media_result/view/media_result_view.dart';
import 'package:template_name/features/onboarding/controller/onboarding_controller.dart';
import 'package:template_name/features/onboarding/view/onboarding_view.dart';
import 'package:template_name/features/photo_generate/view/photo_generate_view.dart';
import 'package:template_name/features/settings/view/settings_view.dart';
import 'package:template_name/features/splash/controller/splash_controller.dart';
import 'package:template_name/features/splash/view/splash_view.dart';
import 'package:template_name/features/video/controller/video_controller.dart';
import 'package:template_name/features/video/view/video_view.dart';
import 'package:provider/provider.dart';

import '../../features/contacts/controller/contacts_controller.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: AppRoutePaths.splash,
  routes: [
    // --- Non-shell routes (no bottom nav) ---
    GoRoute(
      path: AppRoutePaths.splash,
      builder: (context, state) => ChangeNotifierProvider(
        create: (context) => SplashController(),
        child: SplashView(),
      ),
    ),
    GoRoute(
      path: AppRoutePaths.onboarding,
      builder: (context, state) => ChangeNotifierProvider(
        create: (context) => OnboardingController(),
        child: OnboardingView(),
      ),
    ),

    // --- Shell route (with bottom nav via MainWrapper) ---
    ShellRoute(
      builder: (context, state, child) {
        return ChangeNotifierProvider(
          create: (_) => getIt<MainWrapperController>(),
          child: MainWrapper(child: child),
        );
      },
      routes: [
        GoRoute(
          path: AppRoutePaths.home,
          pageBuilder: (context, state) => NoTransitionPage(
            child: ChangeNotifierProvider(
              create: (_) => getIt<HomeController>(),
              child: const HomeView(),
            ),
          ),
          routes: [
            GoRoute(
              path: 'see-all',
              builder: (context, state) {
                final extra = state.extra as Map<String, dynamic>?;
                if (extra == null) return const SizedBox.shrink();
                return SeeAllView(
                  title: extra['title'] as String,
                  controller: getIt<HomeController>(),
                  photosKey: extra['photosKey'] as String?,
                  videosKey: extra['videosKey'] as String?,
                );
              },
            ),
          ]
        ),
        GoRoute(
          path: AppRoutePaths.photo,
          pageBuilder: (context, state) =>
              NoTransitionPage(child: PhotoGenerateView()),
        ),
        GoRoute(
          path: AppRoutePaths.video,
          pageBuilder: (context, state) => NoTransitionPage(
            child: ChangeNotifierProvider(
              create: (context) => VideoController(),
              child: VideoView(),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutePaths.library,
          pageBuilder: (context, state) => NoTransitionPage(
            child: ChangeNotifierProvider(
              create: (context) => LibraryController(
                LibraryRepository(
                  MediaLocalService(MediaLocalRepository(Hive)),
                ),
              ),
              child: LibraryView(),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutePaths.settings,
          builder: (context, state) => const SettingsView(),
          routes: [
            GoRoute(
              path: AppRoutePaths.contacts,
              parentNavigatorKey: navigatorKey,
              builder: (context, state) => ChangeNotifierProvider(
                create: (context) => ContactsController(),
                builder: (context, child) => const ContactsView(),
              ),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: AppRoutePaths.mediaResultView,
      builder: (context, state) {
        final media = state.extra as MediaLocalModel;
        // MediaResultView, BaseView üzerinden GetIt ile controller'ı çözüyor.
        return ChangeNotifierProvider(
          create: (context) => MediaResultController(media),
          child: MediaResultView(media: media),
        );
      },
    ),
  ],
);
