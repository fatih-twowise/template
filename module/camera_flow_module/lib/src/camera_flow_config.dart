import 'package:flutter/material.dart';

class CameraFlowConfig {
  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;
  final Color surfaceColor;

  final String textUploadTitle;
  final String textButtonTake;
  final String textButtonGallery;
  final String textButtonRetake;
  final String textButtonConfirm;
  final String textCameraPermissionTitle;
  final String textCameraPermissionDesc;
  final String textSettingsButton;
  final String textCancelButton;

  final Widget? iconCamera;
  final Widget? iconGallery;

  CameraFlowConfig({
    this.primaryColor = Colors.black,
    this.secondaryColor = const Color(0xFF7D7D7D),
    this.backgroundColor = Colors.white,
    this.surfaceColor = const Color(0xFFF5F5F5),
    this.textUploadTitle = "Fotoğraf Yükle",
    this.textButtonTake = "Fotoğraf Çek",
    this.textButtonGallery = "Galeriden Seç",
    this.textButtonRetake = "Tekrar Çek",
    this.textButtonConfirm = "Kullan",
    this.textCameraPermissionTitle = "Kamera İzni",
    this.textCameraPermissionDesc =
        "Fotoğraf çekebilmek için ayarlardan kamera izni vermelisiniz.",
    this.textSettingsButton = "Ayarları Aç",
    this.textCancelButton = "İptal",
    this.iconCamera,
    this.iconGallery,
  });
}
