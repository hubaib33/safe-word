import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

class SetupAutoCheckIns extends StatefulWidget {
  const SetupAutoCheckIns({super.key});

  @override
  State<SetupAutoCheckIns> createState() => _SetupAutoCheckInsState();
}

class _SetupAutoCheckInsState extends State<SetupAutoCheckIns> {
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
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: const ContainerHeader(
                title: "Set Up Auto Check-ins",
              ),
            ),
            10.verticalSpace,
            Padding(
              padding:
                  const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 10),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 18.0, horizontal: 12.0),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(21.r)),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Location Name",
                              style: outrequeRegularStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: DynamicColors.blackColor,
                              ),
                            ),
                            Text(
                              "Home",
                              style: outrequeBoldStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16.sp,
                                color: DynamicColors.primaryColor,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Address:",
                              style: outrequeRegularStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: DynamicColors.blackColor,
                              ),
                            ),
                            Text(
                              "e.g., '123 Main St, NY'",
                              style: outrequeBoldStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16.sp,
                                color: DynamicColors.primaryColor,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Radius:",
                              style: outrequeRegularStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w400,
                                color: DynamicColors.blackColor,
                              ),
                            ),
                            Text(
                              "200 meters",
                              style: outrequeBoldStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 16.sp,
                                color: DynamicColors.primaryColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  20.verticalSpace,
                  Row(
                    children: [
                      Expanded(
                          child: Text(
                        "Enable auto check-ins for this location.",
                        style: outrequeMediumStyle(
                          fontSize: 16.sp,
                          color: DynamicColors.whiteColor,
                          fontWeight: FontWeight.w500,
                        ),
                      )),
                      GetBuilder<AuthController>(builder: (controller) {
                        return Transform.scale(
                          scale: 0.8,
                          child: Switch(
                            value: controller.enabledAutoCheckInForThisLocation,
                            trackOutlineColor: const WidgetStatePropertyAll(
                                Colors.transparent),
                            onChanged: (value) {
                              controller.setEnabledAutoCheckInForThisLocation =
                                  value;
                            },
                            activeTrackColor: DynamicColors.greenColor,
                            thumbColor: WidgetStatePropertyAll(
                                DynamicColors.whiteColor),
                          ),
                        );
                      })
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        bottom: true,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Automatically check in when you arrive at or leave this location.",
                style: outrequeMediumStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16.sp,
                    color: DynamicColors.whiteColor),
              ),
              10.h.verticalSpace,
              Row(
                children: [
                  Expanded(
                      child: CustomButton(title: "Cancel", onPressed: () {})),
                  SizedBox(
                    width: 10.w,
                  ),
                  Expanded(child: Builder(builder: (context) {
                    return CustomButton(
                      title: "Save",
                      onPressed: () {
                        Get.offAllNamed(Routes.entryPointScreen);
                      },
                      btnColor: DynamicColors.greenColor,
                    );
                  })),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
