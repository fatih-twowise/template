import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../config/settings_header_config.dart';

/// Ayarlar ekranında kullanıcı ID ve üyelik durumunu gösteren header.
/// [SettingsHeaderConfig] ile renk ve font stilleri düzenlenebilir.
class SettingsHeader extends StatelessWidget {
  const SettingsHeader({
    super.key,
    required this.config,
    this.userId = '',
    this.userIdLabel = 'User ID',
    this.membershipStatusLabel = 'Membership Status',
    this.timeLeftToRenewLabel = 'Time Left to Renew Credit',
    this.timeLeftToRenewValue,
    this.isPremium = false,
    this.premiumLabel = 'PRO',
    this.freeLabel = 'Free',
    this.onUserIdCopied,
    this.labelStyle,
    this.valueStyle,
  });

  final SettingsHeaderConfig config;

  /// Gösterilecek kullanıcı ID (boşsa "..." gösterilir)
  final String userId;

  /// User ID satırının sol etiketi
  final String userIdLabel;

  /// Üyelik durumu satırının sol etiketi
  final String membershipStatusLabel;

  /// "Time Left to Renew Credit" satırının sol etiketi
  final String timeLeftToRenewLabel;

  /// Kredi yenileme süresi değeri (örn. "5 days"). null ise satır gösterilmez.
  final String? timeLeftToRenewValue;

  /// true ise premium badge (PRO), false ise free badge gösterilir
  final bool isPremium;

  /// Premium badge metni
  final String premiumLabel;

  /// Free badge metni
  final String freeLabel;

  /// User ID kopyalandıktan sonra çağrılır (örn. SnackBar göstermek için)
  final VoidCallback? onUserIdCopied;

  /// Config'i override eden etiket stili (opsiyonel)
  final TextStyle? labelStyle;

  /// Config'i override eden değer stili (opsiyonel)
  final TextStyle? valueStyle;

  @override
  Widget build(BuildContext context) {
    final effectiveLabelStyle = labelStyle ??
        config.labelStyle ??
        const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 12,
          height: 1,
          letterSpacing: 0,
          color: Colors.black,
        );
    final effectiveValueStyle = valueStyle ??
        config.valueStyle ??
        const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12,
          height: 1,
          letterSpacing: 0,
          color: Color(0xFFA2A2A2),
        );
    final copyIconColor = config.copyIconColor ?? const Color(0xFFA2A2A2);

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 12.h,
      children: [
        // User ID Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _LabelCell(text: userIdLabel, style: effectiveLabelStyle),
            SizedBox(width: 8.w),
            Expanded(
              child: InkWell(
                onTap: () async {
                  if (userId.isNotEmpty) {
                    await Clipboard.setData(ClipboardData(text: userId));
                    if (context.mounted) {
                      onUserIdCopied?.call();
                    }
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Flexible(
                      child: Text(
                        userId.isEmpty ? '...' : userId,
                        style: effectiveValueStyle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(
                      Icons.copy,
                      size: 14.sp,
                      color: copyIconColor,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        // Membership status Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _LabelCell(text: membershipStatusLabel, style: effectiveLabelStyle),
            SizedBox(width: 8.w),
            _MembershipBadge(
              config: config,
              isPremium: isPremium,
              premiumLabel: premiumLabel,
              freeLabel: freeLabel,
              valueStyle: valueStyle ?? config.valueStyle,
            ),
          ],
        ),
        if (timeLeftToRenewValue != null && isPremium) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _LabelCell(text: timeLeftToRenewLabel, style: effectiveLabelStyle),
              SizedBox(width: 8.w),
              Flexible(
                child: Text(
                  timeLeftToRenewValue!,
                  style: effectiveValueStyle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

class _LabelCell extends StatelessWidget {
  const _LabelCell({
    required this.text,
    required this.style,
  });

  final String text;
  final TextStyle style;

  static const double _maxWidthFactor = 0.35;

  @override
  Widget build(BuildContext context) {
    final maxWidth = MediaQuery.sizeOf(context).width * _maxWidthFactor;
    return SizedBox(
      width: maxWidth,
      child: FittedBox(
        alignment: Alignment.centerLeft,
        fit: BoxFit.scaleDown,
        child: Text(
          text,
          style: style,
          maxLines: 1,
        ),
      ),
    );
  }
}

class _MembershipBadge extends StatelessWidget {
  const _MembershipBadge({
    required this.config,
    required this.isPremium,
    required this.premiumLabel,
    required this.freeLabel,
    this.valueStyle,
  });

  final SettingsHeaderConfig config;
  final bool isPremium;
  final String premiumLabel;
  final String freeLabel;
  final TextStyle? valueStyle;

  @override
  Widget build(BuildContext context) {
    final label = isPremium ? premiumLabel : freeLabel;

    if (config.badgeBuilder != null) {
      return config.badgeBuilder!(
        context,
        isPremium: isPremium,
        label: label,
      );
    }

    // Varsayılan: basic PRO / Free container
    final badge = config.defaultBadge ?? DefaultBadgeConfig.defaults();
    final theme = Theme.of(context);

    final padding = EdgeInsets.symmetric(vertical: 5.h, horizontal: 10.w);

    if (isPremium) {
      final textStyle = badge.premiumTextStyle ?? theme.textTheme.labelMedium ?? const TextStyle();
      final decoration = badge.premiumBoxDecoration ??
          BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              colors: [Color(0xFFF4B81D), Color(0xFFF8E36F)],
            ),
          );
      return Container(
        width: 56.w,
        height: 25.h,
        padding: padding,
        decoration: decoration,
        child: Center(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: textStyle.copyWith(height: 1, letterSpacing: 0),
          ),
        ),
      );
    }

    final freeTextStyle = badge.freeTextStyle ?? theme.textTheme.labelMedium ?? const TextStyle();
    final freeDecoration = badge.freeBoxDecoration ??
        BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: const Color(0xFFA2A2A2).withValues(alpha: 0.3),
        );

    return Container(
      width: 56.w,
      height: 25.h,
      padding: padding,
      decoration: freeDecoration,
      child: Center(
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: freeTextStyle.copyWith(height: 1, letterSpacing: 0),
        ),
      ),
    );
  }
}
