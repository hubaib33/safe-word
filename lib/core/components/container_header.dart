import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/utils/colors.dart';

import '../utils/styles.dart';

class ContainerHeader extends StatelessWidget {
  final String title;
  final bool showBack;
  final VoidCallback? onBack;
  final double? width;
  const ContainerHeader({
    super.key,
    required this.title,
    this.showBack = true,
    this.onBack,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: showBack == true
            ? MainAxisAlignment.spaceBetween
            : MainAxisAlignment.center,
        children: [
          if (showBack)
            Container(
              height: 40.w,
              width: 40.w,
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              decoration: BoxDecoration(
                color: DynamicColors.whiteColor,
                borderRadius: BorderRadius.circular(50.0),
              ),
              child: GestureDetector(
                onTap: onBack ??
                    () {
                      Get.back();
                    },
                child: const Icon(
                  Icons.arrow_back_ios,
                  color: Colors.black,
                ),
              ),
            ),
          Container(
            height: 40.w,
            // width: width ?? 221.w,
            margin: EdgeInsets.symmetric(horizontal: 20.w),
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            decoration: BoxDecoration(
              color: DynamicColors.whiteColor,
              borderRadius: BorderRadius.circular(50.0),
            ),
            child: Center(
              child: Text(
                title,
                style: outrequeBoldStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 17.sp,
                    color: DynamicColors.blackColor),
              ),
            ),
          ),
          if (showBack)
            Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(50.0),
              ),
              child: GestureDetector(
                onTap: () {
                  // Get.back();
                },
                child: const Icon(
                  Icons.arrow_back_ios,
                  color: Colors.transparent,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
