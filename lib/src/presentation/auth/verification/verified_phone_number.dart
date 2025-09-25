import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_utils/src/extensions/context_extensions.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/singleton/singleton.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';

class VerifiedPhoneNumber extends StatefulWidget {
  const VerifiedPhoneNumber({super.key});

  @override
  State<VerifiedPhoneNumber> createState() => _VerifiedPhoneNumberState();
}

class _VerifiedPhoneNumberState extends State<VerifiedPhoneNumber> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (UserSingleton().isUser) {
        Get.offAllNamed(Routes.createCircleScreen);
      } else {
        Get.offAllNamed(Routes.circleScreen);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: context.width * .40,
              height: context.width * .35,
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                  DynamicColors.whiteColor.withOpacity(.10),
                  DynamicColors.primaryColor
                ], begin: Alignment.centerLeft, end: Alignment.bottomRight),
                shape: BoxShape.circle,
                // color: DynamicColors.whiteColor.withOpacity(.20),
                border: Border.all(color: DynamicColors.whiteColor, width: 3),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    ImageString.checkLogoImage,
                  ),
                ],
              ),
            ),
            SizedBox(
              height: context.height * 0.02,
            ),
            Text(
              "Phone number",
              style: outrequeBoldStyle(
                fontWeight: FontWeight.w700,
                fontSize: 26.sp,
                color: DynamicColors.greenColor,
              ),
            ),
            Text(
              "Verified",
              style: outrequeBoldStyle(
                fontWeight: FontWeight.w700,
                fontSize: 26.sp,
                color: DynamicColors.greenColor,
              ),
            ),
            SizedBox(
              height: context.height * 0.025,
            ),
            Text(
              "Your phone number was successfully verified",
              style: outrequeMediumStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14.sp,
                  color: DynamicColors.whiteColor),
            )
          ],
        ),
      ),
    );
  }
}
