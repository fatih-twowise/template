# main.dart ve bitiş mesajı

clean_main:
	@echo "🧹 Main.dart temizleniyor..."
	@echo "import 'dart:async';" > $(PROJECT_DIR)/lib/main.dart
	@echo "import 'dart:developer' show log;" >> $(PROJECT_DIR)/lib/main.dart
	@echo "" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'package:flutter/material.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'package:provider/provider.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'package:flutter_screenutil/flutter_screenutil.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'core/utils/theme/app_theme.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'core/init/app_initialize.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'core/router/app_router.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'core/languages/language_controller.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'core/languages/generated/app_localizations.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "import 'locator.dart';" >> $(PROJECT_DIR)/lib/main.dart
	@echo "" >> $(PROJECT_DIR)/lib/main.dart
	@echo "Future<void> main() async {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  await runZonedGuarded(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "    () async {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "      await AppInitialize.init();" >> $(PROJECT_DIR)/lib/main.dart
	@echo "      runApp(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "        MultiProvider(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "          providers: [" >> $(PROJECT_DIR)/lib/main.dart
	@echo "            ChangeNotifierProvider(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "              create: (_) => getIt<LanguageController>()..initController()," >> $(PROJECT_DIR)/lib/main.dart
	@echo "            )," >> $(PROJECT_DIR)/lib/main.dart
	@echo "          ]," >> $(PROJECT_DIR)/lib/main.dart
	@echo "          child: const MyApp()," >> $(PROJECT_DIR)/lib/main.dart
	@echo "        )," >> $(PROJECT_DIR)/lib/main.dart
	@echo "      );" >> $(PROJECT_DIR)/lib/main.dart
	@echo "    }," >> $(PROJECT_DIR)/lib/main.dart
	@echo "    (error, stack) {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "      log('App Error: $error', error: error, stackTrace: stack);" >> $(PROJECT_DIR)/lib/main.dart
	@echo "" >> $(PROJECT_DIR)/lib/main.dart
	@echo "      // Firebase initialization / Crashlytics entegrasyonunu burada yapabilirsin." >> $(PROJECT_DIR)/lib/main.dart
	@echo "      // FlutterError.onError = (errorDetails) {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "      //   // unawaited(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "      //   //   FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails)," >> $(PROJECT_DIR)/lib/main.dart
	@echo "      //   // );" >> $(PROJECT_DIR)/lib/main.dart
	@echo "      // };" >> $(PROJECT_DIR)/lib/main.dart
	@echo "    }," >> $(PROJECT_DIR)/lib/main.dart
	@echo "  );" >> $(PROJECT_DIR)/lib/main.dart
	@echo "}" >> $(PROJECT_DIR)/lib/main.dart
	@echo "" >> $(PROJECT_DIR)/lib/main.dart
	@echo "class MyApp extends StatelessWidget {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  const MyApp({super.key});" >> $(PROJECT_DIR)/lib/main.dart
	@echo "" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  @override" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  Widget build(BuildContext context) {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "    final lang = context.watch<LanguageController>();" >> $(PROJECT_DIR)/lib/main.dart
	@echo "    return ScreenUtilInit(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "      designSize: const Size(393, 852)," >> $(PROJECT_DIR)/lib/main.dart
	@echo "      minTextAdapt: true," >> $(PROJECT_DIR)/lib/main.dart
	@echo "      splitScreenMode: true," >> $(PROJECT_DIR)/lib/main.dart
	@echo "      builder: (context, child) {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "        return MaterialApp.router(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "          title: '$(NAME)'," >> $(PROJECT_DIR)/lib/main.dart
	@echo "          debugShowCheckedModeBanner: false," >> $(PROJECT_DIR)/lib/main.dart
	@echo "          theme: AppTheme.lightTheme," >> $(PROJECT_DIR)/lib/main.dart
	@echo "          locale: lang.locale," >> $(PROJECT_DIR)/lib/main.dart
	@echo "          localizationsDelegates: AppLocalizations.localizationsDelegates," >> $(PROJECT_DIR)/lib/main.dart
	@echo "          supportedLocales: AppLocalizations.supportedLocales," >> $(PROJECT_DIR)/lib/main.dart
	@echo "          routerConfig: appRouter," >> $(PROJECT_DIR)/lib/main.dart
	@echo "          builder: (context, widget) {" >> $(PROJECT_DIR)/lib/main.dart
	@echo "            return MediaQuery(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "              data: MediaQuery.of(context).copyWith(" >> $(PROJECT_DIR)/lib/main.dart
	@echo "                textScaler: const TextScaler.linear(1.0)," >> $(PROJECT_DIR)/lib/main.dart
	@echo "              )," >> $(PROJECT_DIR)/lib/main.dart
	@echo "              child: widget ?? const SizedBox.shrink()," >> $(PROJECT_DIR)/lib/main.dart
	@echo "            );" >> $(PROJECT_DIR)/lib/main.dart
	@echo "          }," >> $(PROJECT_DIR)/lib/main.dart
	@echo "        );" >> $(PROJECT_DIR)/lib/main.dart
	@echo "      }," >> $(PROJECT_DIR)/lib/main.dart
	@echo "    );" >> $(PROJECT_DIR)/lib/main.dart
	@echo "  }" >> $(PROJECT_DIR)/lib/main.dart
	@echo "}" >> $(PROJECT_DIR)/lib/main.dart
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: setup main.dart" >/dev/null 2>&1 || true
	@echo "✅ main.dart oluşturma tamamlandı."

gen_l10n:
	@echo "🈶 Lokalizasyon dosyaları üretiliyor (flutter gen-l10n)..."
	@cd $(PROJECT_DIR) && flutter gen-l10n || true
	@cd $(PROJECT_DIR) && git add . >/dev/null 2>&1 && git commit -m "chore: generate l10n files" >/dev/null 2>&1 || true
	@echo "✅ flutter gen-l10n adımı tamamlandı (varsa l10n ayarlarına göre dosyalar üretildi)."

asset_gen:
	@echo "🧩 Asset sabitleri üretiliyor (asset-gen)..."
	@cd $(PROJECT_DIR) && make -f makefile asset-gen || true
	@cd $(PROJECT_DIR) && git add lib/core/utils/constants/asset_constants.dart >/dev/null 2>&1 || true
	@cd $(PROJECT_DIR) && git commit -m "chore: generate asset constants" >/dev/null 2>&1 || true
	@echo "✅ Asset sabitleri üretimi tamamlandı."

message:
	@echo "---------------------------------------------------"
	@echo "✅ Proje Tamamlandı: $(NAME)"
	@echo "🔤 Fontlar: fonts/klasör_adı (Aile Adı) olarak eklendi."
	@echo "---------------------------------------------------"
	@echo "📂 VS Code ile proje açılıyor (code .)..."
	@cd $(PROJECT_DIR) && code . >/dev/null 2>&1 || true
	@echo "✅ Proje dizini açma denemesi tamamlandı (code .)."
