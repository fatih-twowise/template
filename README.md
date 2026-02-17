## 🚀 Flutter Project Generator (Makefile Automation)

This repository is a **Flutter project generator** that bootstraps a production‑ready app skeleton with one command:

```bash
make new NAME=your_app ORG=com.your.org DESCRIPTION="Your app description"
```

It wires up:

- Core/common/feature structure
- Dependency injection (get_it + injectable)
- Network layer (Dio + interceptors)
- Storage abstraction
- Localization (l10n, ARB, AppLocalizations)
- Theming & assets
- Asset constants generator

So you can start building features immediately instead of re‑creating the same boilerplate.

---

### 🧱 Architecture & Folder Structure

- **Template layout (this repo)**  
  - `project/core` – base classes, network, router, storage, user, environment, utils  
  - `project/common` – shared widgets, dialogs, extensions  
  - `project/features` – ready‑made features: splash, onboarding, main wrapper, home, settings  
  - `project/module` – local Dart/Flutter modules (e.g. `device_uuid`, `camera_flow_module`)  
  - `style` – design assets and theme:
    - `app_text_styles.dart`, `app_colors.dart`
    - `fonts/`
    - `icons/` (SVGs)
    - `flags/`

- **Generated project layout**

```text
lib/
├── common/                     # Shared widgets, dialogs, extensions
├── core/
│   ├── base/                   # BaseView, BaseChangeNotifier
│   ├── environment/            # AppEnv
│   ├── languages/              # LanguageController + generated l10n
│   ├── network/                # ApiService, interceptors, enums
│   ├── router/                 # GoRouter + AppRoutePaths
│   ├── storage/                # StorageKeys, IStorageService, StorageService
│   ├── user/                   # UserController, models, repository
│   └── utils/                  # theme, constants, extensions, validators
└── features/
    ├── splash/
    ├── onboarding/
    └── main/ (MainWrapper, Home, Settings)

assets/
├── fonts/
├── icons/
├── images/
│   └── flags/
└── l10n/
    ├── app_en.arb
    ├── app_tr.arb
    └── ...
```

---

### 🔧 Dependency Injection (get_it + injectable)

- `lib/locator.dart` is generated with:
  - `@InjectableInit`
  - `configureDependencies()` to register all services.
- Examples of registered singletons / lazy singletons:
  - `ApiService`
  - `StorageService`
  - `UserController`
- `build_runner` is wired into `make new`, so `locator.config.dart` is generated automatically.

Usage:

- In views: `controller = getIt<T>();` via `BaseView`
- Anywhere else: `getIt<UserController>()`, `getIt<ApiService>()`, etc.

---

### 🌐 Network Layer

- `ApiService` (singleton):
  - Wraps `Dio` with a generic API:
    - `Future<T?> request<T>(String path, {required T Function(Map<String,dynamic>) fromJson, ...})`
  - Handles list vs object responses, loading dialogs, and basic error handling.

- Interceptors:
  - `AuthInterceptor`:
    - Reads token from `getIt<UserController>().token`
    - Adds `Authorization: Bearer <token>` when available
    - Adds `lang` header from current `Locale` via `navigatorKey.currentContext`
    - After most responses, calls `getIt<UserController>().updateUserCreditsAndStatus()` to keep user info fresh.
  - `NetworkInterceptor`:
    - Handles generic network errors / connectivity.

---

### 💾 Storage Layer

- `StorageKeys` enum + extension:
  - `String get key => name`
  - `bool get isSecure` – marks which keys should live in secure storage.

- `IStorageService`:
  - Defines a clean interface for read/write/delete/contains/clear.

- `StorageService`:
  - Unified API over:
    - `SharedPreferences` (non‑secure)
    - `FlutterSecureStorage` (secure)
  - Chooses backend based on `StorageKeys.isSecure`.
  - Example keys:
    - `hasSeenOnboarding`
    - `language`

---

### 🌍 Localization (l10n)

- Root `l10n.yaml`:

```yaml
arb-dir: assets/l10n
template-arb-file: app_en.arb
output-class: AppLocalizations
output-localization-file: app_localizations.dart
output-dir: lib/core/languages/generated
synthetic-package: false
```

- ARB files automatically created for:
  - `app_en.arb`, `app_tr.arb`, `app_de.arb`, `app_es.arb`, `app_fr.arb`, `app_pt.arb`,
    `app_ru.arb`, `app_vi.arb`, `app_ar.arb`, `app_zh.arb`, `app_zh_Hans.arb`, `app_zh_Hant.arb`
- Common keys:
  - `app_name`
  - `validatorEmailRequired` – `"Email is required."` (and translations if you adjust)
  - `validatorEmailInvalid` – `"Email is invalid."`

- `make new` runs:
  - `flutter gen-l10n` so `AppLocalizations` is ready to use.

- Helper extension:
  - `BuildContext` extension exposes:
    - `context.appLocalizations` / `context.l10n`
    - `context.formattedDate()` etc.

- Git ignore:
  - Generated files under `lib/core/languages/generated/` are ignored by default.

---

### 🎨 Theme & Style

- `style/app_colors.dart` and `style/app_text_styles.dart` are copied into:
  - `lib/core/utils/constants/color_constants.dart`
  - `lib/core/utils/theme/app_text_styles.dart`

- `AppTheme.lightTheme`:
  - Uses `ColorScheme.fromSeed` with `AppColors` (`primaryGreen`, `background`, etc.)
  - Binds `TextTheme` to `AppTextStyles`:
    - `h1Semibold`, `h2Semibold`, `body1Regular`, `body2Regular`, `button`, ...

---

### 🖼 Assets & Asset Generator

- From `style/` to project:
  - `style/icon.png` → `assets/icons/app_icon.png`
  - `style/icons/*` → `assets/icons/`
  - `style/flags/*` → `assets/images/flags/`
  - `style/fonts/*` → `assets/fonts/`

- Asset constants:
  - Root `project/makefile` + `project/generator/asset_gen.dart`
  - After project creation:
    - `make -f makefile asset-gen` runs inside the generated project:
      - Scans `assets/fonts`, `assets/icons`, `assets/images`, `assets/images/flags`, `assets/gifs`, `assets/lottie`
      - Writes `lib/core/utils/constants/asset_constants.dart` with strongly‑typed string constants.

---

### 🛠 make new Flow (English)

`make new NAME=your_app ORG=com.your.org DESCRIPTION="Your app description"`

1. Runs `flutter create`.
2. Initializes git, creates/uses `dev` branch, commits each major step.
3. Fixes Android `applicationId` / `namespace` and iOS `PRODUCT_BUNDLE_IDENTIFIER` to match `ORG`.
4. Rewrites `pubspec.yaml` with grouped dependencies and flutter config.
5. Creates `assets/` structure and base ARB files under `assets/l10n`.
6. Copies `project/core`, `project/common`, `project/features`, `project/module` into the new app.
7. Adds `module/` packages as path dependencies.
8. Generates `locator.dart` and runs `build_runner` for DI config.
9. Sets up minimal router with splash, onboarding, shell (home + settings).
10. Prepares theme (`AppTheme`), fonts, and a `main.dart` using `runZonedGuarded` + `LanguageController`.
11. Runs `flutter gen-l10n`.
12. Runs asset generator (`asset-gen`) and opens the project in VS Code (`code .`).

---

## 🇹🇷 Özet (Türkçe)

Bu repo, yeni Flutter projelerine başlarken her seferinde aynı altyapıyı kurma derdini ortadan kaldırmak için hazırlanmış bir **proje üreteci**dir.  
`make new NAME=... ORG=...` komutu ile:

- Proje oluşturulur (`flutter create`),
- `core/common/features` yapısı kopyalanır ve ayarlanır,
- `pubspec.yaml` baştan, kategorize şekilde yazılır,
- Tema, fontlar, ikonlar, l10n, DI, router, storage ve asset sabitleri otomatik hazırlanır.

### Neler Hazır Geliyor? (Kısa)

- **Mimari**
  - `core`: base, network, router, storage, languages, user, utils, environment
  - `common`: ortak widgetlar, dialoglar, extensions
  - `features`: splash, onboarding, main wrapper, home, settings

- **DI**
  - `get_it` + `injectable`, `locator.dart` + `locator.config.dart`
  - `configureDependencies()` ile tüm servisler kayıtlı (`ApiService`, `StorageService`, `UserController` vb.)

- **Network**
  - `ApiService` + `AuthInterceptor` + `NetworkInterceptor`
  - `UserController` üzerinden token yönetimi ve user bilgisi güncelleme

- **Storage**
  - `StorageKeys` + `StorageKeysX.isSecure`
  - `IStorageService` + `StorageService` ile `SharedPreferences` ve `FlutterSecureStorage` tek API altında

- **Localization**
  - `l10n.yaml` + `assets/l10n/app_*.arb`
  - Ortak validator mesajları (`validatorEmailRequired`, `validatorEmailInvalid`)
  - `flutter gen-l10n` otomatik çalışıyor, `AppLocalizations` hazır geliyor
  - Generated dosyalar `.gitignore` ile ignore ediliyor (`lib/core/languages/generated/`)

- **Tema & Stil**
  - `style/app_text_styles.dart` ve `style/app_colors.dart` → projeye kopyalanıp `AppTheme.lightTheme` ile bağlanıyor

- **Asset Yönetimi**
  - `style/fonts`, `style/icons`, `style/flags` → `assets/` altına taşınıyor
  - `asset_gen.dart` ile `asset_constants.dart` üretiliyor (otomatik)

Kısacası, bu şablonla yeni bir proje oluşturduğunda; DI, network, storage, l10n, tema ve asset tarafları halihazırda kurulmuş, direkt feature geliştirmeye hazır bir mimari elde edersin.
