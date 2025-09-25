import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/enums/enums.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/core/utils/utils.dart';
import 'package:safe_word/main.dart';

class GeoFencingScreenTwo extends StatefulWidget {
  const GeoFencingScreenTwo({super.key});

  @override
  State<GeoFencingScreenTwo> createState() => _GeoFencingScreenTwoState();
}

class _GeoFencingScreenTwoState extends State<GeoFencingScreenTwo> {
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
      return ModalProgressHUD(
        inAsyncCall: controller.createGeoFencingLoading,
        progressIndicator: Utils.showCircularProgressIndicator(),
        child: Scaffold(
          backgroundColor: DynamicColors.primaryColor,
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 10.0),
                    child: ContainerHeader(title: "Geo-fencing"),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 20.0, top: 20.0, right: 20.0, bottom: 10),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24.r),
                            color: DynamicColors.whiteColor,
                          ),
                          child: Form(
                            // key: authController.geoFencingData,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Geofence Name",
                                  style: outrequeLightStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w300,
                                    color: DynamicColors.blackColor,
                                  ),
                                ),
                                TextFormFieldComponent(
                                  validator: (value) {
                                    if (value == null && value!.isEmpty) {
                                      return null;
                                    } else {
                                      return "add geo fencing name";
                                    }
                                  },
                                  textEditingController:
                                      authController.geoFencingNameController,
                                  hintText: "Family Members ",
                                  fillColor: DynamicColors.whiteColor,
                                  style: outrequeMediumStyle(
                                    fontSize: 16.sp,
                                    color: DynamicColors.primaryColor,
                                  ),
                                  hintStyle: outrequeBoldStyle(
                                    fontSize: 18.sp,
                                    color: DynamicColors.primaryColor,
                                    fontWeight: FontWeight.w700,
                                  ),
                                  cursorColor: DynamicColors.primaryColor,
                                  border: const UnderlineInputBorder(),
                                  enabledBorder: const UnderlineInputBorder(),
                                  focusedBorder: const UnderlineInputBorder(),
                                ),
                                15.h.verticalSpace,
                                GetBuilder<AuthController>(
                                    builder: (controller) {
                                  return Row(
                                    children: [
                                      Row(
                                        children: [
                                          Checkbox(
                                            value: controller.geoFencing ==
                                                GeoFencing.enter,
                                            activeColor:
                                                DynamicColors.primaryColor,
                                            onChanged: (value) {
                                              controller.setgGeoFencing =
                                                  GeoFencing.enter;
                                            },
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(4.0),
                                            ),
                                            side: BorderSide(
                                              color: DynamicColors.primaryColor,
                                            ),
                                          ),
                                          Text(
                                            "Enter",
                                            style: outrequeLightStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w300,
                                              color: DynamicColors.blackColor,
                                            ),
                                          )
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Checkbox(
                                            value: controller.geoFencing ==
                                                GeoFencing.exit,
                                            activeColor:
                                                DynamicColors.primaryColor,
                                            onChanged: (value) {
                                              controller.setgGeoFencing =
                                                  GeoFencing.exit;
                                            },
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(4.0),
                                            ),
                                            side: BorderSide(
                                              color: DynamicColors.primaryColor,
                                            ),
                                          ),
                                          Text(
                                            "Exit",
                                            style: outrequeLightStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w300,
                                              color: DynamicColors.blackColor,
                                            ),
                                          )
                                        ],
                                      )
                                    ],
                                  );
                                }),
                              ],
                            ),
                          ),
                        ),
                        15.verticalSpace,
                        Text(
                          "Receive alerts when a member enters this area.",
                          style: outrequeLightStyle(
                            fontWeight: FontWeight.w300,
                            fontSize: 16.sp,
                            color: DynamicColors.whiteColor,
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: GetBuilder<AuthController>(builder: (controller) {
              return Container(
                margin: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                        child: CustomButton(
                            title: "Cancel",
                            onPressed: () {
                              Get.back();
                            })),
                    SizedBox(
                      width: 10.w,
                    ),
                    Expanded(
                      child: CustomButton(
                        title: "Save Geofence",
                        onPressed: () {
                          // final validate =
                          //     controller.geoFencingData.currentState!.validate();
                          // if (validate) {
                          if (controller
                              .geoFencingNameController.text.isEmpty) {
                            BotToast.showText(
                                text: "GeoFencing Name must be provide!");
                          } else {
                            // Get.offAllNamed(Routes.entryPointScreen);
                            controller.createGeoFencing(
                                homeHttpRepository: getIt());
                          }
                          // }
                        },
                        btnColor: DynamicColors.greenColor,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      );
    });
  }
}
