import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/extension/media_query_extension.dart';
import 'package:safe_word/core/routes/app_route_name.dart';
import 'package:safe_word/core/singleton/singleton.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';

class SelectedScreen extends StatelessWidget {
  const SelectedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: (context.screenHeight * 0.05)),
                Center(
                  child: Container(
                    padding: EdgeInsets.all(8.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50.r),
                      color: DynamicColors.whiteColor,
                    ),
                    child: Text(
                      "Emergency Alert App",
                      style: outrequeMediumStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w500,
                        color: DynamicColors.blackColor,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: (context.screenHeight * 0.02)),
                UserSingleton().isUser
                    ? Center(
                        child: Text(
                          "Stay Connected, Stay Safe",
                          style: outrequeBoldStyle(
                            fontSize: 19.sp,
                            fontWeight: FontWeight.w700,
                            color: DynamicColors.greenColor,
                          ),
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                        ),
                      )
                    : Center(
                        child: Text(
                          "Stay Connected,\nStay Safe",
                          style: outrequeBoldStyle(
                            fontSize: 30.sp,
                            fontWeight: FontWeight.w700,
                            color: DynamicColors.greenColor,
                          ),
                          maxLines: 2,
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                SizedBox(height: (context.screenHeight * 0.04)),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Center(
                      child: SvgPicture.asset(
                        ImageString.selectedScreenImage,
                        fit: BoxFit.cover,
                        height: 200.h,
                        width: double.infinity,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 20.w, vertical: 20.h),
                      child: Column(
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: "Welcome to ",
                                  style: outrequeBoldStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 26.sp,
                                    color: DynamicColors.blackColor,
                                  ),
                                ),
                                TextSpan(
                                  text: "safe word",
                                  style: outrequeBoldStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 26.sp,
                                    color: DynamicColors.primaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: (context.screenHeight * 0.008)),
                          Center(
                            child: Text(
                              "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
                              style: outrequeRegularStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 16.sp,
                                color: DynamicColors.blackColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                        bottom: -60.h,
                        left: 0,
                        right: 0,
                        child: CircleAvatar(
                          radius: 80.r,
                          backgroundImage: AssetImage(
                            ImageString.girlImage,
                          ),
                          backgroundColor: DynamicColors.greenColor,
                        )),
                    Positioned(
                      bottom: -70.h,
                      left: context.screenWidth * 0.15,
                      child: SvgPicture.asset(
                        ImageString.leftLineScreenImage,
                        colorFilter: ColorFilter.mode(
                          DynamicColors.whiteColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -70.h,
                      right: context.screenWidth * 0.15,
                      child: SvgPicture.asset(
                        ImageString.rightLineScreenImage,
                        colorFilter: ColorFilter.mode(
                          DynamicColors.whiteColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -145.h,
                      left: context.screenWidth * 0.10,
                      child: CircleAvatar(
                        radius: 35.r,
                        backgroundImage: AssetImage(
                          ImageString.dummyProfileImage,
                        ),
                        backgroundColor: DynamicColors.greenColor,
                        child: Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border:
                                  Border.all(color: DynamicColors.greenColor)),
                        ),
                      ),
                    ),
                    Positioned(
                        bottom: -145.h,
                        right: context.screenWidth * 0.10,
                        child: CircleAvatar(
                          radius: 35.r,
                          backgroundImage: AssetImage(
                            ImageString.dummyProfileImage,
                          ),
                          backgroundColor: DynamicColors.greenColor,
                          child: Container(
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: DynamicColors.greenColor)),
                          ),
                        )),
                    Positioned(
                      bottom: -145.h,
                      left: 0,
                      right: 0,
                      child: Padding(
                          padding: EdgeInsets.only(top: 2.h),
                          child: SvgPicture.asset(
                            ImageString.centerLineScreenImage,
                            colorFilter: ColorFilter.mode(
                                DynamicColors.whiteColor, BlendMode.srcIn),
                          )),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        bottom: true,
        child: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: 12.0, vertical: Platform.isIOS ? 0 : 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomButton(
                title: "Log In",
                onPressed: () {
                  Get.toNamed(Routes.loginScreen);
                },
              ),
              SizedBox(height: (context.screenHeight * 0.02)),
              CustomButton(
                onPressed: () {
                  Get.toNamed(Routes.signUpScreen);
                },
                title: "Sign Up",
                btnColor: DynamicColors.greenColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
