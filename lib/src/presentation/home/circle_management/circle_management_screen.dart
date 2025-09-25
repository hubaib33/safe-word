import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

class CircleManagementScreen extends StatelessWidget {
  const CircleManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
          child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: const ContainerHeader(title: "Circle Management"),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 10),
            child: Column(
              children: [
                ListTile(
                  onTap: () {
                    Get.toNamed(Routes.editCircleNameScreen);
                  },
                  contentPadding: EdgeInsets.zero,
                  leading: Text(
                    "Edit Circle name",
                    style: outrequeMediumStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: DynamicColors.whiteColor,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: DynamicColors.greenColor,
                  ),
                ),
                ListTile(
                  onTap: () {
                    Get.toNamed(Routes.editroleScreen);
                  },
                  contentPadding: EdgeInsets.zero,
                  leading: Text(
                    "My role",
                    style: outrequeMediumStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: DynamicColors.whiteColor,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: DynamicColors.greenColor,
                  ),
                ),
                ListTile(
                  onTap: () {
                    Get.toNamed(Routes.changeAdminStatus);
                  },
                  contentPadding: EdgeInsets.zero,
                  leading: Text(
                    "Change Admin Status",
                    style: outrequeMediumStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: DynamicColors.whiteColor,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: DynamicColors.greenColor,
                  ),
                ),
                ListTile(
                  onTap: () {
                    Get.toNamed(Routes.addCircleMemberScreen);
                  },
                  contentPadding: EdgeInsets.zero,
                  leading: Text(
                    "Add Circle Member",
                    style: outrequeMediumStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: DynamicColors.whiteColor,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: DynamicColors.greenColor,
                  ),
                ),
                ListTile(
                  onTap: () {
                    Get.toNamed(Routes.deleteCircleScreen);
                  },
                  contentPadding: EdgeInsets.zero,
                  leading: Text(
                    "Delete Member",
                    style: outrequeMediumStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: DynamicColors.whiteColor,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: DynamicColors.greenColor,
                  ),
                ),
                ListTile(
                  onTap: () {
                    Get.toNamed(Routes.leaveCircleScreen);
                  },
                  contentPadding: EdgeInsets.zero,
                  leading: Text(
                    "Leave Circle",
                    style: outrequeMediumStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: DynamicColors.whiteColor,
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: DynamicColors.greenColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      )),
    );
  }
}
