#!/usr/bin/make -f

# L10n / ARB generation for all languages
# Usage:
#   $(MAKE) -f make/languages.mk generate-l10n ARB_DIR=<path> NAME=<app_name>

.PHONY: generate-l10n

generate-l10n:
	@echo "🌍 L10n ARB dosyaları oluşturuluyor (EN, TR ve diğerleri)..."
	@mkdir -p "$(ARB_DIR)"
	@cp style/l10n/app_en.arb "$(ARB_DIR)/app_en.arb"
	@cp style/l10n/app_tr.arb "$(ARB_DIR)/app_tr.arb"
	@sed -i '' 's/__APP_NAME__/$(NAME)/g' "$(ARB_DIR)/app_en.arb"
	@sed -i '' 's/__APP_NAME__/$(NAME)/g' "$(ARB_DIR)/app_tr.arb"
	@cp "$(ARB_DIR)/app_en.arb" "$(ARB_DIR)/app_de.arb"
	@cp "$(ARB_DIR)/app_en.arb" "$(ARB_DIR)/app_es.arb"
	@cp "$(ARB_DIR)/app_en.arb" "$(ARB_DIR)/app_fr.arb"
	@cp "$(ARB_DIR)/app_en.arb" "$(ARB_DIR)/app_pt.arb"
	@cp "$(ARB_DIR)/app_en.arb" "$(ARB_DIR)/app_ru.arb"
	@cp "$(ARB_DIR)/app_en.arb" "$(ARB_DIR)/app_vi.arb"
	@cp "$(ARB_DIR)/app_en.arb" "$(ARB_DIR)/app_ar.arb"
	@cp "$(ARB_DIR)/app_en.arb" "$(ARB_DIR)/app_zh.arb"
	@cp "$(ARB_DIR)/app_en.arb" "$(ARB_DIR)/app_zh_Hans.arb"
	@cp "$(ARB_DIR)/app_en.arb" "$(ARB_DIR)/app_zh_Hant.arb"
	@echo "✅ L10n ARB dosyaları (EN, TR + diğerleri) hazır."

