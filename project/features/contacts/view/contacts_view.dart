import 'package:flutter/material.dart';

import 'package:contacts_module/contacts_module.dart';

import '../../../core/utils/extensions/context_extensions.dart';
import '../controller/contacts_controller_factory.dart';

/// ContactsModule tabanlı, basit ama üretime hazır bir Contact ekranı.
/// Repository implementasyonu projeye özel API entegrasyonu ile
/// kolayca değiştirilebilir.
class ContactsView extends StatelessWidget {
  const ContactsView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final controller = createContactsController(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n?.contactUs ?? 'Contact Us'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ContactsFormView(
          controller: controller,
          nameHint: l10n?.contactName ?? 'Name',
          emailHint: l10n?.contactEmail ?? 'E-mail',
          messageHint: l10n?.contactMessage ?? 'Message',
          subjectHint: l10n?.contactSubject ?? 'Subject',
          submitText: l10n?.contactSubmit ?? 'Send',
          subjectOptions: [
            l10n?.contactSubjectPayment ?? 'Payment Issue',
            l10n?.contactSubjectAppPerformance ?? 'App Performance',
            l10n?.contactSubjectRequestSuggestion ?? 'Request/Suggestion',
            l10n?.contactSubjectOther ?? 'Other',
          ],
          onSubmitSuccess: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Your message has been sent successfully.',
                ),
              ),
            );
            Navigator.of(context).pop();
          },
          onSubmitFailure: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Something went wrong. Please try again.',
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

