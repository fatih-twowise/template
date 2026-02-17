import 'dart:io';
import 'package:camera/camera.dart';
import 'package:image/image.dart' as img;

class ImageProcessRequest {
  final String sourcePath;
  final CameraLensDirection lensDirection;
  final int rotation;
  final String targetPath;

  ImageProcessRequest({
    required this.sourcePath,
    required this.lensDirection,
    required this.rotation,
    required this.targetPath,
  });
}

Future<File?> processImageInIsolate(ImageProcessRequest request) async {
  try {
    final file = File(request.sourcePath);
    final bytes = await file.readAsBytes();
    final image = img.decodeImage(bytes);

    if (image == null) return null;

    var processed = image;

    if (request.rotation != 0) {
      processed = img.copyRotate(processed, angle: request.rotation);
    }

    if (request.lensDirection == CameraLensDirection.front) {
      processed = img.flipHorizontal(processed);
    }

    final jpg = img.encodeJpg(processed, quality: 80);

    final targetFile = File(request.targetPath);
    await targetFile.writeAsBytes(jpg);

    await file.delete();

    return targetFile;
  } catch (e) {
    return null;
  }
}
