import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';

class SocialButtons extends StatefulWidget {
  const SocialButtons({super.key});

  @override
  State<SocialButtons> createState() => _SocialButtonsState();
}

class _SocialButtonsState extends State<SocialButtons> {
  late AuthController authController;

  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<AuthController>()) {
      authController = Get.find<AuthController>();
    } else {
      authController = Get.put(AuthController());
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (Platform.isIOS)
            GestureDetector(
              onTap: () {
              },
              child: Container(
                width: 50.w,
                height: 50.w,
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50.0),
                  color: DynamicColors.whiteColor,
                ),
                child: SvgPicture.asset(ImageString.appleImage),
              ),
            ),
          SizedBox(
            width: 10.w,
          ),
          GestureDetector(
            onTap: () {
            },
            child: Container(
              width: 50.w,
              height: 50.w,
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50.0),
                color: DynamicColors.whiteColor,
              ),
              child: SvgPicture.asset(ImageString.googleLogoImage),
            ),
          ),
          SizedBox(
            width: 10.w,
          ),
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 50.w,
              height: 50.w,
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50.0),
                color: DynamicColors.whiteColor,
              ),
              child: SvgPicture.asset(ImageString.facebookLogoImage),
            ),
          ),
          SizedBox(
            width: 10.w,
          ),
        ],
      );
    });
  }
}
