import 'package:flutter/material.dart';

import '../interfaces/contacts_repository.dart';
import '../models/contact_request_model.dart';

typedef FieldValidator = String? Function(String value);

final class ContactsController extends ChangeNotifier {
  ContactsController({
    required IContactsRepository repository,
    this.nameValidator,
    this.emailValidator,
    this.messageValidator,
  }) : _repository = repository;

  final IContactsRepository _repository;

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  /// Konu metnini dışarıdan string olarak alıyoruz (enum vb. zorunlu kılmıyoruz)
  final TextEditingController subjectController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final FieldValidator? nameValidator;
  final FieldValidator? emailValidator;
  final FieldValidator? messageValidator;

  bool _isFormValid = false;
  bool get isFormValid => _isFormValid;

  bool _isSubmitting = false;
  bool get isSubmitting => _isSubmitting;

  void checkFormValidity() {
    final nameError = nameValidator?.call(nameController.text);
    final emailError = emailValidator?.call(emailController.text);
    final messageError = messageValidator?.call(messageController.text);

    final hasNameError = nameError != null;
    final hasEmailError = emailError != null;
    final hasMessageError = messageError != null;
    final hasSubject = subjectController.text.trim().isNotEmpty;

    final newState =
        !hasNameError && !hasEmailError && !hasMessageError && hasSubject;

    if (_isFormValid != newState) {
      _isFormValid = newState;
      notifyListeners();
    }
  }

  Future<bool> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return false;

    final requestData = ContactRequestModel(
      name: nameController.text,
      email: emailController.text,
      subject: subjectController.text,
      message: messageController.text,
    );

    _isSubmitting = true;
    notifyListeners();

    try {
      final success = await _repository.createSupport(requestData);
      return success;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    messageController.dispose();
    subjectController.dispose();
    super.dispose();
  }
}

