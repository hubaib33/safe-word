import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/routes/app_route_name.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/main.dart';

import '../../../../core/components/container_header.dart';

class AddCircleMemberScreen extends StatelessWidget {
  const AddCircleMemberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      bottomNavigationBar: SafeArea(
          child: Container(
        margin: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomButton(
              title: "Generate Invite Link",
              onPressed: () {
                Get.toNamed(Routes.addCircleMemberGenerateLink);
              },
              btnColor: DynamicColors.newWhiteColor,
              showIcon: true,
            ),
            10.verticalSpace,
            CustomButton(
              title: "Add",
              onPressed: () {
                Get.back();
              },
              btnColor: DynamicColors.greenColor,
            ),
          ],
        ),
      )),
      body: SingleChildScrollView(
        child: SafeArea(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 10),
              child: ContainerHeader(title: "Add Circle Member"),
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: 20.0, top: 10.0, right: 20.0, bottom: 10),
              child: Column(
                children: [
                  Text(
                    "Invite Members",
                    style: outrequeMediumStyle(
                      fontSize: 19.sp,
                      fontWeight: FontWeight.w500,
                      color: DynamicColors.whiteColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  20.verticalSpace,
                  const TextFormFieldComponent(
                    hintText: "Enter email or phone number.",
                  ),
                  10.verticalSpace,
                  ...List.generate(2, (_) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Container(
                        width: 50.w,
                        height: 50.w,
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
                              color: DynamicColors.whiteColor,
                            ),
                          ),
                          Text(
                            "infoSara@gmail.com",
                            style: outrequeLightStyle(
                              fontWeight: FontWeight.w300,
                              fontSize: 14.sp,
                              color: DynamicColors.whiteColor,
                            ),
                          ),
                        ],
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: DynamicColors.whiteColor,
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: Icon(
                          Icons.close,
                          color: DynamicColors.darkGreenColor,
                        ),
                      ),
                    );
                  }),
                  10.verticalSpace,
                ],
              ),
            ),
          ],
        )),
      ),
    );
  }
}
