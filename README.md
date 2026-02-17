# 🚀 Flutter Project Generator (Makefile Automation)

Bu proje, yeni bir Flutter projesine başlarken yapılan manuel ve tekrarlayan (angarya) işleri otomatize etmek için tasarlanmıştır. `Makefile` tabanlı bu sistem, klasör yapısından bağımlılıklara, tema yönetiminden font kayıtlarına kadar her şeyi saniyeler içinde hazırlar.

## ✨ Özellikler

-   **📁 Standart Klasör Yapısı:** Feature-first ve Core tabanlı mimariyi (common, core, features) otomatik oluşturur.
-   **🛠 Core Mimari Kopyalama:** Root dizindeki hazır `core/` klasörünü (Base modeller, Network service, Router vb.) yeni projeye otomatik aktarır.
    -   **🔄 Otomatik Paket Yeniden Adlandırma:** Kopyalanan `core` dosyalarındaki eski paket isimlerini (`package:pixo/...`) yeni proje adıyla (`package:yeni_proje_adi/...`) otomatik günceller.
-   **📦 Paket Yönetimi:** En çok kullanılan paketleri (`dio`, `flutter_bloc`, `go_router`, `get_it`, `json_serializable` vb.) otomatik yükler.
-   **🎨 Tema & Stil Entegrasyonu:** `app_colors.dart` ve `app_text_styles.dart` dosyalarını projeye dahil eder ve `AppTheme` sınıfını hazırlar.
-   **🔤 Otomatik Font Kaydı:** `assets/fonts` dizinine atılan tüm fontları `pubspec.yaml` dosyasına otomatik olarak işleyen özel bir Dart scripti içerir.
-   **📱 İkon Oluşturucu:** Uygulama ikonunu (`icon.png`) otomatik olarak Android ve iOS için yapılandırır.
-   **🧹 Temiz Başlangıç:** `main.dart` dosyasını tüm demo kodlarından temizleyerek, hazır bir tema yapısıyla başlatır.

## 🛠 Kullanım

Yeni bir proje oluşturmak için terminalden şu komutu çalıştırmanız yeterlidir:

```bash
make new NAME=proje_adin ORG=com.domain.app DESCRIPTION="Proje açıklaması"
```

### Parametreler:
-   `NAME`: Projenizin adı (Varsayılan: `geo_finder`).
-   `ORG`: Organizasyon ID (Varsayılan: `co.twowise.geo.finder`).
-   `DESCRIPTION`: Proje açıklaması.

## 📂 Otomatik Oluşturulan Yapı

Sistem çalıştığında aşağıdaki dizin yapısını hazırlar:

```text
lib/
├── common/        # Ortak bileşenler ve extensionlar
├── core/          # Network, Base sınıflar, Router (Şablondan kopyalanır)
└── features/      # Özellik tabanlı klasörleme (home, auth vb.)
assets/
├── fonts/         # Otomatik kaydedilen fontlar
├── icons/         # Uygulama ikonları
└── images/        # Görsel varlıklar
```

## 🚀 Makefile Komutları

-   `make new`: Tüm süreci (oluşturma, paketler, kaynaklar, tema, fontlar) baştan sona çalıştırır.
-   `make create`: Sadece `flutter create` adımını çalıştırır.
-   `make packages`: Gerekli tüm `pub` paketlerini yükler.
-   `make register_fonts`: Sadece font kayıt scriptini çalıştırır.

---
**Not:** Bu araç geliştirme süreçlerini hızlandırmak amacıyla hazırlanmıştır.
