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
	@mkdir -p $(PROJECT_DIR)/lib/core/constants
	@mkdir -p $(PROJECT_DIR)/lib/core/init/theme
	@mkdir -p $(PROJECT_DIR)/lib/core/init/network
	@mkdir -p $(PROJECT_DIR)/lib/core/utils
	@mkdir -p $(PROJECT_DIR)/lib/features/auth
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: setup directories" >/dev/null 2>&1 || true
	@echo "✅ Klasör yapısı tamamlandı."

packages:
	@echo "📦 Paketler yükleniyor..."
	@cd $(PROJECT_DIR) && flutter pub add dio flutter_bloc get_it go_router json_annotation equatable cached_network_image provider injectable hive_flutter device_info_plus package_info_plus shared_preferences flutter_secure_storage
	@cd $(PROJECT_DIR) && flutter pub add --dev build_runner json_serializable flutter_launcher_icons flutter_lints injectable_generator
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: add dependencies" >/dev/null 2>&1 || true
	@echo "✅ Paket kurulumu tamamlandı."

assets:
	@echo "🖼 Asset klasörleri oluşturuluyor..."
	@mkdir -p $(PROJECT_DIR)/assets/images
	@mkdir -p $(PROJECT_DIR)/assets/icons
	@mkdir -p $(PROJECT_DIR)/assets/fonts
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: setup assets structure" >/dev/null 2>&1 || true
	@echo "✅ Asset klasörleri hazır."
