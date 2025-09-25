import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/core/utils/utils.dart';
import 'package:safe_word/main.dart';

class CheckInManagementScreen extends StatefulWidget {
  const CheckInManagementScreen({super.key});

  @override
  State<CheckInManagementScreen> createState() =>
      _CheckInManagementScreenState();
}

class _CheckInManagementScreenState extends State<CheckInManagementScreen> {
  late AuthController authController;

  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<AuthController>()) {
      authController = Get.find<AuthController>();
    } else {
      authController = Get.put(AuthController());
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      authController.getCheckInManagement(homeApiRepository: getIt());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: PreferredSize(
        preferredSize: const Size(double.infinity, kTextTabBarHeight + 10),
        child: Padding(
          padding: EdgeInsets.only(
              left: 10.w, top: MediaQuery.viewPaddingOf(context).top),
          child: const ContainerHeader(title: "Check-in management"),
        ),
      ),
      backgroundColor: DynamicColors.primaryColor,
      floatingActionButton: Material(
        elevation: 5.0,
        borderRadius: BorderRadius.circular(20.0),
        color: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.0),
            color: DynamicColors.greenColor,
          ),
          child: Material(
            borderRadius: BorderRadius.circular(20.0),
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20.0),
              onTap: () {
                Get.toNamed(Routes.setupAutoCheckScreen);
              },
              child: Container(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  "Set Up Auto Check-ins",
                  style: outrequeMediumStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16.sp,
                    color: DynamicColors.blackColor,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      body: GetBuilder<AuthController>(builder: (controller) {
        return ModalProgressHUD(
          inAsyncCall: controller.isCheckInLoading ||
              controller.isCheckInDeleteLoading ||
              controller.isAutoCheckInLoading,
          progressIndicator: Utils.showCircularProgressIndicator(),
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification.metrics.pixels ==
                  notification.metrics.maxScrollExtent) {
                if (controller.getNewCheckIn == false) {
                  controller.setNewCheckInLoading = true;
                  if (controller.checkInManagementModel!.data!.links!.next !=
                      null) {
                    String? link =
                        controller.checkInManagementModel!.data!.links!.next;
                    controller.getCheckInManagement(
                        homeApiRepository: getIt(), fullUrl: link);
                    return true;
                  }
                }

                return false;
              }
              return false;
            },
            child: SingleChildScrollView(
              child: SafeArea(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                        left: 20.0.w, top: 10.0, right: 20.0, bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 10.h,
                        ),
                        Center(
                          child: Text(
                            "Manage Auto Check-in Locations",
                            style: outrequeMediumStyle(
                              fontSize: 19.sp,
                              fontWeight: FontWeight.w500,
                              color: DynamicColors.greenColor,
                            ),
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                        10.h.verticalSpace,
                        Center(
                          child: SizedBox(
                            width: 299.w,
                            child: Text(
                              "Define locations to automatically check in when you arrive.",
                              style: outrequeMediumStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color:
                                    DynamicColors.whiteColor.withOpacity(.80),
                              ),
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2,
                            ),
                          ),
                        ),
                        21.h.verticalSpace,
                        Text(
                          "Your Auto Check-in Locations",
                          style: outrequeBoldStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w700,
                            color: DynamicColors.whiteColor,
                          ),
                        ),
                        21.h.verticalSpace,
                        (controller.checkInManagementModel == null ||
                                controller.checkInManagementModel!.data ==
                                    null ||
                                controller.checkInManagementModel!.data!
                                    .results!.isEmpty)
                            ? const Center(
                                child: Text("No Data Found!"),
                              )
                            : ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  final data = controller
                                      .checkInManagementModel!
                                      .data!
                                      .results![index];
                                  return Container(
                                    margin: EdgeInsets.only(bottom: 10.h),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 12.0),
                                    decoration: BoxDecoration(
                                      color: DynamicColors.whiteColor,
                                      borderRadius: BorderRadius.circular(21.r),
                                    ),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                "Auto check-in",
                                                style: outrequeBoldStyle(
                                                  fontSize: 18.sp,
                                                  fontWeight: FontWeight.w700,
                                                  color:
                                                      DynamicColors.blackColor,
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              width: 10.w,
                                            ),
                                            Transform.scale(
                                              scale: 0.8,
                                              child: Switch(
                                                value:
                                                    data.autoCheckInRx!.value,
                                                trackOutlineColor:
                                                    const WidgetStatePropertyAll(
                                                        Colors.transparent),
                                                onChanged: (value) {
                                                  data.toggleAutoCheckIn();
                                                  controller.autoCheckInUpdate(
                                                    homeApiRepository: getIt(),
                                                    isSwitch: value,
                                                    id: data.geofencingId!,
                                                  );
                                                  controller.update();
                                                },
                                                activeTrackColor:
                                                    DynamicColors.greenColor,
                                                thumbColor:
                                                    WidgetStatePropertyAll(
                                                        DynamicColors
                                                            .whiteColor),
                                              ),
                                            )
                                          ],
                                        ),
                                        Divider(
                                          height: 0,
                                          color: Colors.grey.withOpacity(.33),
                                        ),
                                        10.h.verticalSpace,
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                "Location Name",
                                                style: outrequeRegularStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color:
                                                      DynamicColors.blackColor,
                                                ),
                                              ),
                                            ),
                                            Flexible(
                                              child: Text(
                                                data.geofencing!.title ?? "",
                                                style: outrequeRegularStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w700,
                                                  color: DynamicColors
                                                      .primaryColor,
                                                ),
                                                textAlign: TextAlign.end,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                        15.h.verticalSpace,
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                "Address:",
                                                style: outrequeRegularStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color:
                                                      DynamicColors.blackColor,
                                                ),
                                              ),
                                            ),
                                            Flexible(
                                              child: Text(
                                                data.location ?? "",
                                                style: outrequeRegularStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w700,
                                                  color: DynamicColors
                                                      .primaryColor,
                                                ),
                                                textAlign: TextAlign.end,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                        15.h.verticalSpace,
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                "Radius:",
                                                style: outrequeRegularStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w400,
                                                  color:
                                                      DynamicColors.blackColor,
                                                ),
                                              ),
                                            ),
                                            Flexible(
                                              child: Text(
                                                '${data.radius} meters',
                                                style: outrequeRegularStyle(
                                                  fontSize: 16.sp,
                                                  fontWeight: FontWeight.w700,
                                                  color: DynamicColors
                                                      .primaryColor,
                                                ),
                                                textAlign: TextAlign.end,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                        15.h.verticalSpace,
                                        Row(
                                          children: [
                                            10.w.horizontalSpace,
                                            Expanded(
                                              child: ElevatedButton(
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              DynamicColors
                                                                  .redColor),
                                                  onPressed: () {
                                                    if (data.id != null) {
                                                      controller
                                                          .deleteCheckInManagment(
                                                              homeApiRepository:
                                                                  getIt(),
                                                              geoFencingId:
                                                                  data.id!);
                                                    } else {
                                                      BotToast.showText(
                                                          text:
                                                              "The Geo-fencing Id is Null");
                                                    }
                                                  },
                                                  child: Text(
                                                    "Delete",
                                                    style: outrequeRegularStyle(
                                                      fontSize: 16.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: DynamicColors
                                                          .whiteColor,
                                                    ),
                                                  )),
                                            ),
                                            10.w.horizontalSpace,
                                            Expanded(
                                              child: ElevatedButton(
                                                  style:
                                                      ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              DynamicColors
                                                                  .greenColor),
                                                  onPressed: () {
                                                    controller
                                                        .updateGeoFencingValue(
                                                            data.geofencing
                                                                    ?.title ??
                                                                "",
                                                            data.location ?? "",
                                                            double.parse(data
                                                                .radius
                                                                .toString()),
                                                            data.id!,
                                                            data.autoCheckInRx!
                                                                .value);

                                                    Get.toNamed(Routes
                                                        .checkInMangementEditScreen);
                                                  },
                                                  child: Text(
                                                    "Edit",
                                                    style: outrequeRegularStyle(
                                                      fontSize: 16.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: DynamicColors
                                                          .darkGreenColor,
                                                    ),
                                                  )),
                                            ),
                                            10.w.horizontalSpace,
                                          ],
                                        )
                                      ],
                                    ),
                                  );
                                },
                                itemCount: controller.checkInManagementModel!
                                    .data!.results!.length,
                              ),
                      ],
                    ),
                  ),
                ],
              )),
            ),
          ),
        );
      }),
    );
  }
}
