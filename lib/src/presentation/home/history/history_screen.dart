import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/enums/enums.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late final AuthController authController;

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
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: GetBuilder<AuthController>(builder: (controller) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            if (!didPop) {
              Get.back();
              controller.setHistoryEnum = HistoryEnum.currentRequest;
            }
          },
          child: SafeArea(
              child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 10.w),
                child: ContainerHeader(
                  title: "History",
                  onBack: () {
                    Get.back();
                    controller.setHistoryEnum = HistoryEnum.currentRequest;
                  },
                ),
              ),
              10.verticalSpace,
              Padding(
                padding:
                    const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 10),
                child: Column(
                  children: [
                    SizedBox(
                      width: 316.w,
                      child: Center(
                        child: Text(
                          "View your past activities, alerts, and check-ins.",
                          style: outrequeMediumStyle(
                            fontSize: 19.sp,
                            fontWeight: FontWeight.w500,
                            color: DynamicColors.whiteColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    15.h.verticalSpace,
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                              onPressed: () {
                                controller.setHistoryEnum =
                                    HistoryEnum.currentRequest;
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: controller.isCurrentHistory
                                    ? DynamicColors.greenColor
                                    : DynamicColors.whiteColor,
                                padding: EdgeInsets.symmetric(
                                    vertical: 12.h, horizontal: 1.w),
                                minimumSize: Size(double.infinity, 30.h),
                              ),
                              child: Text(
                                "Current Requests",
                                style: outrequeMediumStyle(
                                  fontSize: 16.sp,
                                  color: DynamicColors.darkGreenColor,
                                  fontWeight: FontWeight.w500,
                                ),
                                overflow: TextOverflow.ellipsis,
                              )),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: ElevatedButton(
                              onPressed: () {
                                controller.setHistoryEnum =
                                    HistoryEnum.completeRequest;
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: !controller.isCurrentHistory
                                    ? DynamicColors.greenColor
                                    : DynamicColors.whiteColor,
                                padding: EdgeInsets.symmetric(
                                    vertical: 12.h, horizontal: 1.w),
                                minimumSize: Size(double.infinity, 30.h),
                              ),
                              child: Text(
                                "Completed Requests",
                                style: outrequeMediumStyle(
                                  fontSize: 16.sp,
                                  color: DynamicColors.darkGreenColor,
                                  fontWeight: FontWeight.w500,
                                ),
                                overflow: TextOverflow.ellipsis,
                              )),
                        ),
                      ],
                    ),
                    10.h.verticalSpace,
                  ],
                ),
              ),
              if (controller.isCurrentHistory)
                // Todo Current Request
                Expanded(
                    child: Padding(
                  padding: const EdgeInsets.only(
                      left: 20.0, right: 20.0, bottom: 10),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) => const HistoryWidget(),
                    itemCount: 1,
                  ),
                )),
              // Todo Complete Request
              if (!controller.isCurrentHistory)
                Expanded(
                    child: Padding(
                  padding: const EdgeInsets.only(
                      left: 20.0, right: 20.0, bottom: 10),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) => const HistoryWidget(
                      showAdditionMessage: true,
                    ),
                    itemCount: 1,
                  ),
                ))
            ],
          )),
        );
      }),
    );
  }
}

class HistoryWidget extends StatelessWidget {
  const HistoryWidget({
    super.key,
    this.showAdditionMessage = false,
  });
  final bool showAdditionMessage;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8.0),
          margin: EdgeInsets.only(bottom: 10.h),
          decoration: BoxDecoration(
            color: DynamicColors.whiteColor,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Ongoing Check-in"
                   ,
                style: outrequeMediumStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              10.h.verticalSpace,
              Divider(
                height: 0.1,
                color: Colors.grey.withOpacity(.80),
              ),
              10.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Started on",
                    style: outrequeMediumStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    "3:33 PM",
                    style: outrequeBoldStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                      color: DynamicColors.primaryColor,
                    ),
                  ),
                ],
              ),
              10.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Location",
                    style: outrequeMediumStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    "Location here",
                    style: outrequeBoldStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                      color: DynamicColors.primaryColor,
                    ),
                  ),
                ],
              ),
              10.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Status",
                    style: outrequeMediumStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    "Pending Confirmation",
                    style: outrequeBoldStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                      color: DynamicColors.primaryColor,
                    ),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.center,
                child: AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  child: showAdditionMessage
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            10.h.verticalSpace,
                            Divider(
                              height: 0.1,
                              color: Colors.grey.withOpacity(.80),
                            ),
                            10.h.verticalSpace,
                            Text(
                              "Additional message",
                              style: outrequeBoldStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                                color: Colors.black,
                              ),
                            ),
                            10.h.verticalSpace,
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0, vertical: 12.0),
                              decoration: BoxDecoration(
                                  color: DynamicColors.newWhiteColor,
                                  borderRadius: BorderRadius.circular(
                                    16.r,
                                  )),
                              child: Text(
                                "is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the Lorem Ipsum has been the",
                                style: outrequeRegularStyle(
                                  fontSize: 14.sp,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            )
                          ],
                        )
                      : const SizedBox(),
                ),
              ),
            ],
          ),
        ),
        10.h.verticalSpace,
        Container(
          padding: const EdgeInsets.all(8.0),
          margin: EdgeInsets.only(bottom: 10.h),
          decoration: BoxDecoration(
            color: DynamicColors.whiteColor,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Active SOS Alert",
                style: outrequeMediumStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              10.h.verticalSpace,
              Divider(
                height: 0.1,
                color: Colors.grey.withOpacity(.80),
              ),
              10.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Started on",
                    style: outrequeMediumStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    "3:33 PM",
                    style: outrequeBoldStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                      color: DynamicColors.primaryColor,
                    ),
                  ),
                ],
              ),
              10.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Location",
                    style: outrequeMediumStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    "Location here",
                    style: outrequeBoldStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                      color: DynamicColors.primaryColor,
                    ),
                  ),
                ],
              ),
              10.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Status",
                    style: outrequeMediumStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    "Pending Confirmation",
                    style: outrequeBoldStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                      color: DynamicColors.primaryColor,
                    ),
                  ),
                ],
              ),
              10.h.verticalSpace,
            ],
          ),
        ),
      ],
    );
  }
}
