import 'dart:async';
import 'dart:developer';

import 'package:get/get.dart' as getx;
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/services/session_controller/session_controller.dart';
import 'package:safe_word/core/services/storage/local_storage.dart';
import 'package:safe_word/core/utils/constant.dart';

class SplashServices {
  void checkAuthentication() async {
    String? isFirst = await LocalStorage().realValue(isFirstTime);
    bool? isFirstTimeData = isFirst == null ? null : bool.tryParse(isFirst);
    SessionController().getUserPrefrences().then((data) {
      log(SessionController().userModel.token.toString());
      if (SessionController().isLogin ?? false) {
        Timer(
          const Duration(seconds: 3),
          () {
            getx.Get.offAllNamed(Routes.entryPointScreen);
          },
        );
      } else {
        if (isFirstTimeData != null && isFirstTimeData == true) {
          Timer(
            const Duration(seconds: 3),
            () {
              getx.Get.offAllNamed(Routes.selectedScreen);
            },
          );
        } else {
          Timer(
            const Duration(seconds: 3),
            () {
              getx.Get.offAllNamed(Routes.onboardScreen);
            },
          );
        }
      }
    }).onError((error, _) {
      if (isFirstTimeData != null && isFirstTimeData == true) {
        Timer(
          const Duration(seconds: 3),
          () {
            getx.Get.offAllNamed(Routes.selectedScreen);
          },
        );
      } else {
        Timer(
          const Duration(seconds: 3),
          () {
            getx.Get.offAllNamed(Routes.onboardScreen);
          },
        );
      }
    });
  }
}
