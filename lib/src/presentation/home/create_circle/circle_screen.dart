import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/routes/app_route_name.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

class CircleScreen extends StatelessWidget {
  const CircleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: const ContainerHeader(
              title: "Circle",
              showBack: false,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 20.0, top: 20.0, right: 20.0, bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text("Invitation",
                          style: outrequeBoldStyle(
                            fontSize: 19.sp,
                            fontWeight: FontWeight.w700,
                            color: DynamicColors.greenColor,
                          )),
                    ),
                    20.h.verticalSpace,
                    Center(
                      child: SizedBox(
                        width: 315.w,
                        child: Text(
                          "Lorem Ipsum is simply dummy text of the printing and typesetting ",
                          style: outrequeMediumStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: DynamicColors.whiteColor,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    20.h.verticalSpace,
                    Center(
                      child: Text(
                        "Family Circle",
                        style: outrequeBoldStyle(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w700,
                          color: DynamicColors.greenColor,
                        ),
                      ),
                    ),
                    20.h.verticalSpace,
                    Align(
                      alignment: Alignment.centerRight,
                      child: SizedBox(
                        width: 315.w,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: 149.w,
                                  child: Text(
                                    "Created by ",
                                    style: outrequeRegularStyle(
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.w400,
                                      color: DynamicColors.whiteColor,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(
                                  width: 149.w,
                                  child: Text(
                                    "Name here ",
                                    style: outrequeMediumStyle(
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.w500,
                                      color: DynamicColors.whiteColor,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            10.h.verticalSpace,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  width: 149.w,
                                  child: Text(
                                    "Created by ",
                                    style: outrequeRegularStyle(
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.w400,
                                      color: DynamicColors.whiteColor,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(
                                  width: 149.w,
                                  child: Text(
                                    "Name here ",
                                    style: outrequeMediumStyle(
                                      fontSize: 22.sp,
                                      fontWeight: FontWeight.w500,
                                      color: DynamicColors.whiteColor,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      )),
      bottomNavigationBar: SafeArea(
          child: Container(
        margin: const EdgeInsets.all(10.0),
        child: CustomButton(
          title: "Next",
          onPressed: () {
            Get.toNamed(Routes.myRoleScreen);
          },
          btnColor: DynamicColors.greenColor,
        ),
      )),
    );
  }
}
