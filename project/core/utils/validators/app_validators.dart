import 'package:flutter/material.dart';

import '../extensions/context_extensions.dart';

final class AppValidators {
  AppValidators._();

  static final RegExp _emailRegExp = RegExp(
    r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+',
  );

  static String? validateEmail(String? value, BuildContext context) {
    if (value == null || value.trim().isEmpty) {
      return context.l10n!.validatorEmailRequired;
    }
    if (!_emailRegExp.hasMatch(value)) {
      return context.l10n!.validatorEmailInvalid;
    }
    return null;
  }

  static String? validateName(String? value, BuildContext context) {
    if (value == null || value.isEmpty) return 'Name is required';
    return null;
  }

  static String? validateMessage(String? value, BuildContext context) {
    if (value == null || value.isEmpty) return 'Message is required';
    if (value.length < 10) return 'Message too short';
    return null;
  }

  static String? validateCustomGenerate(String? value) {
    final text = value ?? '';
    if (text.length >= 50) {
      return 'Maksimum 150 karakter girebilirsiniz. (Şu an: ${text.length})';
    }
    return null;
  }
}
