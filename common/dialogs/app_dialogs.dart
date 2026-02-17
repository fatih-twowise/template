import 'package:flutter/material.dart';

import '../../core/router/app_router.dart';

/// Uygulama genelinde kullanılan dialog yardımcıları.
abstract final class AppDialogs {
  /// Hata dialogu; [onRetry] ile tekrar deneme.
  static Future<void> showError({
    String? message,
    VoidCallback? onRetry,
  }) async {
    final context = navigatorKey.currentContext;
    if (context == null || !context.mounted) return;

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hata'),
        content: Text(message ?? 'Bir hata oluştu.'),
        actions: [
          if (onRetry != null)
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                onRetry();
              },
              child: const Text('Tekrar dene'),
            ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }
}
