import 'package:background_location_tracker/background_location_tracker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safe_word/core/enums/enums.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/services/session_controller/session_controller.dart';
import 'package:safe_word/core/singleton/singleton.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/core/utils/utils.dart';

class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 15.w),
              child: Row(
                children: [
                  IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.black,
                      )),
                  Text(
                    "Setting",
                    style: outrequeMediumStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 26.sp,
                        color: DynamicColors.blackColor),
                  )
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 20.w),
              child: Column(
                children: [
                  Divider(
                    color: DynamicColors.lightWhiteColor,
                    thickness: 2,
                  ),
                  ListTile(
                    onTap: () {
                      Get.back();
                      Get.toNamed(Routes.circleManagementScreen);
                    },
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      "Circle Management",
                      style: outrequeMediumStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: DynamicColors.blackColor,
                      ),
                    ),
                  ),
                  ListTile(
                    onTap: () {
                      Get.back();
                      Get.toNamed(Routes.checkInManagement);
                    },
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      "Check-in management",
                      style: outrequeMediumStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: DynamicColors.blackColor,
                      ),
                    ),
                  ),
                  ListTile(
                    onTap: () {
                      Get.back();
                      Get.toNamed(Routes.emergencyContactScreen);
                    },
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      "Emergency Contact",
                      style: outrequeMediumStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: DynamicColors.blackColor,
                      ),
                    ),
                  ),
                  ListTile(
                    onTap: () {
                      Get.back();
                      Get.toNamed(Routes.historyScreen);
                    },
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      "History",
                      style: outrequeMediumStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: DynamicColors.blackColor,
                      ),
                    ),
                  ),
                  ListTile(
                    onTap: () {
                      Get.back();
                      Get.toNamed(Routes.subscriptionScreen);
                    },
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      "Subscription",
                      style: outrequeMediumStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: DynamicColors.blackColor,
                      ),
                    ),
                  ),
                  ListTile(
                    onTap: () {
                      Get.back();
                      Get.toNamed(Routes.privacyScreen);
                    },
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      "Privacy Policy",
                      style: outrequeMediumStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: DynamicColors.blackColor,
                      ),
                    ),
                  ),
                  ListTile(
                    onTap: () {
                      Get.back();
                      Get.toNamed(Routes.termsAndCondtionScreen);
                    },
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      "Terms & Conditions",
                      style: outrequeMediumStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: DynamicColors.blackColor,
                      ),
                    ),
                  ),
                  ListTile(
                    onTap: () {
                      if (UserSingleton().isUser) {
                        UserSingleton().setUserRole = UserRole.invitation;
                      } else {
                        UserSingleton().setUserRole = UserRole.user;
                      }
                      Get.back();
                      Get.toNamed(Routes.splashScreen);
                    },
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      "Switch Role to ${UserSingleton().isUser ? "Invitation" : "User"}",
                      style: outrequeMediumStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: DynamicColors.blackColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Padding(
              padding: EdgeInsets.only(left: 20.w),
              child: ListTile(
                onTap: () {
                  Utils.onWillPop(
                      context: context,
                      title: Text(
                        "Delete Account",
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      content: Text(
                        "Are You Sure You Want To Delete?",
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium!
                            .copyWith(color: Colors.black),
                      ),
                      actions: [
                        TextButton(
                          style: TextButton.styleFrom(
                              backgroundColor: Colors.red,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4))),
                          child: const Text(
                            "Yes",
                            style: TextStyle(color: Colors.white),
                          ),
                          onPressed: () {
                            UserSingleton().setUserRole = UserRole.user;
                            stopTracking();
                            Get.offAllNamed(Routes.splashScreen);
                          },
                        ),
                        TextButton(
                          style: TextButton.styleFrom(
                              backgroundColor: DynamicColors.primaryColor,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4))),
                          child: const Text(
                            "No",
                            style: TextStyle(color: Colors.white),
                          ),
                          onPressed: () {
                            Get.back();
                          },
                        ),
                      ]);
                },
                contentPadding: EdgeInsets.zero,
                title: Text(
                  "Delete Account",
                  style: outrequeMediumStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: DynamicColors.redColor,
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 20.w),
              child: ListTile(
                onTap: () async {
                  await SessionController().removeUserPreference();
                  stopTracking();
                  Get.offAllNamed(Routes.splashScreen);
                },
                contentPadding: EdgeInsets.zero,
                title: Text(
                  "Logout",
                  style: outrequeMediumStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: DynamicColors.blackColor,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void stopTracking() async {
    await BackgroundLocationTrackerManager.stopTracking();
  }
}
