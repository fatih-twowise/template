import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import '../camera_flow_config.dart';
import '../utils/image_processor.dart';
import 'preview_view.dart';

class CameraView extends StatefulWidget {
  final List<CameraDescription> cameras;
  final CameraFlowConfig config;

  const CameraView({super.key, required this.cameras, required this.config});

  @override
  State<CameraView> createState() => _CameraViewState();
}

class _CameraViewState extends State<CameraView> with WidgetsBindingObserver {
  CameraController? _controller;
  bool _isInitialized = false;
  bool _isProcessing = false;
  int _selectedCameraIndex = 0;
  FlashMode _flashMode = FlashMode.off;

  double _minAvailableZoom = 1.0;
  double _maxAvailableZoom = 1.0;
  double _currentZoomLevel = 1.0;
  double _baseScale = 1.0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initCamera(widget.cameras.first);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final CameraController? cameraController = _controller;

    if (cameraController == null || !cameraController.value.isInitialized) {
      return;
    }

    if (state == AppLifecycleState.inactive) {
      cameraController.dispose();
    } else if (state == AppLifecycleState.resumed) {
      _initCamera(cameraController.description);
    }
  }

  Future<void> _initCamera(CameraDescription cameraDescription) async {
    final cameraController = CameraController(
      cameraDescription,
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: Platform.isAndroid
          ? ImageFormatGroup.jpeg
          : ImageFormatGroup.bgra8888,
    );

    _controller = cameraController;

    try {
      await cameraController.initialize();

      _minAvailableZoom = await cameraController.getMinZoomLevel();
      _maxAvailableZoom = await cameraController.getMaxZoomLevel();
      await cameraController.setFlashMode(_flashMode);

      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    } catch (e) {
      debugPrint("Camera init error: $e");
    }
  }

  Future<void> _takePicture() async {
    if (_controller == null ||
        !_controller!.value.isInitialized ||
        _isProcessing) {
      return;
    }

    setState(() => _isProcessing = true);

    try {
      final XFile image = await _controller!.takePicture();

      final dir = await getTemporaryDirectory();
      final targetPath =
          '${dir.path}/camera_flow_${DateTime.now().millisecondsSinceEpoch}.jpg';

      final request = ImageProcessRequest(
        sourcePath: image.path,
        lensDirection: _controller!.description.lensDirection,
        rotation: 0,
        targetPath: targetPath,
      );

      final File? processedFile = await compute(processImageInIsolate, request);

      if (processedFile != null && mounted) {
        final File? confirmedFile = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PreviewView(
              imageFile: processedFile,
              config: widget.config,
            ),
          ),
        );

        if (confirmedFile != null && mounted) {
          Navigator.pop(context, confirmedFile);
        }
      }
    } catch (e) {
      debugPrint("Take picture error: $e");
    } finally {
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  bool get isFrontCamera {
    final camera = widget.cameras[_selectedCameraIndex];
    return camera.lensDirection == CameraLensDirection.front;
  }

  void _onSwitchCamera() {
    if (widget.cameras.length < 2) return;
    setState(() {
      _isInitialized = false;
      _selectedCameraIndex = (_selectedCameraIndex + 1) % widget.cameras.length;
    });
    _initCamera(widget.cameras[_selectedCameraIndex]);
  }

  void _onToggleFlash() {
    if (isFrontCamera) return;
    if (_controller == null) return;
    final nextMode =
        _flashMode == FlashMode.off ? FlashMode.torch : FlashMode.off;
    _controller!.setFlashMode(nextMode);
    setState(() => _flashMode = nextMode);
  }

  void _handleScaleStart(ScaleStartDetails details) {
    _baseScale = _currentZoomLevel;
  }

  Future<void> _handleScaleUpdate(ScaleUpdateDetails details) async {
    if (_controller == null) return;
    final currentScale = (_baseScale * details.scale)
        .clamp(_minAvailableZoom, _maxAvailableZoom);
    if (_currentZoomLevel != currentScale) {
      _currentZoomLevel = currentScale;
      await _controller!.setZoomLevel(currentScale);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized || _controller == null) {
      return const Scaffold(
          backgroundColor: Colors.black,
          body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            onScaleStart: _handleScaleStart,
            onScaleUpdate: _handleScaleUpdate,
            child: Center(
              child: CameraPreview(_controller!),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildCircleButton(
                      icon: Icons.close,
                      onTap: () => Navigator.pop(context),
                    ),
                    if (!isFrontCamera)
                      _buildCircleButton(
                        icon: _flashMode == FlashMode.off
                            ? Icons.flash_off
                            : Icons.flash_on,
                        color: _flashMode == FlashMode.off
                            ? Colors.white
                            : Colors.yellow,
                        onTap: _onToggleFlash,
                      ),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 32),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    const SizedBox(width: 50),
                    GestureDetector(
                      onTap: _takePicture,
                      child: _isProcessing
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border:
                                    Border.all(color: Colors.white, width: 4),
                                color: Colors.white.withValues(alpha: 0.2),
                              ),
                              padding: const EdgeInsets.all(3),
                              child: Container(
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                    ),
                    if (widget.cameras.length > 1)
                      _buildCircleButton(
                        icon: Icons.cameraswitch,
                        onTap: _onSwitchCamera,
                        size: 50,
                      )
                    else
                      const SizedBox(width: 50),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCircleButton(
      {required IconData icon,
      required VoidCallback onTap,
      Color color = Colors.white,
      double size = 40}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.5),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: size * 0.5),
      ),
    );
  }
}
