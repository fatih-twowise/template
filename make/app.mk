# main.dart ve bitiş mesajı

clean_main:
	@echo "🧹 Main.dart temizleniyor..."
	@echo "import 'package:flutter/material.dart';" > $(PROJECT_DIR)/lib/main.dart
	@echo "import 'package:provider/provider.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'core/init/theme/app_theme.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'core/router/app_router.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'core/languages/app_locale.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'core/languages/language_controller.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'locator.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "" >> $(PROJECT_DIR)/lib/main.dart
	@echo "void main() async {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  WidgetsFlutterBinding.ensureInitialized();" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  await configureDependencies();" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  runApp(const MyApp());" >> $(PROJECT_DIR)/lib/main.dart
	@echo "}" >> $(PROJECT_DIR)/lib/main.dart
	@echo "" >> $(PROJECT_DIR)/lib/main.dart
	@echo "class MyApp extends StatelessWidget {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  const MyApp({super.key});" >> $(PROJECT_DIR)/lib/main.dart
	@echo "" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  @override" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  Widget build(BuildContext context) {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "    return ChangeNotifierProvider<LanguageController>(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "      create: (_) => getIt<LanguageController>()..initController()," >> $(PROJECT_DIR)/lib/main.dart
	@echo "      child: Consumer<LanguageController>(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "        builder: (context, lang, _) {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "          return MaterialApp.router(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "            title: '$(NAME)'," >> $(PROJECT_DIR)/lib/main.dart
	@echo "            debugShowCheckedModeBanner: false," >> $(PROJECT_DIR)/lib/main.dart
	@echo "            theme: AppTheme.lightTheme," >> $(PROJECT_DIR)/lib/main.dart
	@echo "            locale: lang.locale," >> $(PROJECT_DIR)/lib/main.dart
	@echo "            routerConfig: appRouter," >> $(PROJECT_DIR)/lib/main.dart
	@echo "          );" >> $(PROJECT_DIR)/lib/main.dart
	@echo "        }," >> $(PROJECT_DIR)/lib/main.dart
	@echo "      )," >> $(PROJECT_DIR)/lib/main.dart
	@echo "    );" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  }" >> $(PROJECT_DIR)/lib/main.dart
	@echo "}" >> $(PROJECT_DIR)/lib/main.dart
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: setup main.dart" >/dev/null 2>&1 || true
	@echo "✅ main.dart oluşturma tamamlandı."

message:
	@echo "---------------------------------------------------"
	@echo "✅ Proje Tamamlandı: $(NAME)"
	@echo "🔤 Fontlar: fonts/klasör_adı (Aile Adı) olarak eklendi."
	@echo "---------------------------------------------------"
	@echo "📂 VS Code ile proje açılıyor (code .)..."
	@cd $(PROJECT_DIR) && code . >/dev/null 2>&1 || true
	@echo "✅ Proje dizini açma denemesi tamamlandı (code .)."
