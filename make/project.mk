# Proje oluşturma, klasörler, paketler, asset'ler

create:
	@echo "🚀 Flutter projesi oluşturuluyor: $(NAME)..."
	@flutter create --org $(ORG) --description $(DESCRIPTION) --project-name $(NAME) ./$(PROJECT_DIR)

directories:
	@echo "📂 Klasör yapısı oluşturuluyor..."
	@mkdir -p $(PROJECT_DIR)/lib/common/widgets
	@mkdir -p $(PROJECT_DIR)/lib/common/extensions
	@mkdir -p $(PROJECT_DIR)/lib/core/constants
	@mkdir -p $(PROJECT_DIR)/lib/core/init/theme
	@mkdir -p $(PROJECT_DIR)/lib/core/init/network
	@mkdir -p $(PROJECT_DIR)/lib/core/utils
	@mkdir -p $(PROJECT_DIR)/lib/features/auth

packages:
	@echo "📦 Paketler yükleniyor..."
	@cd $(PROJECT_DIR) && flutter pub add dio flutter_bloc get_it go_router json_annotation equatable cached_network_image provider injectable hive_flutter device_info_plus package_info_plus shared_preferences
	@cd $(PROJECT_DIR) && flutter pub add --dev build_runner json_serializable flutter_launcher_icons flutter_lints injectable_generator

assets:
	@echo "🖼 Asset klasörleri oluşturuluyor..."
	@mkdir -p $(PROJECT_DIR)/assets/images
	@mkdir -p $(PROJECT_DIR)/assets/icons
	@mkdir -p $(PROJECT_DIR)/assets/fonts
