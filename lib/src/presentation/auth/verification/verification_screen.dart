import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/singleton/singleton.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:pinput/pinput.dart';
import 'package:safe_word/core/utils/utils.dart';
import 'package:safe_word/main.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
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
      return ModalProgressHUD(
        inAsyncCall: controller.isOtpLoading,
        progressIndicator: Utils.showCircularProgressIndicator(),
        child: Scaffold(
          backgroundColor: DynamicColors.primaryColor,
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 10.w),
                  child: ContainerHeader(
                    title: "OTP Verification",
                    showBack: UserSingleton().isUser ? true : false,
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0.w),
                      child: Column(
                        children: [
                          SizedBox(
                            height: context.height * 0.050,
                          ),
                          Text(
                            "Check your phone",
                            style: outrequeMediumStyle(
                              color: DynamicColors.greenColor,
                              fontWeight: FontWeight.w500,
                              fontSize: 19.sp,
                            ),
                          ),
                          10.verticalSpace,
                          Text(
                            "We’ve sent the code to your phone",
                            style: outrequeMediumStyle(
                              color: DynamicColors.whiteColor.withOpacity(.60),
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          10.verticalSpace,
                          Pinput(
                            autofocus: true,
                            length: 6,
                            controller: controller.otpController,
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
                                border:
                                    Border.all(color: DynamicColors.whiteColor),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                          20.verticalSpace,
                          Center(
                            child: Text(
                              "Didn't get the OTP code?",
                              style: outrequeMediumStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                                color:
                                    DynamicColors.whiteColor.withOpacity(.60),
                              ),
                            ),
                          ),
                          20.verticalSpace,
                          Center(
                            child: Container(
                              padding: const EdgeInsets.all(10.0),
                              decoration: BoxDecoration(
                                color: DynamicColors.greenColor,
                                borderRadius: BorderRadius.circular(50.r),
                              ),
                              child: Text(
                                "Resend",
                                style: outrequeMediumStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16.sp,
                                  color: DynamicColors.blackColor,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.viewInsetsOf(context).bottom),
            child: SafeArea(
              child: Container(
                margin: const EdgeInsets.all(8.0),
                child: CustomButton(
                  title: "Verify",
                  onPressed: () {
                    controller.otpVerify(otpApiRepository: getIt());
                    // Get.toNamed(Routes.phoneNumberScreen);
                  },
                  btnColor: DynamicColors.greenColor,
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
