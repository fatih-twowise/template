# Launcher icon, tema, font kayıt

generate_config:
	@echo "flutter_launcher_icons:" > $(PROJECT_DIR)/flutter_launcher_icons.yaml
	@echo "  android: \"launcher_icon\"" >> $(PROJECT_DIR)/flutter_launcher_icons.yaml
	@echo "  ios: true" >> $(PROJECT_DIR)/flutter_launcher_icons.yaml
	@echo "  image_path: \"assets/icons/app_icon.png\"" >> $(PROJECT_DIR)/flutter_launcher_icons.yaml
	@echo "  min_sdk_android: 21" >> $(PROJECT_DIR)/flutter_launcher_icons.yaml
	@echo "  remove_alpha_ios: true" >> $(PROJECT_DIR)/flutter_launcher_icons.yaml
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: add launcher icons config" >/dev/null 2>&1 || true
	@echo "✅ Launcher icon konfigürasyonu yazıldı."

run_icon_gen:
	@if [ -f "$(SOURCE_ICON)" ]; then cd $(PROJECT_DIR) && dart run flutter_launcher_icons -f flutter_launcher_icons.yaml; fi
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: generate launcher icons" >/dev/null 2>&1 || true
	@echo "✅ Launcher icon üretimi tamamlandı."

setup_theme:
	@echo "🎨 Tema dosyaları entegre ediliyor..."
	@if [ -f "$(SOURCE_COLORS)" ]; then cp $(SOURCE_COLORS) $(PROJECT_DIR)/lib/core/utils/constants/color_constants.dart; else echo "class AppColors {}" > $(PROJECT_DIR)/lib/core/utils/constants/color_constants.dart; fi
	@if [ -f "$(SOURCE_STYLES)" ]; then cp $(SOURCE_STYLES) $(PROJECT_DIR)/lib/core/utils/theme/app_text_styles.dart; else echo "class AppTextStyles {}" > $(PROJECT_DIR)/lib/core/utils/theme/app_text_styles.dart; fi
	@echo "import 'package:flutter/material.dart';" > $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "import '../constants/color_constants.dart';" >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "import 'app_text_styles.dart';" >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "" >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "class AppTheme {" >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "  static ThemeData get lightTheme {" >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "    return ThemeData(" >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "      useMaterial3: true," >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "      colorScheme: ColorScheme.fromSeed(" >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "        seedColor: AppColors.primaryGreen," >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "        primary: AppColors.primaryGreen," >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "        background: AppColors.background," >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "        surface: AppColors.secDark," >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "        error: AppColors.error100," >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "      )," >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "      scaffoldBackgroundColor: AppColors.background," >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "      textTheme: TextTheme(" >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "        titleLarge: AppTextStyles.h1Semibold," >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "        titleMedium: AppTextStyles.h2Semibold," >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "        bodyLarge: AppTextStyles.body1Regular," >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "        bodyMedium: AppTextStyles.body2Regular," >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "        labelLarge: AppTextStyles.button," >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "      )," >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "    );" >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "  }" >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@echo "}" >> $(PROJECT_DIR)/lib/core/utils/theme/app_theme.dart
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: setup theme" >/dev/null 2>&1 || true
	@echo "✅ Tema kurulumu tamamlandı."

register_fonts:
	@echo "🔤 Fontlar zaten pubspec.yaml içinde sabit olarak tanımlı, ekstra işlem yapılmıyor."
	@cd $(PROJECT_DIR) && git add pubspec.yaml >/dev/null 2>&1 && git commit -m "chore: confirm font config" >/dev/null 2>&1 || true
	@echo "✅ Font kayıt adımı (no-op) tamamlandı."
