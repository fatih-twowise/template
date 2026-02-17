# ==========================================
# FLUTTER PROJECT GENERATOR (FIXED FONT SCRIPT)
# ==========================================

NAME ?= geo_finder
ORG ?= co.twowise.geo.finder
DESCRIPTION ?= "A new Flutter project"

# Proje Dizini
PROJECT_DIR := $(NAME)

# Kaynak Dosyalar
SOURCE_ICON := icon.png
SOURCE_COLORS := app_colors.dart
SOURCE_STYLES := app_text_styles.dart
SOURCE_FONTS_DIR := fonts

.PHONY: all create directories packages assets copy_resources generate_config run_icon_gen setup_theme register_fonts clean_main message

# ------------------------------------------
# ANA KOMUT
# ------------------------------------------
new: create directories packages assets copy_resources generate_config run_icon_gen setup_theme register_fonts clean_main message

# 1. Proje Oluşturma
create:
	@echo "🚀 Flutter projesi oluşturuluyor: $(NAME)..."
	@flutter create --org $(ORG) --description $(DESCRIPTION) --project-name $(NAME) ./$(PROJECT_DIR)

# 2. Klasör Yapısı
directories:
	@echo "📂 Klasör yapısı oluşturuluyor..."
	@mkdir -p $(PROJECT_DIR)/lib/common/widgets
	@mkdir -p $(PROJECT_DIR)/lib/common/extensions
	@mkdir -p $(PROJECT_DIR)/lib/core/constants
	@mkdir -p $(PROJECT_DIR)/lib/core/init/theme
	@mkdir -p $(PROJECT_DIR)/lib/core/init/network
	@mkdir -p $(PROJECT_DIR)/lib/core/utils
	@mkdir -p $(PROJECT_DIR)/lib/features/home/view
	@mkdir -p $(PROJECT_DIR)/lib/features/home/viewmodel
	@mkdir -p $(PROJECT_DIR)/lib/features/auth

# 3. Paketler
packages:
	@echo "📦 Paketler yükleniyor..."
	@cd $(PROJECT_DIR) && flutter pub add dio flutter_bloc get_it go_router json_annotation equatable cached_network_image
	@cd $(PROJECT_DIR) && flutter pub add --dev build_runner json_serializable flutter_launcher_icons flutter_lints

# 4. Asset Klasörleri
assets:
	@echo "🖼 Asset klasörleri oluşturuluyor..."
	@mkdir -p $(PROJECT_DIR)/assets/images
	@mkdir -p $(PROJECT_DIR)/assets/icons
	@mkdir -p $(PROJECT_DIR)/assets/fonts

# 5. Kaynakları Taşıma
copy_resources:
	@echo "🚚 Kaynaklar taşınıyor..."
	@if [ -f "$(SOURCE_ICON)" ]; then cp $(SOURCE_ICON) $(PROJECT_DIR)/assets/icons/app_icon.png; fi
	@if [ -d "$(SOURCE_FONTS_DIR)" ]; then \
		echo "✅ Font klasörleri kopyalanıyor..."; \
		cp -r $(SOURCE_FONTS_DIR)/* $(PROJECT_DIR)/assets/fonts/; \
	fi
	@if [ -d "core" ]; then \
		echo "✅ Core mimari yapısı kopyalanıyor..."; \
		cp -r core $(PROJECT_DIR)/lib/; \
	fi

# 6. Launcher Config
generate_config:
	@echo "flutter_launcher_icons:" > $(PROJECT_DIR)/flutter_launcher_icons.yaml
	@echo "  android: \"launcher_icon\"" >> $(PROJECT_DIR)/flutter_launcher_icons.yaml
	@echo "  ios: true" >> $(PROJECT_DIR)/flutter_launcher_icons.yaml
	@echo "  image_path: \"assets/icons/app_icon.png\"" >> $(PROJECT_DIR)/flutter_launcher_icons.yaml
	@echo "  min_sdk_android: 21" >> $(PROJECT_DIR)/flutter_launcher_icons.yaml
	@echo "  remove_alpha_ios: true" >> $(PROJECT_DIR)/flutter_launcher_icons.yaml

run_icon_gen:
	@if [ -f "$(SOURCE_ICON)" ]; then cd $(PROJECT_DIR) && dart run flutter_launcher_icons -f flutter_launcher_icons.yaml; fi

# 7. Theme Setup
setup_theme:
	@echo "🎨 Tema dosyaları entegre ediliyor..."
	@if [ -f "$(SOURCE_COLORS)" ]; then cp $(SOURCE_COLORS) $(PROJECT_DIR)/lib/core/init/theme/app_colors.dart; else echo "class AppColors {}" > $(PROJECT_DIR)/lib/core/init/theme/app_colors.dart; fi
	@if [ -f "$(SOURCE_STYLES)" ]; then cp $(SOURCE_STYLES) $(PROJECT_DIR)/lib/core/init/theme/app_text_styles.dart; else echo "class AppTextStyles {}" > $(PROJECT_DIR)/lib/core/init/theme/app_text_styles.dart; fi
	
	@echo "import 'package:flutter/material.dart';" > $(PROJECT_DIR)/lib/core/init/theme/app_theme.dart
	@echo "import 'app_colors.dart';" >> $(PROJECT_DIR)/lib/core/init/theme/app_theme.dart
	@echo "import 'app_text_styles.dart';" >> $(PROJECT_DIR)/lib/core/init/theme/app_theme.dart
	@echo "" >> $(PROJECT_DIR)/lib/core/init/theme/app_theme.dart
	@echo "class AppTheme {" >> $(PROJECT_DIR)/lib/core/init/theme/app_theme.dart
	@echo "  static ThemeData get lightTheme {" >> $(PROJECT_DIR)/lib/core/init/theme/app_theme.dart
	@echo "    return ThemeData(" >> $(PROJECT_DIR)/lib/core/init/theme/app_theme.dart
	@echo "      useMaterial3: true," >> $(PROJECT_DIR)/lib/core/init/theme/app_theme.dart
	@echo "      scaffoldBackgroundColor: Colors.white," >> $(PROJECT_DIR)/lib/core/init/theme/app_theme.dart
	@echo "    );" >> $(PROJECT_DIR)/lib/core/init/theme/app_theme.dart
	@echo "  }" >> $(PROJECT_DIR)/lib/core/init/theme/app_theme.dart
	@echo "}" >> $(PROJECT_DIR)/lib/core/init/theme/app_theme.dart

# 8. AUTO REGISTER FONTS (FIXED: Platform.lineTerminator)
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
	# HATA ÇÖZÜMÜ: '\n' yerine Platform.lineTerminator kullanıldı.
	@echo "  pubspec.writeAsStringSync(newLines.join(Platform.lineTerminator));" >> $(PROJECT_DIR)/font_setup.dart
	@echo "}" >> $(PROJECT_DIR)/font_setup.dart

	@cd $(PROJECT_DIR) && dart run font_setup.dart
	@rm $(PROJECT_DIR)/font_setup.dart

# 9. Main.dart
clean_main:
	@echo "🧹 Main.dart temizleniyor..."
	@echo "import 'package:flutter/material.dart';" > $(PROJECT_DIR)/lib/main.dart
	@echo "import 'core/init/theme/app_theme.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'core/init/theme/app_colors.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'core/init/theme/app_text_styles.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "" >> $(PROJECT_DIR)/lib/main.dart
	@echo "void main() {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  runApp(const MyApp());" >> $(PROJECT_DIR)/lib/main.dart
	@echo "}" >> $(PROJECT_DIR)/lib/main.dart
	@echo "" >> $(PROJECT_DIR)/lib/main.dart
	@echo "class MyApp extends StatelessWidget {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  const MyApp({super.key});" >> $(PROJECT_DIR)/lib/main.dart
	@echo "" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  @override" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  Widget build(BuildContext context) {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "    return MaterialApp(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "      title: '$(NAME)'," >> $(PROJECT_DIR)/lib/main.dart
	@echo "      debugShowCheckedModeBanner: false," >> $(PROJECT_DIR)/lib/main.dart
	@echo "      theme: AppTheme.lightTheme," >> $(PROJECT_DIR)/lib/main.dart
	@echo "      home: Scaffold(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "        appBar: AppBar(title: const Text('Geo Finder'))," >> $(PROJECT_DIR)/lib/main.dart
	@echo "        body: Center(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "          child: Column(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "            mainAxisAlignment: MainAxisAlignment.center," >> $(PROJECT_DIR)/lib/main.dart
	@echo "            children: [" >> $(PROJECT_DIR)/lib/main.dart
	@echo "              Text('H1 Başlık', style: AppTextStyles.h1Semibold)," >> $(PROJECT_DIR)/lib/main.dart
	@echo "              Text('Local Font Test', style: AppTextStyles.body1Regular)," >> $(PROJECT_DIR)/lib/main.dart
	@echo "            ]," >> $(PROJECT_DIR)/lib/main.dart
	@echo "          )," >> $(PROJECT_DIR)/lib/main.dart
	@echo "        )," >> $(PROJECT_DIR)/lib/main.dart
	@echo "      )," >> $(PROJECT_DIR)/lib/main.dart
	@echo "    );" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  }" >> $(PROJECT_DIR)/lib/main.dart
	@echo "}" >> $(PROJECT_DIR)/lib/main.dart

message:
	@echo "---------------------------------------------------"
	@echo "✅ Proje Tamamlandı: $(NAME)"
	@echo "🔤 Fontlar: fonts/klasör_adı (Aile Adı) olarak eklendi."
	@echo "---------------------------------------------------"