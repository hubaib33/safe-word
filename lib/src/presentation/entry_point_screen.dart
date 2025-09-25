import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/convex_nothed_ractangle.dart';
import 'package:safe_word/core/enums/enums.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/singleton/singleton.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/src/presentation/home/drawer/drawer_screen.dart';
import 'package:safe_word/src/presentation/home/profile/profile_screen.dart';
import 'package:permission_handler/permission_handler.dart';

class EntryPointScreen extends StatefulWidget {
  const EntryPointScreen({super.key});

  @override
  State<EntryPointScreen> createState() => _EntryPointScreenState();
}

class _EntryPointScreenState extends State<EntryPointScreen> {
  late AuthController _authController;
  @override
  void initState() {
    super.initState();
    UserSingleton().setToken = "asa";
    if (Get.isRegistered<AuthController>()) {
      _authController = Get.find<AuthController>();
    } else {
      _authController = Get.put(AuthController());
    }
    _authController.getCurrentLcoation();
    // for background location tracking
    checkPermissionForAlwaysAllow();
  }

  checkPermissionForAlwaysAllow() async {
    var status = await Permission.locationAlways.status;
    if (!status.isGranted) {
      var status = await Permission.locationAlways.request();
      if (status.isGranted) {
        _getTrackingStatus();
        startTracking();
      }
    } else {
      _getTrackingStatus();
      startTracking();
    }
  }

  Future<void> _getTrackingStatus() async {
    // await BackgroundLocationTrackerManager.isTracking();
    // setState(() {});
  }

  void startTracking() async {
    // await BackgroundLocationTrackerManager.startTracking();
  }

  // Function to return the correct page based on the selected tab
  Widget getSelectedPage(EntryPointEnum entryPointEnum) {
    switch (entryPointEnum) {
      case EntryPointEnum.home:
        return const HomeScreen();

      case EntryPointEnum.profile:
        return const ProfileScreen(); // Replace with actual ProfileScreen if available
      default:
        return const HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return Scaffold(
        key: Get.find<AuthController>().scaffoldKey,
        drawer: const DrawerScreen(),
        backgroundColor: DynamicColors.whiteColor,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        body: getSelectedPage(controller.getEntryPointEnum),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(boxShadow: [
            BoxShadow(
              color: Colors.black26,
              spreadRadius: 0.7,
              blurRadius: 8,
            ),
          ]),
          child: BottomAppBar(
            elevation: 10.0,
            shadowColor: Colors.black26,
            height: Platform.isAndroid ? (kToolbarHeight + 12) : null,
            color: DynamicColors.whiteColor,
            notchMargin: 10.0.h,
            shape: const ConvexNotchedRectangle(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    controller.setEntryPointEnum(EntryPointEnum.home);
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        ImageString.homeImage,
                        height: 24.h,
                        color:
                            controller.getEntryPointEnum == EntryPointEnum.home
                                ? DynamicColors.primaryColor
                                : const Color(0xff9DB2CE),
                      ),
                      SizedBox(
                        height: 5.h,
                      ),
                      Text(
                        "Home",
                        style:
                            controller.getEntryPointEnum == EntryPointEnum.home
                                ? outrequeBoldStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w700,
                                    color: DynamicColors.primaryColor)
                                : outrequeRegularStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w400,
                                    color: const Color(0xff9DB2CE)),
                      )
                    ],
                  ),
                ),
                GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    controller.setEntryPointEnum(EntryPointEnum.profile);
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(ImageString.personImage,
                          width: 24.h,
                          color: controller.getEntryPointEnum ==
                                  EntryPointEnum.profile
                              ? DynamicColors.primaryColor
                              : const Color(0xff9DB2CE)),
                      SizedBox(
                        height: 5.h,
                      ),
                      Text(
                        "Profile",
                        style: controller.getEntryPointEnum ==
                                EntryPointEnum.profile
                            ? outrequeBoldStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w700,
                                color: DynamicColors.primaryColor)
                            : outrequeRegularStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: const Color(0xff9DB2CE)),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
            elevation: 10.0,
            shape: const CircleBorder(),
            onPressed: () {
              controller.setEntryPointEnum(EntryPointEnum.home);
              Get.toNamed(Routes.sosAlertScreen);
            },
            child: SvgPicture.asset(ImageString.sosImage)),
      );
    });
  }
}
