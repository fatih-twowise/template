import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/settings_module_config.dart';

/// Ayarlar ekranında kullanılan tek satırlık tile. Stil [config] veya temadan gelir.
/// Factory ile hazır davranışlar: [SettingsTile.launcher], [SettingsTile.share], [SettingsTile.rate].
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.title,
    this.onTap,
    this.onTapWithContext,
    this.trailing,
    this.config,
  });

  /// URL'yi tarayıcı / in-app web view ile açar.
  factory SettingsTile.launcher({
    required String title,
    required String url,
    Key? key,
    SettingsModuleConfig? config,
  }) {
    return SettingsTile(
      key: key,
      title: title,
      config: config,
      onTap: () async {
        final uri = Uri.parse(url);
        if (!await launchUrl(uri, mode: LaunchMode.inAppWebView)) {
          debugPrint('Could not launch $uri');
        }
      },
    );
  }

  /// Uygulama mağaza linkini paylaşır. [config.appStoreLink] / [config.playStoreLink] veya parametreler kullanılır.
  factory SettingsTile.share({
    required String title,
    Key? key,
    SettingsModuleConfig? config,
    String? appStoreLink,
    String? playStoreLink,
  }) {
    return SettingsTile(
      key: key,
      title: title,
      config: config,
      onTapWithContext: (BuildContext context) async {
        final iosLink = appStoreLink ?? config?.appStoreLink ?? '';
        final androidLink = playStoreLink ?? config?.playStoreLink ?? '';
        final appLink = Platform.isIOS ? iosLink : androidLink;
        if (appLink.isEmpty) {
          debugPrint('SettingsTile.share: appStoreLink/playStoreLink not set');
          return;
        }
        await SharePlus.instance.share(
          ShareParams(
            text: appLink,
          ),
        );
      },
    );
  }

  /// Mağaza değerlendirme akışı. [onRateTap] uygulama tarafında (InAppReview, storage vb.) yapılır.
  factory SettingsTile.rate({
    required String title,
    required String appStoreId,
    required Future<void> Function(String appStoreId) onRateTap,
    Key? key,
    SettingsModuleConfig? config,
  }) {
    return SettingsTile(
      key: key,
      title: title,
      config: config,
      onTap: () => onRateTap(appStoreId),
    );
  }

  /// Contact Us / iletişim sayfasına yönlendirme gibi özel aksiyonlar için. [onTap] tamamen uygulama tarafında verilir (örn. sayfa yönlendirmesi).
  factory SettingsTile.contactUs({
    required String title,
    required VoidCallback onTap,
    Key? key,
    SettingsModuleConfig? config,
    Widget? trailing,
  }) {
    return SettingsTile(
      key: key,
      title: title,
      config: config,
      onTap: onTap,
      trailing: trailing,
    );
  }

  final String title;
  final VoidCallback? onTap;
  final void Function(BuildContext context)? onTapWithContext;
  final Widget? trailing;
  final SettingsModuleConfig? config;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final surfaceColor = config?.tileBackgroundColor ?? config?.surfaceColor ?? theme.cardColor;
    final onSurface = config?.onSurfaceColor ?? theme.colorScheme.onSurface;
    final titleStyle = config?.tileTitleStyle ??
        theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: onSurface,
        ) ??
        TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 14.sp,
          color: onSurface,
        );
    final trailingColor = config?.tileTrailingIconColor ?? onSurface;

    void handleTap() {
      if (onTapWithContext != null) {
        onTapWithContext!(context);
      } else {
        onTap?.call();
      }
    }

    return GestureDetector(
      onTap: onTap != null || onTapWithContext != null ? handleTap : null,
      child: Container(
        width: double.infinity,
        height: 56.h,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.25),
              offset: const Offset(0, 1),
              blurRadius: 3,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                title, 
                style: titleStyle.copyWith(height: 1), 
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            trailing ??
              Container(
                width: 24.w,
                height: 24.w,
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  shape: BoxShape.circle,
                ),
                padding: EdgeInsets.only(left: 2.w, right: 1.w),
                alignment: Alignment.center,
                child: Icon(Icons.arrow_forward_ios, size: 12.sp, color: trailingColor),
              ),
          ],
        ),
      ),
    );
  }
}
