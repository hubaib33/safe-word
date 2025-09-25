import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

class ForgotOtpVerificationScreen extends StatelessWidget {
  const ForgotOtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: GetBuilder<AuthController>(builder: (context) {
        return SafeArea(
            child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ContainerHeader(title: "OTP Verification"),
              25.h.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0.w),
                child: Column(
                  children: [
                    Center(
                      child: Text(
                        "Check your phone",
                        style: outrequeBoldStyle(
                          fontSize: 19.sp,
                          color: DynamicColors.greenColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    10.h.verticalSpace,
                    Center(
                      child: Text(
                        "We’ve sent the code to your phone",
                        style: outrequeBoldStyle(
                          fontSize: 14.sp,
                          color: DynamicColors.whiteColor.withOpacity(.60),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    10.verticalSpace,
                    Pinput(
                      autofocus: true,
                      length: 6,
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
                    20.verticalSpace,
                    Center(
                      child: Text(
                        "Didn't get the OTP code?",
                        style: outrequeMediumStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                          color: DynamicColors.whiteColor.withOpacity(.60),
                        ),
                      ),
                    ),
                    20.verticalSpace,
                    Align(
                      alignment: Alignment.center,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50.r),
                          color: DynamicColors.greenColor,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "Resend",
                            style: outrequeMediumStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: DynamicColors.blackColor,
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ));
      }),
      bottomNavigationBar: SafeArea(
        bottom: true,
        child: Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
          child: Container(
              margin: const EdgeInsets.all(8.0),
              child: CustomButton(
                title: "Verify",
                onPressed: () {
                  Get.toNamed(Routes.createNewPasswordScreen);
                },
                btnColor: DynamicColors.greenColor,
              )),
        ),
      ),
    );
  }
}
