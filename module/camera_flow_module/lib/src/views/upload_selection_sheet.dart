import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:camera/camera.dart';
import '../camera_flow_config.dart';
import 'camera_view.dart';
import 'preview_view.dart';

class UploadSelectionSheet extends StatelessWidget {
  final CameraFlowConfig config;

  const UploadSelectionSheet({super.key, required this.config});

  Future<void> _handleCamera(BuildContext context) async {
    var status = await Permission.camera.request();

    if (status.isPermanentlyDenied) {
      if (context.mounted) _showSettingsDialog(context);
      return;
    }

    if (!status.isGranted) return;

    final cameras = await availableCameras();
    if (cameras.isEmpty) return;

    if (context.mounted) {
      final File? result = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CameraView(cameras: cameras, config: config),
        ),
      );

      if (result != null && context.mounted) {
        Navigator.pop(context, result);
      }
    }
  }

  Future<void> _handleGallery(BuildContext context) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);

      if (image != null && context.mounted) {
        final File? confirmedFile = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PreviewView(
              imageFile: File(image.path),
              config: config,
            ),
          ),
        );

        if (confirmedFile != null && context.mounted) {
          Navigator.pop(context, confirmedFile);
        }
      }
    } catch (e) {
      debugPrint("Gallery error: $e");
      if (context.mounted) _showSettingsDialog(context);
    }
  }

  void _showSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(config.textCameraPermissionTitle),
        content: Text(config.textCameraPermissionDesc),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              config.textCancelButton,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              openAppSettings();
            },
            child: Text(config.textSettingsButton,
                style: TextStyle(color: config.primaryColor)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24).r,
      decoration: BoxDecoration(
        color: config.surfaceColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)).r,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40.w,
            height: 4.h,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Gap(20.h),
          Text(
            config.textUploadTitle,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          Gap(24.h),
          _buildActionButton(
            context,
            label: config.textButtonTake,
            onTap: () => _handleCamera(context),
          ),
          Gap(12.w),
          _buildActionButton(
            context,
            label: config.textButtonGallery,
            onTap: () => _handleGallery(context),
          ),
          Gap(MediaQuery.of(context).padding.bottom.h + (16.h * 1.2)),
        ],
      ),
    );
  }

  Widget _buildActionButton(BuildContext context,
      {required String label, required VoidCallback onTap}) {
    return SizedBox(
      width: double.infinity,
      height: 54.w,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: config.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30).r,
          ),
          elevation: 0,
        ),
        onPressed: onTap,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
