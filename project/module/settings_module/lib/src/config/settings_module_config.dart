import 'package:flutter/material.dart';

import '../models/app_language.dart';

class SettingsModuleConfig {
  const SettingsModuleConfig({
    this.primaryColor = Colors.blue,
    this.surfaceColor = Colors.white,
    this.onSurfaceColor = Colors.black,
    this.tileBackgroundColor,
    this.tileTitleStyle,
    this.tileTrailingIconColor,
    required this.languageSectionTitle,
    required this.supportedLanguages,
    required this.defaultLanguage,
    required this.checkIconPath,
    this.appStoreLink,
    this.playStoreLink,
  });

  final Color primaryColor;
  final Color surfaceColor;
  final Color onSurfaceColor;
  /// [SettingsTile] (rate/share/launcher) arka plan rengi. Verilmezse [surfaceColor] kullanılır.
  final Color? tileBackgroundColor;
  /// [SettingsTile] başlık metin stili. Verilmezse tema kullanılır.
  final TextStyle? tileTitleStyle;
  /// [SettingsTile] sağ ok ikon rengi. Verilmezse [onSurfaceColor] kullanılır.
  final Color? tileTrailingIconColor;
  final String languageSectionTitle;
  final List<AppLanguage> supportedLanguages;
  final AppLanguage defaultLanguage;
  final String checkIconPath;
  /// Share ile paylaşılacak iOS mağaza linki.
  final String? appStoreLink;
  /// Share ile paylaşılacak Android mağaza linki.
  final String? playStoreLink;
}
