import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/main.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/components/custom_button.dart';
import '../../../../core/routes/routes.dart';
import '../../../../core/utils/styles.dart';

class AddCircleMemberGenerateLinkScreen extends StatelessWidget {
  const AddCircleMemberGenerateLinkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
          child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 10),
              child: ContainerHeader(title: "Add Circle Member"),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "Generate Invite Link",
                      style: outrequeMediumStyle(
                        fontSize: 19.sp,
                        fontWeight: FontWeight.w500,
                        color: DynamicColors.whiteColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  20.verticalSpace,
                  Text(
                    "Added Members",
                    style: outrequeMediumStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 26.sp,
                      color: DynamicColors.whiteColor,
                    ),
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
                    );
                  }),
                  10.verticalSpace,
                  const TextFormFieldComponent(
                    hintText: "git clone https://git.drupalcode.org/project/",
                  ),
                  10.verticalSpace,
                  CustomButton(
                    title: "Copy Link",
                    onPressed: () {
                      Share.shareUri(
                          Uri.parse("https://git.drupalcode.org/project/"));
                    },
                    showIcon: true,
                  ),
                  10.verticalSpace,
                  CustomButton(
                    title: "Go Home",
                    onPressed: () {
                      Get.offNamed(Routes.entryPointScreen);
                    },
                    btnColor: DynamicColors.greenColor,
                  ),
                ],
              ),
            )
          ],
        ),
      )),
    );
  }
}
