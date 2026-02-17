/// Storage key sabitleri.
///
/// Anahtarlar enum olarak tutulur; kalıcı depolamada [name] kullanılır.
enum StorageKeys {
  hasSeenOnboarding,
  language, // Seçilen uygulama dili
}

extension StorageKeysX on StorageKeys {
  /// Bu anahtar hassas (secure storage) mı, yoksa normal (shared prefs) mi?
  bool get isSecure {
    switch (this) {
      // Şu anki key'ler hassas değil; gelecekte accessToken vb. eklersen buraya true yazarsın.
      case StorageKeys.hasSeenOnboarding:
      case StorageKeys.language:
        return false;
    }
  }

  /// Persist ederken kullanılacak string key.
  String get key => name;
}

