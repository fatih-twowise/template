import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../config/settings_module_config.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.config,
    required this.tiles,
    this.appBarTitle,
    this.leading,
    this.trailing,
    this.userInfo,
    this.languageSection,
    this.bottomPadding,
  });

  final SettingsModuleConfig config;
  final List<Widget> tiles;
  final String? appBarTitle;
  final Widget? leading;
  final Widget? trailing;
  final Widget? userInfo;
  final Widget? languageSection;
  final double? bottomPadding;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: leading,
        title: appBarTitle == null
            ? null
            : Text(
                appBarTitle!,
              ),
        actions: [
          if (trailing != null) trailing!,
        ],
      ),
      body: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              if (userInfo != null) ...[
                userInfo!,
                SizedBox(height: 16.h),
              ],
              if (languageSection != null) ...[
                languageSection!,
                SizedBox(height: 8.h),
              ],
              Column(
                children: tiles
                    .map(
                      (tile) => Padding(
                        padding: EdgeInsets.only(bottom: 8.h),
                        child: tile,
                      ),
                    )
                    .toList(),
              ),
              SizedBox(height: (bottomPadding ?? 32.h)),
            ],
          ),
        ),
      ),
    );
  }
}
