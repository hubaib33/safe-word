import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/routes/app_route_name.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/main.dart';
import 'package:share_plus/share_plus.dart';

class GenerateInviteLinkScreen extends StatefulWidget {
  const GenerateInviteLinkScreen({super.key});

  @override
  State<GenerateInviteLinkScreen> createState() =>
      _GenerateInviteLinkScreenState();
}

class _GenerateInviteLinkScreenState extends State<GenerateInviteLinkScreen> {
  final bool isFromCreateCircle = Get.arguments?["isFromCreateCircle"] ?? false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      appBar: isFromCreateCircle
          ? AppBar(
              backgroundColor: Colors.transparent,
              leading: GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Container(
                  margin: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: DynamicColors.whiteColor,
                  ),
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: DynamicColors.blackColor,
                  ),
                ),
              ),
            )
          : null,
      body: SafeArea(
          child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isFromCreateCircle)
              const Padding(
                padding: EdgeInsets.only(left: 10),
                child: ContainerHeader(title: "Generate Invite Link"),
              ),
            10.verticalSpace,
            Padding(
              padding: const EdgeInsets.only(
                  left: 10.0, top: 10.0, right: 10.0, bottom: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (isFromCreateCircle)
                    Center(
                      child: Text(
                        "Generate Invite Link",
                        style: outrequeMediumStyle(
                          fontSize: 19.sp,
                          fontWeight: FontWeight.w500,
                          color: DynamicColors.whiteColor,
                        ),
                      ),
                    ),
                  if (isFromCreateCircle) 20.verticalSpace,
                  Text(
                    "Added Members",
                    style: outrequeMediumStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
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
                      Get.offAllNamed(Routes.entryPointScreen);
                    },
                    btnColor: DynamicColors.greenColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      )),
    );
  }
}
