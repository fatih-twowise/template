# Proje oluşturma, git init, bundle id fix, klasörler, paketler, asset'ler

create:
	@echo "🚀 Flutter projesi oluşturuluyor: $(NAME)..."
	@flutter create --org $(ORG) --description $(DESCRIPTION) --project-name $(NAME) ./$(PROJECT_DIR)
	@echo "✅ Proje oluşturma tamamlandı."

git_init:
	@echo "🔧 Git repo hazırlanıyor (dev branch)..."
	@cd $(PROJECT_DIR) && \
	if [ ! -d ".git" ]; then \
		git init >/dev/null 2>&1; \
		git checkout -b dev >/dev/null 2>&1 || git switch -c dev >/dev/null 2>&1; \
	else \
		git checkout dev >/dev/null 2>&1 || git switch dev >/dev/null 2>&1 || git switch -c dev >/dev/null 2>&1; \
	fi
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: init project" >/dev/null 2>&1 || true
	@echo "✅ Git init ve dev branch hazır."

bundle_ids:
	@echo "🆔 Bundle ID'ler güncelleniyor (Android + iOS -> $(ORG))..."
	@cd $(PROJECT_DIR)/android && sed -i '' 's/^[[:space:]]*applicationId = \".*\"/        applicationId = \"$(ORG)\"/' app/build.gradle.kts && sed -i '' 's/^[[:space:]]*namespace = \".*\"/    namespace = \"$(ORG)\"/' app/build.gradle.kts
	@cd $(PROJECT_DIR)/ios && sed -i '' 's/PRODUCT_BUNDLE_IDENTIFIER = [^;]*;/PRODUCT_BUNDLE_IDENTIFIER = $(ORG);/g' Runner.xcodeproj/project.pbxproj
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: fix bundle identifiers" >/dev/null 2>&1 || true
	@echo "✅ Bundle ID güncellemesi tamamlandı."

directories:
	@echo "📂 Klasör yapısı oluşturuluyor..."
	@mkdir -p $(PROJECT_DIR)/lib/common/widgets
	@mkdir -p $(PROJECT_DIR)/lib/common/extensions
	@mkdir -p $(PROJECT_DIR)/lib/core/utils/theme
	@mkdir -p $(PROJECT_DIR)/lib/core/utils/constants
	@mkdir -p $(PROJECT_DIR)/lib/features/auth
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: setup directories" >/dev/null 2>&1 || true
	@echo "✅ Klasör yapısı tamamlandı."

packages:
	@echo "📦 Paketler yükleniyor (pubspec.yaml baştan yazılıyor)..."
	@cd $(PROJECT_DIR) && rm -f pubspec.yaml && \
		echo "name: $(NAME)" >> pubspec.yaml && \
		echo "description: $(DESCRIPTION)" >> pubspec.yaml && \
		echo "publish_to: 'none'" >> pubspec.yaml && \
		echo "version: 1.0.0+1" >> pubspec.yaml && \
		echo "" >> pubspec.yaml && \
		echo "environment:" >> pubspec.yaml && \
		echo "  sdk: ^3.10.4" >> pubspec.yaml && \
		echo "" >> pubspec.yaml && \
		echo "  # Flutter SDK & Platform" >> pubspec.yaml && \
		echo "dependencies:" >> pubspec.yaml && \
		echo "  flutter:" >> pubspec.yaml && \
		echo "    sdk: flutter" >> pubspec.yaml && \
		echo "  flutter_localizations:" >> pubspec.yaml && \
		echo "    sdk: flutter" >> pubspec.yaml && \
		echo "" >> pubspec.yaml && \
		echo "  # UI & Icons" >> pubspec.yaml && \
		echo "  cupertino_icons: ^1.0.8" >> pubspec.yaml && \
		echo "" >> pubspec.yaml && \
		echo "  # Networking & Data" >> pubspec.yaml && \
		echo "  dio: ^5.9.1" >> pubspec.yaml && \
		echo "  flutter_bloc: ^9.1.1" >> pubspec.yaml && \
		echo "  get_it: ^9.2.0" >> pubspec.yaml && \
		echo "  go_router: ^17.1.0" >> pubspec.yaml && \
		echo "  json_annotation: ^4.10.0" >> pubspec.yaml && \
		echo "  equatable: ^2.0.8" >> pubspec.yaml && \
		echo "" >> pubspec.yaml && \
		echo "  # UI Helpers" >> pubspec.yaml && \
		echo "  cached_network_image: ^3.4.1" >> pubspec.yaml && \
		echo "  provider: ^6.1.5+1" >> pubspec.yaml && \
		echo "" >> pubspec.yaml && \
		echo "  # DI & Codegen" >> pubspec.yaml && \
		echo "  injectable: ^2.7.1+4" >> pubspec.yaml && \
		echo "" >> pubspec.yaml && \
		echo "  # Storage" >> pubspec.yaml && \
		echo "  hive_flutter: ^1.1.0" >> pubspec.yaml && \
		echo "  device_info_plus: ^12.3.0" >> pubspec.yaml && \
		echo "  package_info_plus: ^9.0.0" >> pubspec.yaml && \
		echo "  shared_preferences: ^2.5.4" >> pubspec.yaml && \
		echo "  flutter_secure_storage: ^10.0.0" >> pubspec.yaml && \
		echo "" >> pubspec.yaml && \
		echo "  # Localization & Intl" >> pubspec.yaml && \
		echo "  intl: ^0.20.2" >> pubspec.yaml && \
		echo "" >> pubspec.yaml && \
		echo "dev_dependencies:" >> pubspec.yaml && \
		echo "  flutter_test:" >> pubspec.yaml && \
		echo "    sdk: flutter" >> pubspec.yaml && \
		echo "  flutter_lints: ^6.0.0" >> pubspec.yaml && \
		echo "  build_runner: ^2.11.1" >> pubspec.yaml && \
		echo "  json_serializable: ^6.12.0" >> pubspec.yaml && \
		echo "  flutter_launcher_icons: ^0.14.4" >> pubspec.yaml && \
		echo "  injectable_generator: ^2.12.0" >> pubspec.yaml && \
		echo "" >> pubspec.yaml && \
		echo "flutter:" >> pubspec.yaml && \
		echo "  generate: true" >> pubspec.yaml && \
		echo "  uses-material-design: true" >> pubspec.yaml && \
		echo "  assets:" >> pubspec.yaml && \
		echo "    - assets/images/" >> pubspec.yaml && \
		echo "    - assets/icons/" >> pubspec.yaml && \
		echo "    - assets/l10n/" >> pubspec.yaml && \
		echo "  fonts:" >> pubspec.yaml && \
		echo "    - family: Manrope" >> pubspec.yaml && \
		echo "      fonts:" >> pubspec.yaml && \
		echo "        - asset: assets/fonts/Manrope/Manrope-Medium.ttf" >> pubspec.yaml && \
		echo "        - asset: assets/fonts/Manrope/Manrope-SemiBold.ttf" >> pubspec.yaml && \
		echo "        - asset: assets/fonts/Manrope/Manrope-ExtraBold.ttf" >> pubspec.yaml && \
		echo "        - asset: assets/fonts/Manrope/Manrope-Regular.ttf" >> pubspec.yaml && \
		echo "        - asset: assets/fonts/Manrope/Manrope-ExtraLight.ttf" >> pubspec.yaml && \
		echo "        - asset: assets/fonts/Manrope/Manrope-Light.ttf" >> pubspec.yaml && \
		echo "        - asset: assets/fonts/Manrope/Manrope-Bold.ttf" >> pubspec.yaml
	@cd $(PROJECT_DIR) && flutter pub get
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: add dependencies" >/dev/null 2>&1 || true
	@echo "✅ Paket kurulumu ve pubspec.yaml oluşturma tamamlandı."

assets:
	@echo "🖼 Asset klasörleri oluşturuluyor..."
	@mkdir -p $(PROJECT_DIR)/assets/images
	@mkdir -p $(PROJECT_DIR)/assets/icons
	@mkdir -p $(PROJECT_DIR)/assets/fonts
	@mkdir -p $(PROJECT_DIR)/assets/l10n
	@cd $(PROJECT_DIR)/assets/l10n && \
		echo '{ "app_name": "$(NAME)", "validatorEmailRequired": "Email is required.", "validatorEmailInvalid": "Email is invalid." }' > app_en.arb && \
		cp app_en.arb app_tr.arb && \
		cp app_en.arb app_de.arb && \
		cp app_en.arb app_es.arb && \
		cp app_en.arb app_fr.arb && \
		cp app_en.arb app_pt.arb && \
		cp app_en.arb app_ru.arb && \
		cp app_en.arb app_vi.arb && \
		cp app_en.arb app_ar.arb && \
		cp app_en.arb app_zh.arb && \
		cp app_en.arb app_zh_Hans.arb && \
		cp app_en.arb app_zh_Hant.arb
	@cd $(PROJECT_DIR) && printf "\n# Generated localization files\nlib/core/languages/generated/\n" >> .gitignore
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: setup assets structure" >/dev/null 2>&1 || true
	@echo "✅ Asset klasörleri hazır."
