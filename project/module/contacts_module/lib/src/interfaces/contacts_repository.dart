import '../models/contact_request_model.dart';

abstract interface class IContactsRepository {
  /// İsteğin sunucuya başarıyla iletilip iletilmediğini döner.
  Future<bool> createSupport(ContactRequestModel data);
}

