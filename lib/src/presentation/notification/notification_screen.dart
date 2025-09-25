import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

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
              title: "Notifications",
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 20.0,
              top: 10.0,
              right: 20.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Recent Notifications",
                  style: outrequeMediumStyle(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w700,
                    color: DynamicColors.whiteColor,
                  ),
                ),
                20.verticalSpace,
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding:
                  const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 10),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 10.h),
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: DynamicColors.whiteColor,
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                "Geo-fence Alert",
                                style: outrequeBoldStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w700,
                                  color: DynamicColors.redColor,
                                ),
                              ),
                            ),
                            Text(
                              "5 mins ago",
                              style: outrequeRegularStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w400,
                                color: DynamicColors.blackColor,
                              ),
                            )
                          ],
                        ),
                        10.h.verticalSpace,
                        Text(
                          "John entered 'Home' geofence at 3:45 PM.",
                          style: outrequeRegularStyle(
                            fontSize: 14.sp,
                            color: DynamicColors.blackColor,
                            fontWeight: FontWeight.w400,
                          ),
                        )
                      ],
                    ),
                  );
                },
                itemCount: 10,
              ),
            ),
          )
        ],
      )),
    );
  }
}
