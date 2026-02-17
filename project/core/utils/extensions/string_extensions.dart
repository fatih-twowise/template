// ignore_for_file: unnecessary_this

import '../../network/api_paths.dart';

extension StringExtensions on String {
  String get withBaseUrl {
    return ApiPaths.baseUrl + this;
  }
}
