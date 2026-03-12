# Contacts Module

Yeniden kullanılabilir iletişim / destek formu modülü.

Bu modül; iletişim isteği modeli, repository arayüzü, form controller'ı ve
kolay özelleştirilebilir bir form view sağlar. Farklı projelere path dependency
olarak eklenip backend entegrasyonu ve UI metinleri sadece dışarıdan verilerek
kullanılabilir.

---

## Kurulum

`pubspec.yaml`:

```yaml
dependencies:
  contacts_module:
    path: ./module/contacts_module
```

Ardından:

```bash
flutter pub get
```

---

## Temel Kavramlar

- `ContactRequestModel`: backend'e gönderilen iletişim isteği body modeli.
- `IContactsRepository`: iletişim isteğini backend'e göndermek için soyut arayüz.
- `ContactsController`: form state'ini, validasyonu ve submit akışını yöneten controller.
- `ContactsFormView`: metinleri ve subject listesini dışarıdan alarak çalışan hazır form view.

Tüm ana API'ler `contacts_module.dart` üzerinden export edilir:

```dart
import 'package:contacts_module/contacts_module.dart';
```

---

## 1. Repository Implementasyonu

`IContactsRepository`'yi kendi HTTP servisinize göre implement edin:

```dart
class MyContactsRepository implements IContactsRepository {
  final ApiService _service;

  MyContactsRepository(this._service);

  @override
  Future<bool> createSupport(ContactRequestModel data) async {
    final response = await _service.request(
      '/support',
      method: HttpType.post,
      data: data.toJson(),
    );

    if (response == null || !response.success) return false;
    return true;
  }
}
```

Bu sayede modül, sadece arayüzü bilir; gerçek ağ çağrıları proje içinde kalır.

---

## 2. `ContactsController` Oluşturma

`ContactsController` validation fonksiyonlarını ve repository'i dışarıdan alır:

```dart
final controller = ContactsController(
  repository: MyContactsRepository(apiService),
  nameValidator: (value) {
    if (value.isEmpty) return 'Name is required';
    return null;
  },
  emailValidator: (value) {
    if (!value.contains('@')) return 'Invalid email';
    return null;
  },
  messageValidator: (value) {
    if (value.length < 10) return 'Message too short';
    return null;
  },
);
```

Validator'lar tamamen projeye özel olabilir (lokalizasyon, özel kurallar vb.).

---

## 3. `ContactsFormView` Kullanımı

Formu hızlıca ekrana koymak için:

```dart
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ContactsController(
      repository: MyContactsRepository(apiService),
      nameValidator: (v) => v.isEmpty ? 'Name required' : null,
      emailValidator: (v) => v.contains('@') ? null : 'Invalid email',
      messageValidator: (v) => v.length < 10 ? 'Too short' : null,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Contact Us')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ContactsFormView(
          controller: controller,
          nameHint: 'Name',
          emailHint: 'E-mail',
          messageHint: 'Message',
          subjectHint: 'Subject',
          submitText: 'Send',
          subjectOptions: const [
            'Payment issue',
            'App performance',
            'Suggestion',
            'Other',
          ],
          onSubmitSuccess: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Message sent successfully')),
            );
            Navigator.of(context).pop();
          },
          onSubmitFailure: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Something went wrong')),
            );
          },
        ),
      ),
    );
  }
}
```

Önemli noktalar:

- `ContactsFormView`:
  - `TextFormField` ve `DropdownButtonFormField` kullanır.
  - Button'u otomatik olarak `isFormValid` ve `isSubmitting` bilgisine göre aktif/pasif yapar.
  - `controller.submit()` çağırıp sonucuna göre `onSubmitSuccess` veya `onSubmitFailure` callback'lerini tetikler.
- Görsel stil tamamen Material theming üzerinden gelir, istersen wrap ederek özelleştirebilirsin.

---

## 4. Kendi UI'ını Yazmak İstersen

Sadece mantığı kullanmak, UI'ı kendin çizmek de mümkün. Bunun için:

- `ContactsController`'ı kullanıp
- kendi `TextFormField` ve butonlarını tanımlayabilirsin:

```dart
class CustomContactForm extends StatelessWidget {
  const CustomContactForm({super.key, required this.controller});

  final ContactsController controller;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formKey,
      onChanged: controller.checkFormValidity,
      child: Column(
        children: [
          TextFormField(
            controller: controller.nameController,
            validator: (v) => controller.nameValidator?.call(v ?? ''),
          ),
          // ... diğer alanlar ...
          ElevatedButton(
            onPressed: controller.isFormValid ? () => controller.submit() : null,
            child: const Text('Send'),
          ),
        ],
      ),
    );
  }
}
```

Bu senaryoda:

- State ve submit akışı yine modülde kalır,
- UI tamamen projeye özel olur.

