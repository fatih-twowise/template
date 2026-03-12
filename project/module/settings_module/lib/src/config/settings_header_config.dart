import 'package:flutter/material.dart';

/// Badge container'ı dışarıdan vermek için: [isPremium] ve [label] ("PRO" / "Free") ile widget döner.
typedef BadgeBuilder = Widget Function(
  BuildContext context, {
  required bool isPremium,
  required String label,
});

/// Varsayılan badge (PRO/Free) görünümü için tek config.
class DefaultBadgeConfig {
  const DefaultBadgeConfig({
    this.premiumTextStyle,
    this.premiumBoxDecoration,
    this.freeTextStyle,
    this.freeBoxDecoration,
  });

  /// PRO badge metin stili. Verilmezse [ThemeData.textTheme.labelMedium] kullanılır.
  final TextStyle? premiumTextStyle;
  /// PRO badge container decoration (gradient veya color ile).
  final BoxDecoration? premiumBoxDecoration;
  /// Free badge metin stili. Verilmezse [ThemeData.textTheme.labelMedium] kullanılır.
  final TextStyle? freeTextStyle;
  /// Free badge container decoration.
  final BoxDecoration? freeBoxDecoration;

  factory DefaultBadgeConfig.defaults() => DefaultBadgeConfig(
    premiumBoxDecoration: const BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(16)),
      gradient: LinearGradient(
        colors: [Color(0xFFF4B81D), Color(0xFFF8E36F)],
      ),
    ),
    freeBoxDecoration: BoxDecoration(
      borderRadius: BorderRadius.all(Radius.circular(16)),
      color: const Color(0xFFA2A2A2).withValues(alpha: 0.3),
    ),
  );

  DefaultBadgeConfig copyWith({
    TextStyle? premiumTextStyle,
    BoxDecoration? premiumBoxDecoration,
    TextStyle? freeTextStyle,
    BoxDecoration? freeBoxDecoration,
  }) {
    return DefaultBadgeConfig(
      premiumTextStyle: premiumTextStyle ?? this.premiumTextStyle,
      premiumBoxDecoration: premiumBoxDecoration ?? this.premiumBoxDecoration,
      freeTextStyle: freeTextStyle ?? this.freeTextStyle,
      freeBoxDecoration: freeBoxDecoration ?? this.freeBoxDecoration,
    );
  }
}

/// Settings header görünümünü özelleştirmek için kullanılır.
/// Renkler ve [TextStyle]'lar düzenlenebilir.
class SettingsHeaderConfig {
  const SettingsHeaderConfig({
    this.labelStyle,
    this.valueStyle,
    this.copyIconColor,
    this.defaultBadge,
    this.badgeBuilder,
  });

  /// "User ID", "Membership Status" gibi etiketlerin stili
  final TextStyle? labelStyle;

  /// User ID değeri ve badge metni ("PRO" / "Free") için stil
  final TextStyle? valueStyle;

  /// Kopyala ikonunun rengi
  final Color? copyIconColor;

  /// Varsayılan badge (PRO/Free) renkleri. [badgeBuilder] verilmezse kullanılır.
  final DefaultBadgeConfig? defaultBadge;

  /// İsteğe bağlı: kendi container widget'ın. Verilmezse [defaultBadge] ile varsayılan PRO/Free görünümü kullanılır.
  final BadgeBuilder? badgeBuilder;

  /// Varsayılan siyah-beyaz tema
  factory SettingsHeaderConfig.defaults() => SettingsHeaderConfig(
    labelStyle: const TextStyle(
      fontWeight: FontWeight.w700,
      fontSize: 12,
      height: 1,
      letterSpacing: 0,
      color: Colors.black,
    ),
    valueStyle: const TextStyle(
      fontWeight: FontWeight.w500,
      fontSize: 12,
      height: 1,
      letterSpacing: 0,
      color: Color(0xFFA2A2A2),
    ),
    copyIconColor: const Color(0xFFA2A2A2),
    defaultBadge: DefaultBadgeConfig.defaults(),
  );

  SettingsHeaderConfig copyWith({
    TextStyle? labelStyle,
    TextStyle? valueStyle,
    Color? copyIconColor,
    DefaultBadgeConfig? defaultBadge,
    BadgeBuilder? badgeBuilder,
  }) {
    return SettingsHeaderConfig(
      labelStyle: labelStyle ?? this.labelStyle,
      valueStyle: valueStyle ?? this.valueStyle,
      copyIconColor: copyIconColor ?? this.copyIconColor,
      defaultBadge: defaultBadge ?? this.defaultBadge,
      badgeBuilder: badgeBuilder ?? this.badgeBuilder,
    );
  }
}
