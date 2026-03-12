import 'package:contacts_module/contacts_module.dart';
import 'package:flutter/widgets.dart';

import '../../../core/utils/extensions/context_extensions.dart';
import '../data/template_contacts_repository.dart';

/// Contacts ekranı için hazır bir `ContactsController` oluşturur.
/// - Validasyon metinlerini l10n üzerinden çeker
/// - Varsayılan olarak `TemplateContactsRepository` kullanır (fake).
ContactsController createContactsController(
  BuildContext context, {
  IContactsRepository? repository,
}) {
  final l10n = context.l10n;

  return ContactsController(
    repository: repository ?? const TemplateContactsRepository(),
    nameValidator: (value) {
      if (value.isEmpty) {
        return l10n?.validatorNameRequired ?? 'Name is required';
      }
      return null;
    },
    emailValidator: (value) {
      if (value.isEmpty) {
        return l10n?.validatorEmailRequired ?? 'Email is required';
      }
      final emailRegex =
          RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$', caseSensitive: false);
      if (!emailRegex.hasMatch(value)) {
        return l10n?.validatorEmailInvalid ??
            'Please enter a valid email address';
      }
      return null;
    },
    messageValidator: (value) {
      if (value.isEmpty) {
        return l10n?.validatorMessageRequired ?? 'Message is required';
      }
      return null;
    },
  );
}

