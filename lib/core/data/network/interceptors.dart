import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' as getx;
import 'package:safe_word/core/config/urls.dart';
import 'package:safe_word/core/routes/routes.dart';

import '../../services/session_controller/session_controller.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    final modifiedOptions = options.copyWith(
      validateStatus: (statusCode) =>
          statusCode != null && statusCode >= 200 && statusCode < 500,
      // baseUrl: 'http://localhost:8000/v1',
      baseUrl: Urls.baseUrl,
      headers: <String, String>{
        "Authorization":
            "Bearer ${SessionController().userModel.token ?? ""}", // Replace with your authorization method
      },
    );
    return handler.next(modifiedOptions);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (response.statusCode == 401) {
      if (response.data["message"][0] == "unauthenticated user" &&
          response.data["error"] == "unauthenticated user") {
        SessionController().removeUserPreference();
        getx.Get.offAllNamed(Routes.loginScreen);
        // ContextUtility.context
        //     .flushBarErrorMessage(message: "Invalid email or password");
      } else {}
    }
    if (kDebugMode) {
      print('RESPONSE[${response.statusCode}] => PATH: ${response.data}');
    }
    return handler.next(response);
  }

  @override
  Future onError(DioException err, ErrorInterceptorHandler handler) async {
    if (kDebugMode) {
      print('ERROR[${err.response}] => PATH: ${err.requestOptions.path}');
    }
    return handler.next(err);
  }
}
