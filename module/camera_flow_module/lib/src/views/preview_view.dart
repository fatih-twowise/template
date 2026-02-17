import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../camera_flow_config.dart';

class PreviewView extends StatelessWidget {
  final File imageFile;
  final CameraFlowConfig config;

  const PreviewView({super.key, required this.imageFile, required this.config});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.file(imageFile, fit: BoxFit.contain),
          Positioned(
            bottom: MediaQuery.of(context).padding.bottom.h + 16.h,
            left: 20.w,
            right: 20.w,
            child: Row(
              children: [
                Expanded(
                  child: _buildButton(
                    context,
                    text: config.textButtonRetake,
                    color: config.secondaryColor,
                    onTap: () => Navigator.pop(context),
                  ),
                ),
                Gap(16.h),
                Expanded(
                  child: _buildButton(
                    context,
                    text: config.textButtonConfirm,
                    color: config.primaryColor,
                    onTap: () => Navigator.pop(context, imageFile),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildButton(BuildContext context,
      {required String text,
      required Color color,
      required VoidCallback onTap}) {
    return SizedBox(
      height: 54.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(30).r),
          elevation: 0,
        ),
        onPressed: onTap,
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16.sp,
          ),
        ),
      ),
    );
  }
}
