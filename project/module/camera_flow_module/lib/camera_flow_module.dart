library camera_flow_module;

import 'dart:io';
import 'package:camera_flow_module/src/views/upload_selection_sheet.dart';
import 'package:flutter/material.dart';
import 'src/camera_flow_config.dart';

export 'src/camera_flow_config.dart';

class CameraFlow {
  static Future<File?> start(
    BuildContext context, {
    required CameraFlowConfig config,
  }) async {
    return await showModalBottomSheet<File?>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => UploadSelectionSheet(config: config),
    );
  }
}
