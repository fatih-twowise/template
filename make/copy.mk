# Kaynak kopyalama, module paketleri, locator, router

copy_resources:
	@echo "🚚 Kaynaklar taşınıyor..."
	@if [ -f "$(SOURCE_ICON)" ]; then cp $(SOURCE_ICON) $(PROJECT_DIR)/assets/icons/app_icon.png; fi
	@if [ -d "$(SOURCE_FONTS_DIR)" ]; then \
		echo "✅ Font klasörleri kopyalanıyor..."; \
		cp -r $(SOURCE_FONTS_DIR)/* $(PROJECT_DIR)/assets/fonts/; \
	fi
	@if [ -d "style/icons" ]; then \
		echo "✅ Icon dosyaları kopyalanıyor..."; \
		mkdir -p $(PROJECT_DIR)/assets/icons; \
		cp -r style/icons/* $(PROJECT_DIR)/assets/icons/; \
	fi
	@if [ -d "style/flags" ]; then \
		echo "✅ Ülke bayrakları kopyalanıyor..."; \
		mkdir -p $(PROJECT_DIR)/assets/images/flags; \
		cp -r style/flags/* $(PROJECT_DIR)/assets/images/flags/; \
	fi
	@if [ -d "project/core" ]; then \
		echo "✅ Core mimari yapısı kopyalanıyor..."; \
		cp -r project/core $(PROJECT_DIR)/lib/; \
	fi
	@if [ -d "project/common" ]; then \
		echo "✅ Common katmanı kopyalanıyor..."; \
		cp -r project/common $(PROJECT_DIR)/lib/; \
	fi
	@if [ -d "project/features" ]; then \
		echo "✅ Feature'lar kopyalanıyor..."; \
		cp -r project/features $(PROJECT_DIR)/lib/; \
	fi
	@if [ -d "project/$(MODULE_DIR)" ]; then \
		echo "✅ Module paketleri kopyalanıyor..."; \
		cp -r project/$(MODULE_DIR) $(PROJECT_DIR)/; \
	fi
	@if [ -d "project/generator" ]; then \
		echo "✅ Asset generator klasörü kopyalanıyor..."; \
		cp -r project/generator $(PROJECT_DIR)/generator; \
	fi
	@if [ -f "project/makefile" ]; then \
		echo "✅ Proje özel makefile'ı köke kopyalanıyor..."; \
		cp project/makefile $(PROJECT_DIR)/makefile; \
	fi
	@if [ -f "l10n.yaml" ]; then \
		echo "✅ l10n.yaml kopyalanıyor..."; \
		cp l10n.yaml $(PROJECT_DIR)/l10n.yaml; \
	fi
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: copy resources" >/dev/null 2>&1 || true
	@echo "✅ Kaynak kopyalama tamamlandı."

# module/ altındaki her paketi (pubspec.yaml olan klasör) projeye path dependency olarak ekle
add_module_deps:
	@if [ ! -d "$(PROJECT_DIR)/$(MODULE_DIR)" ]; then exit 0; fi; \
	cd $(PROJECT_DIR) && \
	for d in $(MODULE_DIR)/*/; do \
		pkg=$$(basename "$$d"); \
		if [ -f "$$d/pubspec.yaml" ] && [ "$$pkg" != "example" ]; then \
			echo "📦 Lokal paket ekleniyor: $$pkg"; \
			flutter pub add $$pkg --path="$${d%/}"; \
		fi; \
	done
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: add local module dependencies" >/dev/null 2>&1 || true
	@echo "✅ Lokal module bağımlılıkları eklendi."

create_locator:
	@echo "📌 Locator (Injectable + GetIt) oluşturuluyor..."
	@echo "import 'package:get_it/get_it.dart';" > $(PROJECT_DIR)/lib/locator.dart
	@echo "import 'package:injectable/injectable.dart';" >> $(PROJECT_DIR)/lib/locator.dart
	@echo "" >> $(PROJECT_DIR)/lib/locator.dart
	@echo "import 'locator.config.dart';" >> $(PROJECT_DIR)/lib/locator.dart
	@echo "" >> $(PROJECT_DIR)/lib/locator.dart
	@echo "final getIt = GetIt.instance;" >> $(PROJECT_DIR)/lib/locator.dart
	@echo "" >> $(PROJECT_DIR)/lib/locator.dart
	@echo "@InjectableInit(" >> $(PROJECT_DIR)/lib/locator.dart
	@echo "  initializerName: 'init'," >> $(PROJECT_DIR)/lib/locator.dart
	@echo "  preferRelativeImports: true," >> $(PROJECT_DIR)/lib/locator.dart
	@echo "  asExtension: true," >> $(PROJECT_DIR)/lib/locator.dart
	@echo ")" >> $(PROJECT_DIR)/lib/locator.dart
	@echo "Future<void> configureDependencies() async => getIt.init();" >> $(PROJECT_DIR)/lib/locator.dart
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: setup locator" >/dev/null 2>&1 || true
	@echo "✅ Locator oluşturma tamamlandı."

run_build_runner:
	@echo "🔧 build_runner ile locator.config.dart üretiliyor..."
	@cd $(PROJECT_DIR) && dart run build_runner build --delete-conflicting-outputs
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: generate locator.config.dart" >/dev/null 2>&1 || true
	@echo "✅ build_runner ile DI config üretimi tamamlandı."

setup_minimal_router:
	@echo "🛣 Router yazılıyor (splash / onboarding / shell: home + settings)..."
	@if [ ! -f "$(PROJECT_DIR)/lib/core/router/app_router.dart" ]; then \
		echo "⚠️  Mevcut router bulunamadı, minimal router oluşturuluyor..."; \
		echo "import 'package:flutter/material.dart';" > $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "import 'package:go_router/go_router.dart';" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "import 'package:provider/provider.dart';" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "import 'app_route_paths.dart';" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "import '../../locator.dart';" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "import '../../features/splash/view/splash_view.dart';" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "import '../../features/onboarding/view/onboarding_view.dart';" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "import '../../features/main/main_wrapper.dart';" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "import '../../features/main/main_wrapper_controller.dart';" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "import '../../features/home/view/home_view.dart';" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "import '../../features/settings/view/settings_view.dart';" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "final GoRouter appRouter = GoRouter(" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "  navigatorKey: navigatorKey," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "  initialLocation: AppRoutePaths.splash," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "  routes: [" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "    GoRoute(" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "      path: AppRoutePaths.splash," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "      builder: (context, state) => const SplashView()," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "    )," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "    GoRoute(" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "      path: AppRoutePaths.onboarding," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "      builder: (context, state) => const OnboardingView()," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "    )," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "    ShellRoute(" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "      builder: (context, state, child) => ChangeNotifierProvider(" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "        create: (_) => getIt<MainWrapperController>()," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "        child: MainWrapper(child: child)," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "      )," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "      routes: [" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "        GoRoute(" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "          path: AppRoutePaths.home," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "          builder: (context, state) => const HomeView()," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "        )," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "        GoRoute(" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "          path: AppRoutePaths.settings," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "          builder: (context, state) => const SettingsView()," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "        )," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "      ]," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "    )," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "  ]," >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo ");" >> $(PROJECT_DIR)/lib/core/router/app_router.dart; \
		echo "mixin AppRoutePaths {" > $(PROJECT_DIR)/lib/core/router/app_route_paths.dart; \
		echo "  static const String splash = '/splash';" >> $(PROJECT_DIR)/lib/core/router/app_route_paths.dart; \
		echo "  static const String onboarding = '/onboarding';" >> $(PROJECT_DIR)/lib/core/router/app_route_paths.dart; \
		echo "  static const String home = '/home';" >> $(PROJECT_DIR)/lib/core/router/app_route_paths.dart; \
		echo "  static const String settings = '/settings';" >> $(PROJECT_DIR)/lib/core/router/app_route_paths.dart; \
		echo "}" >> $(PROJECT_DIR)/lib/core/router/app_route_paths.dart; \
		cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: setup router" >/dev/null 2>&1 || true; \
		echo "✅ Minimal router kurulumu tamamlandı."; \
	else \
		echo "✅ Mevcut router bulundu, minimal router oluşturulmadı."; \
	fi
