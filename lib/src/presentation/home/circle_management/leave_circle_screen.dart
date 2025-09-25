import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/dialog.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/core/utils/utils.dart';
import 'package:safe_word/main.dart';

class LeaveCircleScreen extends StatefulWidget {
  const LeaveCircleScreen({super.key});

  @override
  State<LeaveCircleScreen> createState() => _LeaveCircleScreenState();
}

class _LeaveCircleScreenState extends State<LeaveCircleScreen> {
  late final AuthController authController;

  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<AuthController>()) {
      authController = Get.find<AuthController>();
    } else {
      authController = Get.put(AuthController());
    }
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await authController.getCircle(getCircleRepository: getIt());
    });
  }

  List<String> leaveCircleList = [
    "Family circle",
    "Office circle",
    "Friends circle"
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return ModalProgressHUD(
        inAsyncCall: controller.leaveCircleLoading,
        progressIndicator: Utils.showCircularProgressIndicator(),
        child: Scaffold(
          backgroundColor: DynamicColors.primaryColor,
          body: SafeArea(
              child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 10.w),
                  child: const ContainerHeader(title: "Leave Circle"),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 20.0, top: 10.0, right: 20.0, bottom: 10),
                  child: Column(
                    children: controller.circleModelList.map((data) {
                      return Container(
                        margin: EdgeInsets.only(bottom: 15.h),
                        child: Row(
                          children: [
                            Text(
                              data.name!,
                              style: outrequeBoldStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w700,
                                color: DynamicColors.whiteColor,
                              ),
                            ),
                            const Spacer(),
                            GestureDetector(
                              onTap: () {
                                leaveCircleDialog(
                                  () {
                                    controller.leaveCircleApi(
                                        homeApiRepository: getIt(),
                                        circleId: data.id!);
                                  },
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20.0.w, vertical: 8.0),
                                decoration: BoxDecoration(
                                  color: DynamicColors.redColor,
                                  borderRadius: BorderRadius.circular(50.r),
                                ),
                                child: Center(
                                  child: Text(
                                    "Leave",
                                    style: outrequeMediumStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w500,
                                      color: DynamicColors.whiteColor,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                )
              ],
            ),
          )),
        ),
      );
    });
  }
}
