import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/main.dart';

class ChangeAdminStattusScreen extends StatelessWidget {
  const ChangeAdminStattusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
          child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: const ContainerHeader(title: "Change Admin Status"),
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: 20.0, top: 10.0, right: 20.0, bottom: 10),
              child: Column(
                children: [
                  Center(
                    child: Text(
                      "Admin Status",
                      style: outrequeMediumStyle(
                        fontSize: 19.sp,
                        fontWeight: FontWeight.w500,
                        color: DynamicColors.whiteColor,
                      ),
                      maxLines: 1,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: DynamicColors.whiteColor,
                      borderRadius: BorderRadius.circular(12.0.r),
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          contentPadding: EdgeInsets.only(left: 10.w),
                          leading: Container(
                            width: 40.w,
                            height: 40.w,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                    image: NetworkImage(dummyProfile))),
                          ),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Sara",
                                style: outrequeBoldStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14.sp,
                                  color: DynamicColors.blackColor,
                                ),
                              ),
                              Text(
                                "infoSara@gmail.com",
                                style: outrequeLightStyle(
                                  fontWeight: FontWeight.w300,
                                  fontSize: 14.sp,
                                  color: DynamicColors.blackColor,
                                ),
                              ),
                            ],
                          ),
                          trailing: Switch(
                            value: false,
                            onChanged: (value) {},
                            trackOutlineColor: const WidgetStatePropertyAll(
                                Colors.transparent),
                            inactiveTrackColor:
                                DynamicColors.blackColor.withOpacity(0.12),
                            inactiveThumbColor: DynamicColors.whiteColor,
                            activeTrackColor: DynamicColors.greenColor,
                            thumbColor: WidgetStatePropertyAll(
                                DynamicColors.whiteColor),
                          ),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        ListTile(
                          contentPadding: EdgeInsets.only(left: 10.w),
                          leading: Container(
                            width: 40.w,
                            height: 40.w,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                    image: NetworkImage(dummyProfile))),
                          ),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "John",
                                style: outrequeBoldStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14.sp,
                                  color: DynamicColors.blackColor,
                                ),
                              ),
                              Text(
                                "infoSara@gmail.com",
                                style: outrequeLightStyle(
                                  fontWeight: FontWeight.w300,
                                  fontSize: 14.sp,
                                  color: DynamicColors.blackColor,
                                ),
                              ),
                            ],
                          ),
                          trailing: Switch(
                            value: true,
                            onChanged: (value) {},
                            trackOutlineColor: const WidgetStatePropertyAll(
                                Colors.transparent),
                            inactiveTrackColor:
                                DynamicColors.blackColor.withOpacity(0.12),
                            inactiveThumbColor: DynamicColors.whiteColor,
                            activeTrackColor: DynamicColors.greenColor,
                            thumbColor: WidgetStatePropertyAll(
                                DynamicColors.whiteColor),
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      )),
    );
  }
}
