import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/draggable_curved.dart';
import 'package:safe_word/core/enums/enums.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/main.dart';

class DraggableWidget extends StatefulWidget {
  const DraggableWidget({
    super.key,
    required this.controller,
  });

  final AuthController controller;
  @override
  State<DraggableWidget> createState() => _DraggableWidgetState();
}

class _DraggableWidgetState extends State<DraggableWidget> {
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, result) {
          if (controller.isProfile == true) {
            controller.setIsProfile = false;
          }
        },
        child: DraggableScrollableSheet(
          expand: true,
          initialChildSize: controller.isProfile ? 0.9 : 0.29,
          minChildSize: controller.isProfile ? 0.9 : 0.29,
          maxChildSize: 0.9,
          controller: controller.draggableScrollableController,
          builder: (context, scrollController) {
            return GestureDetector(
              onTap: () {
                if (controller.isProfile == true) {
                  controller.setIsProfile = false;
                }
              },
              onVerticalDragUpdate: (details) {
                // double newSize = controller.draggableScrollableController.size -
                //     details.primaryDelta! / 500;
                // newSize = newSize.clamp(0.29, 0.9);
                // controller.draggableScrollableController.jumpTo(newSize);
              },
              child: Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color:
                          Colors.black.withOpacity(0.2), // Light black shadow
                      blurRadius: 12, // Soft blur
                      spreadRadius: 4, // Slight spread
                      offset: const Offset(0, 4), // Shadow below the container
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    ClipPath(
                      clipper: ClipBehavior(),
                      child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.vertical(top: Radius.circular(40)),
                          ),
                          child: SafeArea(
                            child: controller.isProfile == true
                                ? Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 15.w),
                                    child: ListView(
                                      controller: scrollController,
                                      children: [
                                        10.h.verticalSpace,
                                        Row(
                                          children: [
                                            CircleAvatar(
                                              radius: 30.r,
                                              backgroundColor:
                                                  DynamicColors.primaryColor,
                                              backgroundImage:
                                                  NetworkImage(dummyProfile),
                                            ),
                                            10.w.horizontalSpace,
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "Sara ",
                                                  style: outrequeBoldStyle(
                                                    fontSize: 18.sp,
                                                    fontWeight: FontWeight.w700,
                                                    color: DynamicColors
                                                        .blackColor,
                                                  ),
                                                ),
                                                Text(
                                                  "Near B 420 ",
                                                  style: outrequeRegularStyle(
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                    color: DynamicColors
                                                        .blackColor,
                                                  ),
                                                ),
                                                Text(
                                                  "Since 8:47 pm yesterday ",
                                                  style: outrequeRegularStyle(
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w400,
                                                    color: DynamicColors
                                                        .blackColor,
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        ),
                                        5.h.verticalSpace,
                                        Divider(
                                          color: Colors.black.withOpacity(0.30),
                                        ),
                                        10.h.verticalSpace,
                                        Text(
                                          "Recent Activity",
                                          style: outrequeBoldStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w700,
                                            color: DynamicColors.blackColor,
                                          ),
                                        ),
                                        10.h.verticalSpace,
                                        ...List.generate(4, (index) {
                                          return Container(
                                            margin:
                                                EdgeInsets.only(bottom: 10.h),
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 15.0,
                                                vertical: 10.h),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(50.r),
                                              color: (index == 1 || index == 3)
                                                  ? DynamicColors.primaryColor
                                                      .withOpacity(.10)
                                                  : DynamicColors.redColor
                                                      .withOpacity(.10),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  (index == 1 || index == 3)
                                                      ? "Check-ins"
                                                      : "Alerts",
                                                  style: outrequeBoldStyle(
                                                    fontSize: 18.sp,
                                                    fontWeight: FontWeight.w700,
                                                    color: (index == 1 ||
                                                            index == 3)
                                                        ? DynamicColors
                                                            .primaryColor
                                                        : DynamicColors
                                                            .redColor,
                                                  ),
                                                ),
                                                10.h.verticalSpace,
                                                Text(
                                                  (index == 1 || index == 3)
                                                      ? "Sara checked in at Home - 9:15 AM"
                                                      : "sara sent an SOS Alert - 09:15 AM",
                                                  style: outrequeLightStyle(
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w300,
                                                    color: DynamicColors
                                                        .blackColor,
                                                  ),
                                                )
                                              ],
                                            ),
                                          );
                                        })
                                      ],
                                    ),
                                  )
                                : Column(
                                    children: [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15.h),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: GestureDetector(
                                                onTap: () {
                                                  controller.setDraggableMode =
                                                      DraggableMode
                                                          .recentActivity;
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets.all(
                                                      12.0),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            100.r),
                                                    color: controller
                                                            .isRecentActivity
                                                        ? DynamicColors
                                                            .primaryColor
                                                        : DynamicColors
                                                            .primaryColor
                                                            .withOpacity(.20),
                                                  ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceAround,
                                                    children: [
                                                      SvgPicture.asset(
                                                        ImageString
                                                            .recentHistoryImage,
                                                        color: controller
                                                                .isRecentActivity
                                                            ? DynamicColors
                                                                .whiteColor
                                                            : DynamicColors
                                                                .primaryColor,
                                                      ),
                                                      5.w.horizontalSpace,
                                                      Expanded(
                                                        child: Text(
                                                          "Recent Activity",
                                                          style:
                                                              outrequeBoldStyle(
                                                            fontSize: 14.sp,
                                                            color: controller
                                                                    .isRecentActivity
                                                                ? DynamicColors
                                                                    .whiteColor
                                                                : DynamicColors
                                                                    .primaryColor,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                          ),
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            10.w.horizontalSpace,
                                            Expanded(
                                              child: GestureDetector(
                                                onTap: () {
                                                  controller.setDraggableMode =
                                                      DraggableMode
                                                          .emergencyMode;
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets.all(
                                                      12.0),
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              100.r),
                                                      color: !controller
                                                              .isRecentActivity
                                                          ? DynamicColors
                                                              .primaryColor
                                                          : DynamicColors
                                                              .primaryColor
                                                              .withOpacity(
                                                                  .20)),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceAround,
                                                    children: [
                                                      SvgPicture.asset(
                                                        ImageString
                                                            .notificationPlusImage,
                                                        color: !controller
                                                                .isRecentActivity
                                                            ? DynamicColors
                                                                .whiteColor
                                                            : DynamicColors
                                                                .primaryColor,
                                                      ),
                                                      5.w.horizontalSpace,
                                                      Expanded(
                                                        child: Text(
                                                          "Emergency Mode",
                                                          style:
                                                              outrequeMediumStyle(
                                                            fontSize: 14.sp,
                                                            color: !controller.isRecentActivity
                                                                ? DynamicColors
                                                                    .whiteColor
                                                                : DynamicColors
                                                                    .blackColor,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      10.h.verticalSpace,
                                      Visibility(
                                        visible: controller.isRecentActivity,
                                        child: Expanded(
                                          child: ListView.builder(
                                            padding: const EdgeInsets.only(
                                                bottom: kToolbarHeight),
                                            shrinkWrap: true,
                                            controller: scrollController,
                                            itemBuilder: (context, index) {
                                              return Container(
                                                height: 80.h,
                                                margin: EdgeInsets.symmetric(
                                                    horizontal: 10.0,
                                                    vertical: index == (10)
                                                        ? kToolbarHeight
                                                        : 10),
                                                padding:
                                                    const EdgeInsets.all(10),
                                                decoration: BoxDecoration(
                                                  color: DynamicColors
                                                      .primaryColor
                                                      .withOpacity(.10),
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          100.r),
                                                ),
                                                child: Row(
                                                  children: [
                                                    CircleAvatar(
                                                      radius: 30.r,
                                                      backgroundColor:
                                                          DynamicColors
                                                              .newWhiteColor,
                                                      backgroundImage:
                                                          NetworkImage(
                                                              dummyProfile),
                                                    ),
                                                    10.w.horizontalSpace,
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            "Sara ",
                                                            style:
                                                                outrequeBoldStyle(
                                                              fontSize: 16.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                              color: DynamicColors
                                                                  .blackColor,
                                                            ),
                                                          ),
                                                          RichText(
                                                              text: TextSpan(
                                                                  children: [
                                                                TextSpan(
                                                                    text:
                                                                        "Check-ins ",
                                                                    style:
                                                                        outrequeBoldStyle(
                                                                      fontSize:
                                                                          14.sp,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w400,
                                                                      color: DynamicColors
                                                                          .primaryColor,
                                                                    )),
                                                                TextSpan(
                                                                  text:
                                                                      "John checked in at Home - 9:15 AM",
                                                                  style:
                                                                      outrequeLightStyle(
                                                                    fontSize:
                                                                        14.sp,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w300,
                                                                    color: DynamicColors
                                                                        .blackColor,
                                                                  ),
                                                                ),
                                                              ]))
                                                        ],
                                                      ),
                                                    )
                                                  ],
                                                ),
                                              );
                                            },
                                            itemCount: 10,
                                          ),
                                        ),
                                      ),
                                      Visibility(
                                          visible: !controller.isRecentActivity,
                                          child: Expanded(
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 15),
                                              child: ListView(
                                                padding: const EdgeInsets.only(
                                                    bottom: kToolbarHeight),
                                                controller: scrollController,
                                                children: [
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 15),
                                                    height: 66.h,
                                                    decoration: BoxDecoration(
                                                      color: DynamicColors
                                                          .greenColor,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              50.r),
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      child: Text(
                                                        "Notify your Circle and access\ncrisis-specific tools.",
                                                        style:
                                                            outrequeBoldStyle(
                                                          fontSize: 18.sp,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color: DynamicColors
                                                              .darkGreenColor,
                                                        ),
                                                        maxLines: 2,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                      ),
                                                    ),
                                                  ),
                                                  10.h.verticalSpace,
                                                  10.h.verticalSpace,
                                                  ...controller
                                                      .getNaturalDisaster
                                                      .asMap()
                                                      .entries
                                                      .map((datas) {
                                                    int index = datas.key;
                                                    var data = datas.value;
                                                    return Container(
                                                      margin:
                                                          const EdgeInsets.only(
                                                              bottom: 5),
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 15),
                                                      decoration: BoxDecoration(
                                                        color: DynamicColors
                                                            .primaryColor
                                                            .withOpacity(.10),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(22.r),
                                                      ),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Text(
                                                            data.title ??
                                                                "Active Shooter",
                                                            style:
                                                                outrequeMediumStyle(
                                                              fontSize: 14.sp,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                          ),
                                                          Transform.scale(
                                                            scale: 0.8,
                                                            child: Switch(
                                                              // padding:
                                                              //     EdgeInsets.zero,
                                                              value: controller
                                                                      .getNaturalDisasterBool[
                                                                  index],
                                                              onChanged:
                                                                  (value) {
                                                                // Reset all toggles to false
                                                                controller
                                                                        .getNaturalDisasterBool =
                                                                    List.filled(
                                                                        controller
                                                                            .getNaturalDisasterBool
                                                                            .length,
                                                                        false);
                                                                // Set the current index to the new value
                                                                controller.getNaturalDisasterBool[
                                                                        index] =
                                                                    value;
                                                                // Ensure selectedDesaster is null when toggled OFF
                                                                if (!value) {
                                                                  controller
                                                                          .selectedDesaster =
                                                                      null;
                                                                } else {
                                                                  controller
                                                                          .selectedDesaster =
                                                                      controller
                                                                              .getNaturalDisaster[
                                                                          index];
                                                                }

                                                                controller
                                                                    .update();
                                                              },
                                                              inactiveTrackColor:
                                                                  const Color(
                                                                          0xff787880)
                                                                      .withOpacity(
                                                                          .16),
                                                              inactiveThumbColor:
                                                                  DynamicColors
                                                                      .whiteColor,
                                                              trackOutlineColor:
                                                                  const WidgetStatePropertyAll(
                                                                      Colors
                                                                          .transparent),
                                                              activeColor:
                                                                  DynamicColors
                                                                      .whiteColor,
                                                              activeTrackColor:
                                                                  DynamicColors
                                                                      .greenColor,
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                    );
                                                  })
                                                ],
                                              ),
                                            ),
                                          )),
                                    ],
                                  ),
                          )),
                    ),
                    Container(
                      height: 5.h,
                      width: 80,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.0.r),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }
}
