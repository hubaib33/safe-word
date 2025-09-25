import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/extension/media_query_extension.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/main.dart';
import 'package:safe_word/core/entities/get_circle_model.dart' as get_circles;

class CustomDropdownFamilyWidget extends StatefulWidget {
  final AuthController controller;
  final Animation<double> expandAnimation;
  final VoidCallback onCallBack;
  final Animation<Offset> offset;
  const CustomDropdownFamilyWidget({
    super.key,
    required this.controller,
    required this.expandAnimation,
    required this.onCallBack,
    required this.offset,
  });

  @override
  State<CustomDropdownFamilyWidget> createState() =>
      _CustomDropdownFamilyWidgetState();
}

class _CustomDropdownFamilyWidgetState
    extends State<CustomDropdownFamilyWidget> {
  final FocusNode focusNode = FocusNode();
  late final AuthController _authController;

  bool _isfocus = false;
  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<AuthController>()) {
      _authController = Get.find<AuthController>();
    } else {
      _authController = Get.put(AuthController());
    }

    focusNode.addListener(() {
      setState(() {
        _isfocus = focusNode.hasFocus;
      });
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _authController
          .getAllCirclesListApi(homeApiRepository: getIt())
          .then((_) {
        setState(() {
          if (_authController.getAllCirclesData != null &&
              _authController.getAllCirclesData!.data != null &&
              _authController.getAllCirclesData!.data!.results != null &&
              _authController.getAllCirclesData!.data!.results!.isNotEmpty) {
            _authController.selectedValue =
                _authController.getAllCirclesData!.data!.results!.first.name;
            _authController.setSelectedCircleData =
                _authController.getAllCirclesData!.data!.results!.first;
          }
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  widget.controller.setMarkDown();
                  widget.onCallBack.call();
                },
                child: SizedBox(
                  width: 157.h,
                  height: 44.w,
                  child: Card(
                    elevation: 8,
                    color: DynamicColors.whiteColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          "Mark Family",
                          style: outrequeBoldStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w700,
                            color: DynamicColors.blackColor,
                          ),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down,
                          color: DynamicColors.blackColor,
                        )
                      ],
                    ),
                  ),
                ),
              ),
              10.h.verticalSpace,
              SizeTransition(
                sizeFactor: widget.expandAnimation,
                child: Center(
                  child: Container(
                    alignment: Alignment.center,
                    width: context.screenWidth * .9,
                    padding: EdgeInsets.all(context.screenWidth * 0.02),
                    // margin: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.0.r),
                      color: Colors.white,
                    ),
                    child: Column(
                      children: [
                        // Container(
                        //   padding: EdgeInsets.symmetric(
                        //       horizontal: 12.0.w, vertical: 5.h),
                        //   decoration: BoxDecoration(
                        //     borderRadius: BorderRadius.circular(50.0.r),
                        //     color: DynamicColors.primaryColor.withOpacity(0.2),
                        //   ),
                        //   child: Row(
                        //     children: [
                        //       Stack(
                        //         children: [
                        //           Container(
                        //             width: 40.w,
                        //             height: 40.w,
                        //             decoration: BoxDecoration(
                        //               shape: BoxShape.circle,
                        //               border: Border.all(
                        //                 color: DynamicColors.greenColor,
                        //               ),
                        //               color: DynamicColors.greenColor,
                        //             ),
                        //             child: Center(
                        //               child: Text(
                        //                 "M",
                        //                 style: outrequeBoldStyle(
                        //                     color: Colors.black, fontSize: 14.sp),
                        //               ),
                        //             ),
                        //           ),
                        //           SlideTransition(
                        //             position: offset,
                        //             child: Container(
                        //               width: 40.w,
                        //               height: 40.w,
                        //               decoration: BoxDecoration(
                        //                 shape: BoxShape.circle,
                        //                 border: Border.all(
                        //                   color: DynamicColors.greenColor,
                        //                 ),
                        //                 color: DynamicColors.whiteColor,
                        //               ),
                        //               child: Center(
                        //                 child: SvgPicture.asset(
                        //                   ImageString.checkLogoImage,
                        //                   width: 20,
                        //                 ),
                        //               ),
                        //             ),
                        //           ),
                        //         ],
                        //       ),
                        //       SizedBox(
                        //         width: 10.w,
                        //       ),
                        //       Center(
                        //         child: Text(
                        //           "Mark Family",
                        //           style: outrequeBoldStyle(
                        //             fontWeight: FontWeight.w700,
                        //             color: DynamicColors.blackColor,
                        //             fontSize: 18.sp,
                        //           ),
                        //         ),
                        //       )
                        //     ],
                        //   ),
                        // ),
                        // 10.h.verticalSpace,
                        // Container(
                        //   padding: EdgeInsets.symmetric(
                        //       horizontal: 12.0.w, vertical: 5.h),
                        //   decoration: BoxDecoration(
                        //     borderRadius: BorderRadius.circular(50.0.r),
                        //     color: DynamicColors.primaryColor.withOpacity(0.2),
                        //   ),
                        //   child: Row(
                        //     children: [
                        //       Container(
                        //         width: 40.w,
                        //         height: 40.w,
                        //         decoration: BoxDecoration(
                        //           shape: BoxShape.circle,
                        //           border: Border.all(
                        //               color: DynamicColors.greenColor, width: 2.0),
                        //           color: DynamicColors.whiteColor,
                        //         ),
                        //       ),
                        //       SizedBox(
                        //         width: 10.w,
                        //       ),
                        //       Center(
                        //         child: Text(
                        //           "Office Friends",
                        //           style: outrequeBoldStyle(
                        //             fontWeight: FontWeight.w700,
                        //             color: DynamicColors.blackColor,
                        //             fontSize: 18.sp,
                        //           ),
                        //         ),
                        //       )
                        //     ],
                        //   ),
                        // ),
                        DropdownButtonHideUnderline(
                          child: DropdownButton2<String?>(
                            isExpanded: true,
                            hint: const Row(
                              children: [
                                Icon(
                                  Icons.list,
                                  size: 16,
                                  color: Colors.white,
                                ),
                                SizedBox(
                                  width: 4,
                                ),
                                Expanded(
                                  child: Text(
                                    'Select Circle',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            items: (controller.getAllCirclesData == null ||
                                    controller.getAllCirclesData!.data ==
                                        null ||
                                    controller
                                            .getAllCirclesData!.data!.results ==
                                        null ||
                                    controller.getAllCirclesData!.data!.results!
                                        .isEmpty)
                                ? []
                                : controller.getAllCirclesData!.data!.results!
                                    .map((item) => DropdownMenuItem<String?>(
                                          value: item.name,
                                          child: Row(
                                            children: [
                                              if (_authController
                                                      .selectedValue ==
                                                  item.name) ...[
                                                Container(
                                                  width: 20.w,
                                                  height: 20.w,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                      color: DynamicColors
                                                          .greenColor,
                                                    ),
                                                    color: DynamicColors
                                                        .whiteColor,
                                                  ),
                                                  child: Center(
                                                    child: SvgPicture.asset(
                                                      ImageString
                                                          .checkLogoImage,
                                                      width: 10,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 8),
                                              ],
                                              Text(
                                                item.name ?? "",
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.white,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ],
                                          ),
                                        ))
                                    .toList(),
                            value: _authController.selectedValue,
                            onChanged: (value) {
                              _authController.setSelectedValue = value!;

                              /// 🔹 Find the selected circle object from the list
                              final get_circles.Results selectedCircle =
                                  controller.getAllCirclesData!.data!.results!
                                      .firstWhere(
                                (item) => item.name == value,
                              );
                              controller.setSelectedCircleData = selectedCircle;
                            },
                            buttonStyleData: ButtonStyleData(
                              height: 50,
                              width: double.infinity,
                              padding:
                                  const EdgeInsets.only(left: 14, right: 14),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: Colors.black26,
                                ),
                                color: DynamicColors.primaryColor,
                              ),
                              elevation: 2,
                            ),
                            iconStyleData: const IconStyleData(
                              icon: Icon(
                                Icons.arrow_forward_ios_outlined,
                              ),
                              iconSize: 14,
                              iconEnabledColor: Colors.white,
                              iconDisabledColor: Colors.grey,
                            ),
                            dropdownStyleData: DropdownStyleData(
                              maxHeight: 200,
                              width: context.screenWidth * 0.86,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: DynamicColors.primaryColor,
                              ),
                              // offset: const Offset(-20, 0),
                              scrollbarTheme: ScrollbarThemeData(
                                radius: const Radius.circular(40),
                                thickness: MaterialStateProperty.all(6),
                                thumbVisibility:
                                    MaterialStateProperty.all(true),
                              ),
                            ),
                            menuItemStyleData: const MenuItemStyleData(
                              height: 40,
                              padding: EdgeInsets.only(left: 14, right: 14),
                            ),
                          ),
                        ),

                        10.h.verticalSpace,
                        Row(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  Get.toNamed(Routes.createCircleScreen,
                                      arguments: {"isFromCreateCircle": true});
                                },
                                child: Container(
                                  height: 50.h,
                                  decoration: BoxDecoration(
                                    color: DynamicColors.primaryColor,
                                    borderRadius: BorderRadius.circular(50.r),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        CupertinoIcons.add_circled_solid,
                                        color: DynamicColors.greenColor,
                                      ),
                                      10.w.horizontalSpace,
                                      Text(
                                        "Create Circle",
                                        style: outrequeMediumStyle(
                                          fontSize: 15.sp,
                                          color: DynamicColors.whiteColor,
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
                                  Get.toNamed(Routes.joinACirlceScreen);
                                },
                                child: Container(
                                  height: 50.h,
                                  decoration: BoxDecoration(
                                    color: DynamicColors.primaryColor
                                        .withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(50.r),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        CupertinoIcons.person_add_solid,
                                        color: DynamicColors.primaryColor,
                                      ),
                                      10.w.horizontalSpace,
                                      Text(
                                        "Join a Circle",
                                        style: outrequeMediumStyle(
                                          fontSize: 15.sp,
                                          color: DynamicColors.blackColor,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      );
    });
  }
}
