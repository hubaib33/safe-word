import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 10),
                child: ContainerHeader(title: "Premium Membership"),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 20.0, top: 10.0, right: 20.0, bottom: 10),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: DynamicColors.greenColor,
                        borderRadius: BorderRadius.circular(26.r),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "Premium Membership",
                            style: outrequeBoldStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 22.sp,
                              color: DynamicColors.primaryColor,
                            ),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Divider(
                            color: DynamicColors.blackColor,
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Text(
                            "Lorem Ipsum is simply dummy text of the printing and Lorem Ipsum is simply dummy text of the printing and",
                            style: outrequeMediumStyle(
                              fontWeight: FontWeight.w300,
                              fontSize: 16.sp,
                              color: DynamicColors.blackColor,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Container(
                      padding: const EdgeInsets.all(22.0),
                      decoration: BoxDecoration(
                        color: DynamicColors.whiteColor,
                        borderRadius: BorderRadius.circular(36.r),
                      ),
                      child: Column(
                        children: [
                          const RowWidget(
                            title: "Plan Type",
                            title2: "Free Trial",
                            isAlignleft: true,
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          const RowWidget(
                            title: "Duration",
                            title2: "7 days",
                            isAlignleft: true,
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          const RowWidget(
                            title: "Status",
                            title2: "Active",
                            isAlignleft: true,
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          const RowWidget(
                            title: "Expiry date",
                            title2: "20 may 24",
                            isAlignleft: true,
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          const RowWidget(
                            title: "Amount",
                            title2: "Free",
                            isAlignleft: true,
                          ),
                        ],
                      ),
                    )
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
          margin: const EdgeInsets.all(10.0),
          child: CustomButton(
            title: "Unsubscribe",
            onPressed: () {
              Get.offAllNamed(Routes.entryPointScreen);
            },
            btnColor: DynamicColors.greenColor,
          ),
        ),
      ),
    );
  }
}

class RowWidget extends StatelessWidget {
  final String title;
  final String title2;
  final bool isAlignleft;
  const RowWidget({
    super.key,
    required this.title,
    required this.title2,
    this.isAlignleft = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: outrequeRegularStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: DynamicColors.blackColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Expanded(
          child: Text(
            title2,
            style: outrequeBoldStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
              color: DynamicColors.primaryColor,
            ),
            textAlign: isAlignleft ? TextAlign.end : null,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        )
      ],
    );
  }
}
