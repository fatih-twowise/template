import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models/app_language.dart';
import '../config/settings_module_config.dart';
import 'settings_tile_container.dart';

class LanguageSection extends StatefulWidget {
  const LanguageSection({
    super.key,
    required this.languages,
    required this.selectedLanguage,
    required this.config,
    required this.onLanguageSelected,
    this.title,
    this.initialExpanded = false,
  });

  final List<AppLanguage> languages;
  final AppLanguage selectedLanguage;
  final SettingsModuleConfig config;
  final ValueChanged<AppLanguage> onLanguageSelected;
  final String? title;
  /// Başlangıçta açık mu (true) kapalı mı (false).
  final bool initialExpanded;

  @override
  State<LanguageSection> createState() => _LanguageSectionState();
}

class _LanguageSectionState extends State<LanguageSection> {
  late bool _expanded;

  @override
  void initState() {
    super.initState();
    _expanded = widget.initialExpanded;
  }

  @override
  void didUpdateWidget(LanguageSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedLanguage != widget.selectedLanguage && _expanded) {
      // Dil seçildiğinde otomatik kapat
      _expanded = false;
    }
  }

  void _toggleExpanded() {
    setState(() => _expanded = !_expanded);
  }

  void _onLanguageSelected(AppLanguage lang) {
    widget.onLanguageSelected(lang);
    setState(() => _expanded = false);
  }

  @override
  Widget build(BuildContext context) {
    final backgroundColor =
        widget.config.tileBackgroundColor ?? widget.config.surfaceColor;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Üst kutu: "Language" başlığı + chevron (SettingsTile ile aynı yükseklik 56.h)
        Container(
          height: 56.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(16.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.25),
                offset: const Offset(0, 1),
                blurRadius: 3,
              ),
            ],
          ),
          child: InkWell(
            onTap: _toggleExpanded,
            borderRadius: BorderRadius.circular(16.r),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              Flexible(
                child: Text(
                  widget.title ?? widget.config.languageSectionTitle,
                  style: widget.config.tileTitleStyle?.copyWith(height: 1),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                width: 18.w,
                height: 18.w,
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: AnimatedRotation(
                  turns: _expanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    Icons.keyboard_arrow_down,
                    size: 16.sp,
                    color: widget.config.tileTrailingIconColor,
                  ),
                ),
              ),
            ],
            ),
          ),
        ),
        // Açıldığında: arada boşluk + ayrı kutu (dil listesi)
        AnimatedCrossFade(
          firstChild: const SizedBox.shrink(),
          secondChild: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 12.h),
              SettingsTileContainer(
                backgroundColor: backgroundColor,
                radius: 16.r,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: widget.languages
                      .map(
                        (lang) => _LanguageRow(
                          language: lang,
                          isSelected: lang == widget.selectedLanguage,
                          config: widget.config,
                          onTap: () => _onLanguageSelected(lang),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
          crossFadeState:
              _expanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: const Duration(milliseconds: 200),
          sizeCurve: Curves.easeOut,
        ),
      ],
    );
  }
}

class _LanguageRow extends StatelessWidget {
  const _LanguageRow({
    required this.language,
    required this.isSelected,
    required this.config,
    required this.onTap,
  });

  final AppLanguage language;
  final bool isSelected;
  final SettingsModuleConfig config;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Row(
          children: [
            if (language.flagAsset.isNotEmpty) ...[
              SvgPicture.asset(
                language.flagAsset,
                width: 20.w,
                height: 20.w,
              ),
              SizedBox(width: 12.w),
            ],
            Expanded(
              child: Text(
                language.name,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: config.onSurfaceColor,
                    ),
              ),
            ),
            Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                color: isSelected
                    ? config.primaryColor
                    : config.onSurfaceColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(6.r),
                border: Border.all(
                  color: isSelected
                      ? config.primaryColor
                      : config.onSurfaceColor.withValues(alpha: 0.3),
                  width: 1.5,
                ),
              ),
              child: isSelected
                ? Icon(
                    Icons.check,
                    size: 14.w,
                    color: config.primaryColor,
                  )
                : null,
            ),
          ],
        ),
      ),
    );
  }
}
