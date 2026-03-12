import 'package:contacts_module/contacts_module.dart';

/// Template için basit bir fake repository implementasyonu.
/// Gerçek projede bu sınıf, API servisine göre override edilmeli.
class TemplateContactsRepository implements IContactsRepository {
  const TemplateContactsRepository();

  @override
  Future<bool> createSupport(ContactRequestModel data) async {
    // TODO: Projede gerçek backend entegrasyonu ile değiştir.
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return true;
  }
}

