# ==========================================
# FLUTTER PROJECT GENERATOR
# ==========================================
# Parçalar: make/project.mk, make/copy.mk, make/theme.mk, make/app.mk

NAME ?= geo_finder
ORG ?= co.twowise.geo.finder
DESCRIPTION ?= "A new Flutter project"

# Oluşturulacak Flutter projesi dizini
PROJECT_DIR := $(NAME)

# Style kaynakları (root seviyesinde style/ altında)
SOURCE_ICON := style/icon.png
SOURCE_COLORS := style/app_colors.dart
SOURCE_STYLES := style/app_text_styles.dart
SOURCE_FONTS_DIR := style/fonts

# Kendi paketlerin (project/module/ altındaki her pubspec.yaml = bir paket)
MODULE_DIR := module

.PHONY: new create git_init bundle_ids directories packages assets copy_resources add_module_deps create_locator setup_minimal_router run_build_runner generate_config run_icon_gen setup_theme register_fonts clean_main gen_l10n asset_gen message

# ------------------------------------------
# ANA KOMUT
# ------------------------------------------
new: create git_init bundle_ids directories packages assets copy_resources add_module_deps create_locator setup_minimal_router generate_config run_icon_gen setup_theme register_fonts clean_main run_build_runner gen_l10n asset_gen message

include make/project.mk
include make/copy.mk
include make/theme.mk
include make/app.mk
include make/languages.mk
