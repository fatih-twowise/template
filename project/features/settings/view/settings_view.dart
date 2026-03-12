import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:settings_module/settings_module.dart';

import '../../../core/base/base_view.dart';
import '../../../core/languages/language_controller.dart';
import '../../../core/router/app_route_paths.dart';
import '../../../core/user/model/user.dart';
import '../../../core/user/user_controller.dart';
import '../../../core/utils/constants/app_urls.dart';
import '../../../core/utils/constants/color_constants.dart';
import '../../../core/utils/extensions/context_extensions.dart';
import '../../../core/utils/theme/app_text_styles.dart';
import '../../../locator.dart';
import '../controller/settings_controller.dart';
import '../data/supported_languages.dart';

class SettingsView extends BaseView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget buildView(BuildContext context, SettingsController controller) {
    return const _SettingsScreenWrapper();
  }
}

class _SettingsScreenWrapper extends StatefulWidget {
  const _SettingsScreenWrapper();

  @override
  State<_SettingsScreenWrapper> createState() => _SettingsScreenWrapperState();
}

class _SettingsScreenWrapperState extends State<_SettingsScreenWrapper> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userController = getIt<UserController>();
      if (userController.token != null &&
          (userController.user == null || userController.user!.id.isEmpty) &&
          mounted) {
        userController.updateUserCreditsAndStatus();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final languageController = context.watch<LanguageController>();
    final selectedLanguage = mapLocaleToAppLanguage(languageController.current);

    final config = SettingsModuleConfig(
      primaryColor: AppColors.primaryGreen,
      surfaceColor: AppColors.background,
      onSurfaceColor: AppColors.white,
      tileBackgroundColor: AppColors.secDark,
      tileTitleStyle: context.textTheme.bodyMedium?.copyWith(
            color: AppColors.white,
          ) ??
          AppTextStyles.body1SemiBold.copyWith(
            color: AppColors.white,
          ),
      tileTrailingIconColor: AppColors.white,
      appStoreLink: AppUrls.appStoreLink,
      playStoreLink: AppUrls.playStoreLink,
      languageSectionTitle: context.l10n?.language ?? 'Language',
      supportedLanguages: supportedLanguages,
      defaultLanguage: supportedLanguages.first,
      checkIconPath: 'assets/icons/check.svg',
    );

    final tiles = <SettingsTile>[
      SettingsTile.launcher(
        title: context.l10n?.termsOfUse ?? 'Terms of Use',
        url: AppUrls.termsOfUse,
        config: config,
      ),
      SettingsTile.share(
        title: context.l10n?.shareApp ?? 'Share App',
        config: config,
      ),
      SettingsTile.launcher(
        title: context.l10n?.privacyPolicy ?? 'Privacy Policy',
        url: AppUrls.privacyPolicy,
        config: config,
      ),
      SettingsTile.contactUs(
        title: context.l10n?.contactUs ?? 'Contact Us',
        config: config,
        onTap: () => context.push(AppRoutePaths.contacts),
      ),
    ];

    return SafeArea(
      child: Theme(
        data: Theme.of(context),
        child: SettingsScreen(
          config: config,
          appBarTitle: context.l10n?.settings ?? 'Settings',
          userInfo: ValueListenableBuilder<User?>(
            valueListenable: getIt<UserController>().userChangeNotifier,
            builder: (context, user, _) {
              return Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: AppColors.secDark,
                  borderRadius: BorderRadius.circular(18.r),
                ),
                child: SettingsHeader(
                  config: SettingsHeaderConfig.defaults().copyWith(
                    labelStyle: context.textTheme.bodySmall?.copyWith(
                          color: AppColors.white,
                        ) ??
                        AppTextStyles.body2Semibold.copyWith(
                          color: AppColors.white,
                        ),
                    valueStyle: context.textTheme.bodySmall?.copyWith(
                          color: AppColors.secGrey,
                        ) ??
                        AppTextStyles.body2Regular.copyWith(
                          color: AppColors.secGrey,
                        ),
                  ),
                  isPremium: user?.isPremium ?? false,
                  userIdLabel: context.l10n?.userId ?? 'User ID',
                  userId: user?.id ?? '',
                  onUserIdCopied: () {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          context.l10n?.idCopiedToClipboard ??
                              'ID copied to clipboard',
                          style: context.textTheme.bodySmall?.copyWith(
                                color: AppColors.white,
                              ) ??
                              AppTextStyles.body2Regular.copyWith(
                                color: AppColors.white,
                              ),
                        ),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: AppColors.background,
                      ),
                    );
                  },
                  membershipStatusLabel:
                      context.l10n?.membershipStatus ?? 'Membership Status',
                  timeLeftToRenewLabel:
                      context.l10n?.timeLeftToRenewCredit ??
                          'Time Left to Renew Credit',
                  timeLeftToRenewValue: '',
                ),
              );
            },
          ),
          languageSection: LanguageSection(
            languages: supportedLanguages,
            selectedLanguage: selectedLanguage,
            config: config,
            onLanguageSelected: (language) {
              final locale = mapAppLanguageToLocale(language);
              languageController.changeLanguage(locale);
            },
          ),
          tiles: tiles,
          bottomPadding: 32.h,
        ),
      ),
    );
  }
}

