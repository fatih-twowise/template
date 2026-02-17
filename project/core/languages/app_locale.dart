import 'package:flutter/material.dart';

/// Uygulama dilleri.
enum AppLocale {
  tr,
  en,
}

extension AppLocaleX on AppLocale {
  Locale get locale {
    switch (this) {
      case AppLocale.tr:
        return const Locale('tr');
      case AppLocale.en:
        return const Locale('en');
    }
  }
}

