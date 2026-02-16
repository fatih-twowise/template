import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pixo/core/router/app_router.dart';

class NetworkInterceptor extends Interceptor {
  final Dio dio;

  NetworkInterceptor(this.dio);

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final context = navigatorKey.currentContext;
    if (_isConnectionError(err)) {
      if (context == null) {
        return handler.next(err);
      }

      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('No Internet Connection'),
          content: const Text(
            'Please check your internet connection and try again.',
          ),
          actions: [
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                try {
                  final response = await dio.fetch<dynamic>(err.requestOptions);
                  handler.resolve(response);
                } on Exception catch (_) {
                  handler.next(err);
                }
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    } else {
      handler.next(err);
    }
  }

  bool _isConnectionError(DioException e) {
    return e.type == DioExceptionType.connectionError ||
        e.type == DioExceptionType.connectionTimeout ||
        (e.type == DioExceptionType.unknown && e.error is SocketException);
  }
}
