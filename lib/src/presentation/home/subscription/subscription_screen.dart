import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/enums/enums.dart';
import 'package:safe_word/core/extension/media_query_extension.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  late final AuthController authController;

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
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const ContainerHeader(title: "subscription"),
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: 15.0.w, vertical: 10.h),
                child: Column(
                  children: [
                    Center(
                      child: Text(
                        "Stay Connected, Stay Safe",
                        style: outrequeMediumStyle(
                          fontSize: 19.sp,
                          fontWeight: FontWeight.w500,
                          color: DynamicColors.greenColor,
                        ),
                      ),
                    ),
                    SizedBox(height: context.height * 0.02),
                    SizedBox(
                      width: 353.w,
                      child: Text(
                        "simply dummy text of the printing and typesetting industry. Lorem Ipsumsimply dummy text of the printing and typesetting industry. Lorem Ipsum",
                        style: outrequeBoldStyle(
                          color: DynamicColors.whiteColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 18.sp,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: context.height * 0.05),
                    Row(
                      children: [
                        SvgPicture.asset(
                          ImageString.checkLogoImage,
                          width: 20.w,
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        Text(
                          "simply dummy text of the printing",
                          style: outrequeRegularStyle(
                            fontSize: 16.sp,
                            color: DynamicColors.whiteColor,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: context.height * 0.02),
                    Row(
                      children: [
                        SvgPicture.asset(
                          ImageString.checkLogoImage,
                          width: 20.w,
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        Text(
                          "printing and typesetting industry",
                          style: outrequeRegularStyle(
                            fontSize: 16.sp,
                            color: DynamicColors.whiteColor,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: context.height * 0.02),
                    Row(
                      children: [
                        SvgPicture.asset(
                          ImageString.checkLogoImage,
                          width: 20.w,
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        Text(
                          "text of the printing and",
                          style: outrequeRegularStyle(
                            fontSize: 16.sp,
                            color: DynamicColors.whiteColor,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: context.height * 0.02),
                    Row(
                      children: [
                        SvgPicture.asset(
                          ImageString.checkLogoImage,
                          width: 20.w,
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        Text(
                          "dummy text of the printing and ",
                          style: outrequeRegularStyle(
                            fontSize: 16.sp,
                            color: DynamicColors.whiteColor,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: context.height * 0.02),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        bottom: Platform.isIOS ? true : false,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 9.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GetBuilder<AuthController>(builder: (controller) {
                return Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          controller.setSubscriptionFencing =
                              SubscriptionEnum.monthly;
                        },
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              height: context.screenHeight * .20,
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0, vertical: 15.0),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: controller.subscriptionEnum ==
                                          SubscriptionEnum.monthly
                                      ? DynamicColors.greenColor
                                      : DynamicColors.whiteColor,
                                ),
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Monthly",
                                    style: outrequeRegularStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      color: controller.subscriptionEnum ==
                                              SubscriptionEnum.monthly
                                          ? DynamicColors.greenColor
                                          : DynamicColors.whiteColor,
                                    ),
                                  ),
                                  SizedBox(height: context.height * 0.01),
                                  Text(
                                    "\$20.00",
                                    style: outrequeRegularStyle(
                                      fontSize: 26.sp,
                                      fontWeight: FontWeight.w700,
                                      color: controller.subscriptionEnum ==
                                              SubscriptionEnum.monthly
                                          ? DynamicColors.greenColor
                                          : DynamicColors.whiteColor,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    "Billed Monthly",
                                    style: outrequeRegularStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                      color: controller.subscriptionEnum ==
                                              SubscriptionEnum.monthly
                                          ? DynamicColors.greenColor
                                          : DynamicColors.whiteColor,
                                    ),
                                  )
                                ],
                              ),
                            ),
                            if (controller.subscriptionEnum ==
                                SubscriptionEnum.monthly)
                              Positioned(
                                right: -5,
                                top: -5,
                                child: SvgPicture.asset(
                                    ImageString.checkCircularImage),
                              )
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10.w,
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () {
                          controller.setSubscriptionFencing =
                              SubscriptionEnum.yearly;
                        },
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Container(
                              height: context.screenHeight * .20,
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0, vertical: 15.0),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: controller.subscriptionEnum ==
                                          SubscriptionEnum.yearly
                                      ? DynamicColors.greenColor
                                      : DynamicColors.whiteColor,
                                ),
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Yearly",
                                    style: outrequeRegularStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w400,
                                      color: controller.subscriptionEnum ==
                                              SubscriptionEnum.yearly
                                          ? DynamicColors.greenColor
                                          : DynamicColors.whiteColor,
                                    ),
                                  ),
                                  SizedBox(height: context.height * 0.01),
                                  Text(
                                    "\$200.00",
                                    style: outrequeRegularStyle(
                                      fontSize: 26.sp,
                                      fontWeight: FontWeight.w700,
                                      color: controller.subscriptionEnum ==
                                              SubscriptionEnum.yearly
                                          ? DynamicColors.greenColor
                                          : DynamicColors.whiteColor,
                                    ),
                                  ),
                                  if (Platform.isAndroid)
                                    SizedBox(height: context.height * 0.01),
                                  Container(
                                    padding: const EdgeInsets.all(8.0),
                                    decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(.10),
                                        borderRadius:
                                            BorderRadius.circular(50.0.r)),
                                    child: Text(
                                      "Save \$40.00",
                                      style: outrequeRegularStyle(
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                        color: controller.subscriptionEnum ==
                                                SubscriptionEnum.yearly
                                            ? DynamicColors.greenColor
                                            : const Color(0xffFDFDFD),
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    "Free 1 Week Trial",
                                    style: outrequeRegularStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                      color: controller.subscriptionEnum ==
                                              SubscriptionEnum.yearly
                                          ? DynamicColors.greenColor
                                          : DynamicColors.whiteColor,
                                    ),
                                  )
                                ],
                              ),
                            ),
                            if (controller.subscriptionEnum ==
                                SubscriptionEnum.yearly)
                              Positioned(
                                right: -5,
                                top: -5,
                                child: SvgPicture.asset(
                                    ImageString.checkCircularImage),
                              )
                          ],
                        ),
                      ),
                    )
                  ],
                );
              }),
              SizedBox(height: context.height * 0.02),
              CustomButton(
                title: "Subscribe",
                icon: Icon(
                  Icons.arrow_forward_ios_outlined,
                  color: DynamicColors.blackColor,
                ),
                showIcon: true,
                leftAlign: true,
                onPressed: () {
                  Get.toNamed(Routes.paymentScreen);
                },
                btnColor: DynamicColors.greenColor,
              )
            ],
          ),
        ),
      ),
    );
  }
}
