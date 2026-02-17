import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

// NOT: AppLocalizations yolu yeni projede `lib/core/languages/generated/app_localizations.dart`
// olacak şekilde ayarlanmıştır. Bu dosyayı `flutter gen-l10n` veya benzeri araçla oluşturmalısın.
import '../../languages/generated/app_localizations.dart';

extension BuildContextThemeX on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get colorScheme => theme.colorScheme;
  TextTheme get textTheme => theme.textTheme;

  AppLocalizations get appLocalizations => AppLocalizations.of(this)!;

  EdgeInsets get padding => MediaQuery.of(this).padding;
  double get defaultPadding => 16;
  double get bottomPadding => padding.bottom;
  double get bottomOrDefaultPadding =>
      bottomPadding > 0 ? bottomPadding * 1.2 : defaultPadding;

  AppLocalizations? get l10n => AppLocalizations.of(this);

  Future<void> copyText(String textToCopy) async {
    if (textToCopy.isEmpty) return;

    await Clipboard.setData(ClipboardData(text: textToCopy));

    ScaffoldMessenger.of(
      this,
    ).showSnackBar(SnackBar(content: Text(textToCopy)));
  }

  String formattedDate([DateTime? date]) =>
      DateFormat('dd-MM-yyyy').format(date ?? DateTime.now());
}
