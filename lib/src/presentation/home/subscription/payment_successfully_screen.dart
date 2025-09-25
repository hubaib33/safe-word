import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';

import '../../../../core/routes/routes.dart';

class PaymentSuccessfullyScreen extends StatefulWidget {
  const PaymentSuccessfullyScreen({super.key});

  @override
  State<PaymentSuccessfullyScreen> createState() =>
      _PaymentSuccessfullyScreenState();
}

class _PaymentSuccessfullyScreenState extends State<PaymentSuccessfullyScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      Get.offAllNamed(Routes.premiumMemberShipScreen);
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
              height: context.width * .50,
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                  DynamicColors.whiteColor.withOpacity(.10),
                  DynamicColors.primaryColor
                ], begin: Alignment.centerLeft, end: Alignment.bottomRight),
                shape: BoxShape.circle,
                // color: DynamicColors.whiteColor.withOpacity(.20),
                border: Border.all(color: DynamicColors.whiteColor, width: 6),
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
              "Successfully",
              style: outrequeBoldStyle(
                fontWeight: FontWeight.w700,
                fontSize: 36.sp,
                color: DynamicColors.greenColor,
              ),
            ),
            SizedBox(
              height: context.height * 0.025,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.w),
              child: Text(
                "Lorem Ipsum is simply dummy text of the printing and Lorem Ipsum is simply ",
                style: outrequeMediumStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14.sp,
                    color: DynamicColors.whiteColor),
                textAlign: TextAlign.center,
              ),
            )
          ],
        ),
      ),
    );
  }
}
