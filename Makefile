# ==========================================
# FLUTTER PROJECT GENERATOR
# ==========================================
# Parçalar: make/project.mk, make/copy.mk, make/theme.mk, make/app.mk

NAME ?= geo_finder
ORG ?= co.twowise.geo.finder
DESCRIPTION ?= "A new Flutter project"

PROJECT_DIR := $(NAME)

SOURCE_ICON := icon.png
SOURCE_COLORS := app_colors.dart
SOURCE_STYLES := app_text_styles.dart
SOURCE_FONTS_DIR := fonts

# Kendi paketlerin (module/ altındaki her pubspec.yaml = bir paket)
MODULE_DIR := module

.PHONY: new create git_init bundle_ids directories packages assets copy_resources add_module_deps create_locator setup_minimal_router run_build_runner generate_config run_icon_gen setup_theme register_fonts clean_main message

# ------------------------------------------
# ANA KOMUT
# ------------------------------------------
new: create git_init bundle_ids directories packages assets copy_resources add_module_deps create_locator setup_minimal_router generate_config run_icon_gen setup_theme register_fonts clean_main run_build_runner message

include make/project.mk
include make/copy.mk
include make/theme.mk
include make/app.mk
