import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';

Future<void> checkInDialog() async {
  showDialog(
      barrierColor: Colors.black87,
      useSafeArea: true,
      barrierDismissible: false,
      context: Get.context!,
      builder: (context) {
        // Schedule the dialog to close after 2 seconds
        Future.delayed(const Duration(seconds: 2), () {
          if (context.mounted) {
            if (Navigator.canPop(context)) {
              Navigator.pop(context); // Close the dialog
            }
          }
        });
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.0)),
          title: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SvgPicture.asset(ImageString.checkInImage),
              10.verticalSpace,
              Text(
                "You Checked in!",
                style: outrequeMediumStyle(
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w500,
                  color: DynamicColors.blackColor,
                ),
                textAlign: TextAlign.center,
              )
            ],
          ),
        );
      });
}

Future<bool> sendSosAlertDialog() async {
  return showDialog<bool>(
      barrierDismissible: false,
      barrierColor: Colors.black87,
      useSafeArea: true,
      context: Get.context!,
      builder: (context) {
        Future.delayed(const Duration(seconds: 2), () {
          if (context.mounted) {
            if (Navigator.canPop(context)) {
              Navigator.pop(context, true);
            }
          }
        });

        return AlertDialog(
          backgroundColor: DynamicColors.whiteColor,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0.r)),
          title: Column(
            children: [
              SvgPicture.asset(ImageString.sosImage),
              10.verticalSpace,
              Text(
                "Send SoS Alert",
                style: outrequeMediumStyle(
                  color: DynamicColors.blackColor,
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w500,
                ),
              )
            ],
          ),
          content: Text(
            "is simply dummy text of the printing and typesetting industry. Lorem Ipsum has",
            style: outrequeRegularStyle(
              fontWeight: FontWeight.w400,
              fontSize: 14.sp,
              color: DynamicColors.blackColor,
            ),
            textAlign: TextAlign.center,
          ),
        );
      }).then((value) {
    return value ?? false;
  });
}

Future<void> leaveCircleDialog(VoidCallback onLeaveCircle) async {
  showDialog(
      barrierDismissible: false,
      barrierColor: Colors.black87,
      useSafeArea: true,
      context: Get.context!,
      builder: (context) {
        return AlertDialog(
          contentPadding: const EdgeInsets.all(22),
          actionsPadding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 2.w),
          backgroundColor: DynamicColors.whiteColor,
          title: Center(
            child: Text(
              "Leave Circle?",
              style: outrequeMediumStyle(
                fontSize: 26.sp,
                fontWeight: FontWeight.w500,
                color: DynamicColors.blackColor,
              ),
            ),
          ),
          content: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(children: [
                TextSpan(
                    text: "Are you sure you want to leave ",
                    style: outrequeLightStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w300,
                      color: DynamicColors.blackColor,
                    )),
                TextSpan(
                    text: "the ",
                    style: outrequeLightStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w300,
                      color: DynamicColors.blackColor,
                    )),
                TextSpan(
                    text: "Family circle ",
                    style: outrequeBoldStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w700,
                      color: DynamicColors.primaryColor,
                    )),
                TextSpan(
                    text: "? ",
                    style: outrequeLightStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w300,
                      color: DynamicColors.blackColor,
                    )),
              ])),
          actions: [
            Container(
              margin: const EdgeInsets.all(4.0),
              child: Row(
                children: [
                  SizedBox(
                    width: 5.w,
                  ),
                  Expanded(
                    child: SizedBox(
                      height: 40.h,
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: DynamicColors.newWhiteColor),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            "Cancel",
                            style: outrequeRegularStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                              color: DynamicColors.blackColor,
                            ),
                          )),
                    ),
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  Expanded(
                    child: SizedBox(
                      height: 40.h,
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: DynamicColors.redColor),
                          onPressed: () {
                            Navigator.pop(context);
                            onLeaveCircle();
                          },
                          child: Text(
                            "Leave Circle",
                            style: outrequeRegularStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              color: DynamicColors.whiteColor,
                            ),
                          )),
                    ),
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                ],
              ),
            )
          ],
        );
      });
}
