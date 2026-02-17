SYMBOL_PATH=build/app/symbols

asset-gen:
	cd generator && dart asset_gen.dart fonts icons images/flags gifs images images/home lottie images/wellness

pub.get:
	flutter pub get 
	
build-android:
	@echo "🛡️ Obfuscated Android App Bundle derleniyor..."
	flutter build appbundle --release --obfuscate --split-debug-info=$(SYMBOL_PATH)/android --dart-define=ADAPTY_API_KEY=public_live_n3fjryeA.D46jQBW6E3S52pYyezFT --dart-define=APPSFLYER_API_KEY=QNmv3Yp9UFrm5nyC8oomDN --dart-define=MIXPANEL_TOKEN=6b3c3d21c9aa668ef9c2805ecdce91dc

build-ios:
	@echo "🛡️ Obfuscated iOS IPA derleniyor..."
	flutter build ipa --release --obfuscate --split-debug-info=$(SYMBOL_PATH)/ios --dart-define=ADAPTY_API_KEY=public_live_n3fjryeA.D46jQBW6E3S52pYyezFT --dart-define=APPSFLYER_API_KEY=QNmv3Yp9UFrm5nyC8oomDN --dart-define=MIXPANEL_TOKEN=6b3c3d21c9aa668ef9c2805ecdce91dc

build-apk:
	@echo "🛡️ Obfuscated Android APK derleniyor..."
	flutter build apk --release --obfuscate --split-debug-info=$(SYMBOL_PATH)/apk --dart-define=ADAPTY_API_KEY=public_live_n3fjryeA.D46jQBW6E3S52pYyezFT --dart-define=APPSFLYER_API_KEY=QNmv3Yp9UFrm5nyC8oomDN --dart-define=MIXPANEL_TOKEN=6b3c3d21c9aa668ef9c2805ecdce91dc

.PHONY: deep-clean

translate: 
	dart run bin/translate.dart

deep-clean:
	@echo "🧹 Flutter clean çalıştırılıyor..."
	flutter clean
	
	@echo "🗑️ pubspec.lock siliniyor..."
	rm -f pubspec.lock
	
	@echo "🍏 iOS temizliği yapılıyor (Pods, Lockfile, Symlinks)..."
	rm -rf ios/Pods
	rm -f ios/Podfile.lock
	rm -rf ios/.symlinks
	
	@echo "🍎 macOS temizliği yapılıyor..."
	rm -rf macos/Pods
	rm -f macos/Podfile.lock
	rm -rf macos/.symlinks

	@echo "🤖 Android .gradle cache temizleniyor..."
	rm -rf android/.gradle

	@echo "📦 Paketler tekrar getiriliyor (pub get)..."
	flutter pub get
	
	@echo "✨ Deep Clean tamamlandı! iOS için 'cd ios && pod install' yapmayı unutma (eğer otomatik çalışmazsa)." --dart-define=APPSFLYER_API_KEY=QNmv3Yp9UFrm5nyC8oomDN

error-analyzer-android:
	@[ -n "$(file)" ] || (echo '''Error: 'file' or 'files' is required! Example: make error-analyzer-android file="<file_name1> <file_name2>"'''; exit 1)
	cd generator && dart error.dart $(file)