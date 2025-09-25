import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

class JoinACircleScreen extends StatelessWidget {
  const JoinACircleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
          child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: const ContainerHeader(
              title: "Join a Circle",
            ),
          ),
          10.h.verticalSpace,
          Expanded(
              child: SingleChildScrollView(
            child: Padding(
              padding:
                  const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  20.h.verticalSpace,
                  Text(
                    "Enter the invite code",
                    style: outrequeBoldStyle(
                      fontSize: 19.sp,
                      fontWeight: FontWeight.w700,
                      color: DynamicColors.whiteColor,
                    ),
                  ),
                  10.verticalSpace,
                  Pinput(
                    autofocus: true,
                    length: 6,
                    onChanged: (value) {
                    },
                    defaultPinTheme: PinTheme(
                      width: 56,
                      height: 66,
                      textStyle: outrequeBoldStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 26.sp,
                        color: DynamicColors.whiteColor,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(.20),
                        border: Border.all(color: DynamicColors.whiteColor),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ))
        ],
      )),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
          child: Container(
            margin: const EdgeInsets.all(8.0),
            child: CustomButton(
              title: "Submit",
              onPressed: () {
                Get.back();
              },
              btnColor: DynamicColors.greenColor,
            ),
          ),
        ),
      ),
    );
  }
}
