import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/routes/app_route_name.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

import '../../../../core/components/container_header.dart';
import '../../../../core/utils/image_string.dart';

class SetupAutoCheck extends StatelessWidget {
  const SetupAutoCheck({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 10.0),
            child: ContainerHeader(
              title: "Set Up Auto Check-ins",
            ),
          ),
          10.verticalSpace,
          Expanded(
            child: Padding(
              padding:
                  const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Location Name",
                    style: outrequeMediumStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 18.sp,
                      color: DynamicColors.whiteColor,
                    ),
                  ),
                  10.verticalSpace,
                  const TextFormFieldComponent(
                    hintText: "type here",
                  ),
                  10.verticalSpace,
                  TextFormFieldComponent(
                    fillColor: DynamicColors.blackColor.withOpacity(0.21),
                    borderSide: BorderSide(
                      color: DynamicColors.whiteColor,
                    ),
                    hintText: "Choose a location",
                    prefixIcon: Container(
                      height: 20.h,
                      width: 20.h,
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage(ImageString.dropImage)),
                      ),
                      child: Center(
                          child: Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: SvgPicture.asset(
                          height: 15.h,
                          width: 15.h,
                          ImageString.searchImage,
                          colorFilter: ColorFilter.mode(
                              DynamicColors.whiteColor, BlendMode.srcIn),
                        ),
                      )),
                    ),
                  ),
                  20.verticalSpace,
                  Text(
                    "Nearby Location",
                    style: outrequeMediumStyle(
                      fontWeight: FontWeight.w500,
                      color: DynamicColors.whiteColor,
                      fontSize: 16.sp,
                    ),
                  ),
                  10.verticalSpace,
                  Expanded(
                      child: ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          ListTile(
                            onTap: () {
                              Get.toNamed(Routes.setRadiusScreen);
                            },
                            splashColor: Colors.transparent,
                            minVerticalPadding: 0.0,
                            contentPadding: EdgeInsets.zero,
                            leading: Container(
                              padding: const EdgeInsets.all(12.0),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: DynamicColors.whiteColor,
                              ),
                              child:
                                  SvgPicture.asset(ImageString.locationImage),
                            ),
                            title: Text(
                              "Location name",
                              style: outrequeMediumStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16.sp,
                                  color: DynamicColors.whiteColor),
                            ),
                          ),
                          Divider(
                            height: .4,
                            color: DynamicColors.whiteColor,
                          )
                        ],
                      );
                    },
                    itemCount: 20,
                  )),
                ],
              ),
            ),
          ),
        ],
      )),
    );
  }
}
