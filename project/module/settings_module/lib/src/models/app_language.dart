import 'package:flutter/material.dart';

class AppLanguage {
  const AppLanguage({
    required this.name,
    required this.flagAsset,
    required this.languageCode,
    this.scriptCode,
    this.countryCode,
  });

  final String name;
  final String flagAsset;
  final String languageCode;
  final String? scriptCode;
  final String? countryCode;

  Locale get locale => Locale.fromSubtags(
        languageCode: languageCode,
        scriptCode: scriptCode,
        countryCode: countryCode,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AppLanguage &&
          runtimeType == other.runtimeType &&
          languageCode == other.languageCode &&
          scriptCode == other.scriptCode;

  @override
  int get hashCode => languageCode.hashCode ^ scriptCode.hashCode;
}
