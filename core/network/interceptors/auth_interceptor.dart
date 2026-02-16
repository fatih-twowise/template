import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pixo/core/network/api_paths.dart';
import 'package:pixo/core/router/app_router.dart';
import 'package:pixo/core/user/user_controller.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = UserController.instance.token;
    debugPrint(token);
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    final context = navigatorKey.currentContext;
    if (context != null) {
      options.headers['lang'] = Localizations.localeOf(context).languageCode;
    }

    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) async {
    final String requestUrl = response.requestOptions.uri.toString();
    if (requestUrl != '${ApiPaths.baseUrl}/api/users/me') {
      await UserController.instance.updateUserCreditsAndStatus();
    }
    handler.next(response);
  }
}
