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
	@echo "🔤 Fontlar pubspec.yaml dosyasına işleniyor..."
	@echo "import 'dart:io';" > $(PROJECT_DIR)/font_setup.dart
	@echo "void main() {" >> $(PROJECT_DIR)/font_setup.dart
	@echo "  final pubspec = File('pubspec.yaml');" >> $(PROJECT_DIR)/font_setup.dart
	@echo "  final lines = pubspec.readAsLinesSync();" >> $(PROJECT_DIR)/font_setup.dart
	@echo "  final fontsDir = Directory('assets/fonts');" >> $(PROJECT_DIR)/font_setup.dart
	@echo "  if (!fontsDir.existsSync()) return;" >> $(PROJECT_DIR)/font_setup.dart
	@echo "  final folders = fontsDir.listSync().whereType<Directory>().toList();" >> $(PROJECT_DIR)/font_setup.dart
	@echo "  if (folders.isEmpty) return;" >> $(PROJECT_DIR)/font_setup.dart
	@echo "  List<String> newLines = [];" >> $(PROJECT_DIR)/font_setup.dart
	@echo "  bool inFlutter = false;" >> $(PROJECT_DIR)/font_setup.dart
	@echo "  bool fontsAdded = false;" >> $(PROJECT_DIR)/font_setup.dart
	@echo "  for (var line in lines) {" >> $(PROJECT_DIR)/font_setup.dart
	@echo "    newLines.add(line);" >> $(PROJECT_DIR)/font_setup.dart
	@echo "    if (line.trim() == 'flutter:') inFlutter = true;" >> $(PROJECT_DIR)/font_setup.dart
	@echo "    if (inFlutter && line.contains('uses-material-design: true') && !fontsAdded) {" >> $(PROJECT_DIR)/font_setup.dart
	@echo "      newLines.add('  fonts:');" >> $(PROJECT_DIR)/font_setup.dart
	@echo "      for (var folder in folders) {" >> $(PROJECT_DIR)/font_setup.dart
	@echo "        var familyName = folder.uri.pathSegments.where((s) => s.isNotEmpty).last;" >> $(PROJECT_DIR)/font_setup.dart
	@echo "        var files = folder.listSync().where((f) => f.path.endsWith('.ttf') || f.path.endsWith('.otf'));" >> $(PROJECT_DIR)/font_setup.dart
	@echo "        if (files.isNotEmpty) {" >> $(PROJECT_DIR)/font_setup.dart
	@echo "          newLines.add('    - family: \$$familyName');" >> $(PROJECT_DIR)/font_setup.dart
	@echo "          newLines.add('      fonts:');" >> $(PROJECT_DIR)/font_setup.dart
	@echo "          for (var file in files) {" >> $(PROJECT_DIR)/font_setup.dart
	@echo "             var assetPath = file.path.replaceAll(r'\\', '/');" >> $(PROJECT_DIR)/font_setup.dart
	@echo "             newLines.add('        - asset: \$$assetPath');" >> $(PROJECT_DIR)/font_setup.dart
	@echo "          }" >> $(PROJECT_DIR)/font_setup.dart
	@echo "        }" >> $(PROJECT_DIR)/font_setup.dart
	@echo "      }" >> $(PROJECT_DIR)/font_setup.dart
	@echo "      fontsAdded = true;" >> $(PROJECT_DIR)/font_setup.dart
	@echo "    }" >> $(PROJECT_DIR)/font_setup.dart
	@echo "  }" >> $(PROJECT_DIR)/font_setup.dart
	@echo "  pubspec.writeAsStringSync(newLines.join(Platform.lineTerminator));" >> $(PROJECT_DIR)/font_setup.dart
	@echo "}" >> $(PROJECT_DIR)/font_setup.dart
	@cd $(PROJECT_DIR) && dart run font_setup.dart
	@rm $(PROJECT_DIR)/font_setup.dart
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: register fonts" >/dev/null 2>&1 || true
	@echo "✅ Font kayıtları tamamlandı."
