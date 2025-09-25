import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/services/session_controller/session_controller.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/main.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late AuthController authController;
  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<AuthController>()) {
      authController = Get.find<AuthController>();
    } else {
      authController = Get.put(AuthController());
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return Scaffold(
        backgroundColor: DynamicColors.primaryColor,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.toNamed(Routes.editProfileScreen);
                    },
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        width: 80.w,
                        height: 30.h,
                        decoration: BoxDecoration(
                          color: DynamicColors.greenColor,
                          borderRadius: BorderRadius.circular(50.r),
                        ),
                        child: Center(
                          child: Text(
                            "Edit",
                            style: outrequeMediumStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: DynamicColors.darkGreenColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  CircleAvatar(
                    radius: 70.r,
                    backgroundColor: DynamicColors.lightWhiteColor,
                    backgroundImage: SessionController()
                                .userModel
                                .userDetail
                                ?.profileImage !=
                            null
                        ? NetworkImage(
                            "https://safe-word.gologonow.tech/${SessionController().userModel.userDetail!.profileImage!}")
                        : NetworkImage(dummyProfile) as ImageProvider,
                  ),
                  15.h.verticalSpace,
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15.0, vertical: 12.0),
                    decoration: BoxDecoration(
                      color: DynamicColors.whiteColor,
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                    child: Text(
                      SessionController()
                              .userModel
                              .userDetail
                              ?.fullName!
                              .capitalize ??
                          "Mark Anderson",
                      style: outrequeBoldStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: DynamicColors.primaryColor,
                      ),
                    ),
                  ),
                  25.h.verticalSpace,
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15.0, vertical: 15.0),
                    decoration: BoxDecoration(
                      color: DynamicColors.whiteColor,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Personal Information",
                          style: outrequeBoldStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            color: DynamicColors.blackColor,
                          ),
                        ),
                        10.h.verticalSpace,
                        RowWidget(
                            title: "Email",
                            title2: SessionController()
                                    .userModel
                                    .userDetail
                                    ?.email ??
                                "infomark@gmail.com",
                            isAlignleft: true),
                        10.h.verticalSpace,
                        RowWidget(
                          title: "Phone Number",
                          title2: SessionController()
                                  .userModel
                                  .userDetail
                                  ?.phoneNumber ??
                              "+91 (555) 555-1234",
                          isAlignleft: true,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
