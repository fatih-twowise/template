# Settings Module

Yeniden kullanılabilir ayarlar modülü. Dil seçimi, Rate Us, Contact Us vb. ayar ekranı bileşenleri için kullanılabilir.

## Kurulum

Ana proje `pubspec.yaml` içinde:

```yaml
dependencies:
  settings_module:
    path: module/settings_module
```

Ardından `flutter pub get`.

## Kullanım

```dart
import 'package:settings_module/settings_module.dart';
```

## Yapı

- `lib/settings_module.dart` — paket giriş noktası (export’lar burada toplanır).
- `lib/src/` — modül kaynak dosyaları (config, widget’lar, controller’lar vb.).
