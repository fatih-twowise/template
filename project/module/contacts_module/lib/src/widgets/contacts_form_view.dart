import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

import '../controllers/contacts_controller.dart';

/// İletişim formu için tekrar kullanılabilir, kolay özelleştirilebilir view.
///
/// - Metinler tamamen dışarıdan verilir (lokalizasyonu projeye bırakır).
/// - `ContactsController` bütün state ve submit akışını yönetir.
class ContactsFormView extends StatelessWidget {
  const ContactsFormView({
    super.key,
    required this.controller,
    required this.nameHint,
    required this.emailHint,
    required this.messageHint,
    required this.subjectHint,
    required this.submitText,
    required this.subjectOptions,
    this.spacing,
    this.onSubmitSuccess,
    this.onSubmitFailure,
  });

  final ContactsController controller;

  /// Form alanları için metinler
  final String nameHint;
  final String emailHint;
  final String messageHint;
  final String subjectHint;
  final String submitText;

  /// Konu seçenekleri (enum zorunlu değil, lokalize string listesi).
  final List<String> subjectOptions;

  /// Alanlar arası boşluk
  final double? spacing;

  /// Submit başarılıysa çağrılır.
  final VoidCallback? onSubmitSuccess;

  /// Submit başarısızsa çağrılır.
  final VoidCallback? onSubmitFailure;

  @override
  Widget build(BuildContext context) {
    final fieldSpacing = spacing ?? 10.h;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Form(
          key: controller.formKey,
          onChanged: controller.checkFormValidity,
          child: Column(
            children: [
              TextFormField(
                controller: controller.nameController,
                decoration: InputDecoration(hintText: nameHint),
                validator: controller.nameValidator == null
                    ? null
                    : (value) =>
                        controller.nameValidator!.call(value?.trim() ?? ''),
              ),
              Gap(fieldSpacing),
              TextFormField(
                controller: controller.emailController,
                decoration: InputDecoration(hintText: emailHint),
                validator: controller.emailValidator == null
                    ? null
                    : (value) =>
                        controller.emailValidator!.call(value?.trim() ?? ''),
              ),
              Gap(fieldSpacing),
              DropdownButtonFormField<String>(
                value: controller.subjectController.text.isEmpty
                    ? null
                    : controller.subjectController.text,
                decoration: InputDecoration(hintText: subjectHint),
                items: subjectOptions
                    .map(
                      (s) => DropdownMenuItem<String>(
                        value: s,
                        child: Text(s),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  controller.subjectController.text = value ?? '';
                  controller.checkFormValidity();
                },
              ),
              Gap(fieldSpacing),
              TextFormField(
                controller: controller.messageController,
                decoration: InputDecoration(hintText: messageHint),
                maxLines: 6,
                validator: controller.messageValidator == null
                    ? null
                    : (value) =>
                        controller.messageValidator!.call(value?.trim() ?? ''),
              ),
              Gap(36.h),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: !controller.isFormValid || controller.isSubmitting
                      ? null
                      : () async {
                          final success = await controller.submit();
                          if (success) {
                            onSubmitSuccess?.call();
                          } else {
                            onSubmitFailure?.call();
                          }
                        },
                  child: controller.isSubmitting
                      ? SizedBox(
                          width: 16.w,
                          height: 16.w,
                          child: const CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(submitText),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

