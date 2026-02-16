// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pixo/core/network/api_paths.dart';
import 'package:pixo/core/network/interceptors/auth_interceptor.dart';
import 'package:pixo/core/network/interceptors/network_interceptor.dart';
import 'package:pixo/core/router/app_router.dart';
import 'package:pixo/core/utils/enums/http_type.dart';
import 'package:pixo/core/utils/exceptions/api_exceptions.dart';

final class ApiService {
  ApiService._();
  static ApiService instance = ApiService._();

  late final Dio _dio;
  late final Dio _dioNoAuth;
  bool isLoadingState = false;

  void init() {
    final baseOptions = BaseOptions(
      baseUrl: ApiPaths.baseUrl,
      connectTimeout: const Duration(seconds: 180),
      headers: {'Accept': 'application/json'},
    );

    _dio = Dio(baseOptions);
    _dioNoAuth = Dio(baseOptions);

    _dio.interceptors
      ..add(AuthInterceptor())
      ..add(NetworkInterceptor(_dio));
    _dioNoAuth.interceptors.add(NetworkInterceptor(_dioNoAuth));
  }

  Future<T?> request<T>(
    String path, {
    required T Function(Map<String, dynamic> json) fromJson,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    HttpType method = HttpType.get,
    bool requiresAuth = true,
    bool showLoading = false,
  }) async {
    final currentDio = requiresAuth ? _dio : _dioNoAuth;
    final context = navigatorKey.currentContext;
    try {
      if (showLoading &&
          context != null &&
          !isLoadingState &&
          context.mounted) {
        isLoadingState = true;
        unawaited(
          showDialog<void>(
            context: context,
            barrierDismissible: false,
            builder: (dialogContext) =>
                const Center(child: CircularProgressIndicator()),
          ),
        );
      }
      final response = await currentDio.request<Object>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(method: method.type.toUpperCase()),
      );
      final responseData = response.data;
      if (responseData == null) return null;

      if (responseData is List) {
        return responseData
                .map((e) => fromJson(e as Map<String, dynamic>))
                .toList()
            as T;
      }
      if (responseData is Map<String, dynamic>) {
        return fromJson(responseData);
      }
      return responseData as T;
    } on DioException catch (e) {
      log('Network Error: ${e.message}');
      throw NetworkException.fromDioError(e);
    } on NoNetworkConnectionException catch (_) {
      rethrow;
    } catch (e, stackTrace) {
      throw NetworkException(
        message: 'An unknown error occurred: $e $stackTrace',
      );
    } finally {
      if (showLoading && context != null && isLoadingState && context.mounted) {
        isLoadingState = false;
        Navigator.maybeOf(context, rootNavigator: true)?.maybePop();
      }
    }
  }

  Future<Response<List<int>>?> download(
    String path, {
    dynamic data,
    HttpType method = HttpType.post,
  }) async {
    final currentDio = _dio;
    try {
      return await currentDio.request<List<int>>(
        path,
        data: data,
        options: Options(
          method: method.type.toUpperCase(),
          responseType: ResponseType.bytes,
        ),
      );
    } on DioException catch (e) {
      log('Network Error (Download): ${e.message}');
      return null;
    } catch (e) {
      return null;
    }
  }
}
