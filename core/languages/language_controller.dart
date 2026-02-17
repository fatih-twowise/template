import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../base_state_management/base_change_notifier.dart';
import '../storage/i_storage_service.dart';
import '../storage/storage_keys.dart';
import 'app_locale.dart';

@lazySingleton
class LanguageController extends BaseChangeNotifier {
  LanguageController(this._storage);

  final IStorageService _storage;

  static const _languageKey = StorageKeys.language;

  AppLocale _current = AppLocale.tr;
  AppLocale get current => _current;
  Locale get locale => _current.locale;

  @override
  Future<void> init() async {
    // Burada storage'tan dil bilgisini okuyup ayarlayabilirsin.
    try {
      final stored = await _storage.read(_languageKey);
      if (stored != null) {
        final parsed = AppLocale.values.firstWhere(
          (e) => e.name == stored,
          orElse: () => AppLocale.tr,
        );
        _current = parsed;
      }
    } catch (_) {
      // Sessizce yut; varsayılan dil tr olarak kalır.
    }
    safeNotifyListeners();
  }

  Future<void> changeLanguage(AppLocale newLocale) async {
    if (_current == newLocale) return;
    _current = newLocale;
    await _storage.write(_languageKey, newLocale.name);
    safeNotifyListeners();
  }
}

