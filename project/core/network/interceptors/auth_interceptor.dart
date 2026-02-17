import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import '../api_paths.dart';
import '../../router/app_router.dart';
import '../../../locator.dart';
import '../../user/user_controller.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = getIt<UserController>().token;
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
      await getIt<UserController>().updateUserCreditsAndStatus();
    }
    handler.next(response);
  }
}
