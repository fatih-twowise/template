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
	@cp style/l10n/app_de.arb "$(ARB_DIR)/app_de.arb"
	@cp style/l10n/app_es.arb "$(ARB_DIR)/app_es.arb"
	@cp style/l10n/app_fr.arb "$(ARB_DIR)/app_fr.arb"
	@cp style/l10n/app_pt.arb "$(ARB_DIR)/app_pt.arb"
	@cp style/l10n/app_ru.arb "$(ARB_DIR)/app_ru.arb"
	@cp style/l10n/app_vi.arb "$(ARB_DIR)/app_vi.arb"
	@cp style/l10n/app_ar.arb "$(ARB_DIR)/app_ar.arb"
	@cp style/l10n/app_zh.arb "$(ARB_DIR)/app_zh.arb"
	@cp style/l10n/app_zh_Hans.arb "$(ARB_DIR)/app_zh_Hans.arb"
	@cp style/l10n/app_zh_Hant.arb "$(ARB_DIR)/app_zh_Hant.arb"
	@sed -i '' 's/__APP_NAME__/$(NAME)/g' "$(ARB_DIR)/app_en.arb"
	@sed -i '' 's/__APP_NAME__/$(NAME)/g' "$(ARB_DIR)/app_tr.arb"
	@sed -i '' 's/__APP_NAME__/$(NAME)/g' "$(ARB_DIR)/app_de.arb"
	@sed -i '' 's/__APP_NAME__/$(NAME)/g' "$(ARB_DIR)/app_es.arb"
	@sed -i '' 's/__APP_NAME__/$(NAME)/g' "$(ARB_DIR)/app_fr.arb"
	@sed -i '' 's/__APP_NAME__/$(NAME)/g' "$(ARB_DIR)/app_pt.arb"
	@sed -i '' 's/__APP_NAME__/$(NAME)/g' "$(ARB_DIR)/app_ru.arb"
	@sed -i '' 's/__APP_NAME__/$(NAME)/g' "$(ARB_DIR)/app_vi.arb"
	@sed -i '' 's/__APP_NAME__/$(NAME)/g' "$(ARB_DIR)/app_ar.arb"
	@sed -i '' 's/__APP_NAME__/$(NAME)/g' "$(ARB_DIR)/app_zh.arb"
	@sed -i '' 's/__APP_NAME__/$(NAME)/g' "$(ARB_DIR)/app_zh_Hans.arb"
	@sed -i '' 's/__APP_NAME__/$(NAME)/g' "$(ARB_DIR)/app_zh_Hant.arb"
	@echo "✅ L10n ARB dosyaları (EN, TR + diğerleri) hazır."

