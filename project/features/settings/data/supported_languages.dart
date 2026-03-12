import 'package:settings_module/settings_module.dart';

import '../../../core/languages/app_locale.dart';
import '../../../core/utils/constants/asset_constants.dart';

/// Desteklenen diller (bayraklar `AssetConstants` ile).
const List<AppLanguage> supportedLanguages = [
  AppLanguage(
    name: 'English',
    flagAsset: AssetConstants.england,
    languageCode: 'en',
  ),
  AppLanguage(
    name: 'Türkçe',
    flagAsset: AssetConstants.turkey,
    languageCode: 'tr',
  ),
  AppLanguage(
    name: 'Español',
    flagAsset: AssetConstants.spain,
    languageCode: 'es',
  ),
  AppLanguage(
    name: 'Français',
    flagAsset: AssetConstants.france,
    languageCode: 'fr',
  ),
  AppLanguage(
    name: 'Deutsch',
    flagAsset: AssetConstants.germany,
    languageCode: 'de',
  ),
  AppLanguage(
    name: 'Português',
    flagAsset: AssetConstants.portugal,
    languageCode: 'pt',
  ),
  AppLanguage(
    name: 'Русский',
    flagAsset: AssetConstants.russia,
    languageCode: 'ru',
  ),
  AppLanguage(
    name: 'العربية',
    flagAsset: AssetConstants.saudiarabia,
    languageCode: 'ar',
  ),
  AppLanguage(
    name: '简体中文',
    flagAsset: AssetConstants.china,
    languageCode: 'zh',
    scriptCode: 'Hans',
  ),
  AppLanguage(
    name: '繁體中文',
    flagAsset: AssetConstants.china,
    languageCode: 'zh',
    scriptCode: 'Hant',
  ),
  AppLanguage(
    name: 'Tiếng Việt',
    flagAsset: AssetConstants.vietnam,
    languageCode: 'vi',
  ),
];

AppLanguage mapLocaleToAppLanguage(AppLocale locale) {
  return supportedLanguages.firstWhere(
    (language) =>
        language.languageCode == locale.locale.languageCode &&
        (language.scriptCode ?? '') == (locale.locale.scriptCode ?? ''),
    orElse: () => supportedLanguages.first,
  );
}

AppLocale mapAppLanguageToLocale(AppLanguage language) {
  return AppLocale.values.firstWhere(
    (value) =>
        value.locale.languageCode == language.languageCode &&
        (value.locale.scriptCode ?? '') == (language.scriptCode ?? ''),
    orElse: () => AppLocale.en,
  );
}

