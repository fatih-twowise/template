// core/models/base_response_model.dart

final class BaseResponseModel<T> {
  final bool success;
  final String message;
  final T? data;

  BaseResponseModel({required this.success, required this.message, this.data});

  factory BaseResponseModel.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>)? fromJsonT,
  ) {
    return BaseResponseModel<T>(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: (json['data'] != null && fromJsonT != null)
          ? fromJsonT(json['data'] as Map<String, dynamic>)
          : null,
    );
  }
}
