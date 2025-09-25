
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/routes/app_route_name.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

class ForgotScreen extends StatelessWidget {
  const ForgotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ContainerHeader(title: "Forgot Password"),
              25.h.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 22.w),
                child: Center(
                  child: Text(
                    "Enter your registered email address to reset your password.",
                    style: outrequeMediumStyle(
                      fontSize: 19.sp,
                      fontWeight: FontWeight.w500,
                      color: DynamicColors.whiteColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              20.h.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 22.w),
                child: Center(
                  child: Text(
                    "We’ve sent the code to your phone",
                    style: outrequeMediumStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: DynamicColors.whiteColor.withOpacity(0.60),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              35.h.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 22.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Enter your email address",
                      style: outrequeMediumStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        color: DynamicColors.whiteColor,
                      ),
                    ),
                    10.h.verticalSpace,
                    const TextFormFieldComponent(
                      hintText: "Registered Email",
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        bottom:true,
        child: Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
          child: Container(
            margin: const EdgeInsets.all(8.0),
            child: CustomButton(
              title: "Send",
              onPressed: () {
                Get.toNamed(Routes.forgotOtpScreen);
              },
              btnColor: DynamicColors.greenColor,
            ),
          ),
        ),
      ),
    );
  }
}
