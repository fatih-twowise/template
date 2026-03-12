import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Sadece container (gölge, radius, padding). İçerik [child] ile verilir.
class SettingsTileContainer extends StatelessWidget {
  const SettingsTileContainer({
    super.key,
    required this.child,
    this.radius,
    required this.backgroundColor,
  });

  final Widget child;
  final double? radius;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(radius ?? 16).r,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .05),
            blurRadius: 10,
            spreadRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20).r,
        child: child,
      ),
    );
  }
}
