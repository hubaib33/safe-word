import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_xlider/flutter_xlider.dart';
import 'package:get/get.dart';
import 'package:map_location_picker/map_location_picker.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/constant.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/core/utils/utils.dart';
import 'package:geocoding/geocoding.dart' as geo_coding;
import 'package:safe_word/main.dart';

class CheckInManagementEditScreen extends StatefulWidget {
  const CheckInManagementEditScreen({super.key});

  @override
  State<CheckInManagementEditScreen> createState() =>
      _CheckInManagementEditScreenState();
}

class _CheckInManagementEditScreenState
    extends State<CheckInManagementEditScreen> {
  late AuthController authController;
  final FocusNode focusNode = FocusNode();
  bool _isfocus = false;
  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<AuthController>()) {
      authController = Get.find<AuthController>();
    } else {
      authController = Get.put(AuthController());
    }
    focusNode.addListener(() {
      setState(() {
        _isfocus = focusNode.hasFocus;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return ModalProgressHUD(
        inAsyncCall: controller.isCheckInUpdateLoading,
        progressIndicator: Utils.showCircularProgressIndicator(),
        child: Scaffold(
          backgroundColor: DynamicColors.primaryColor,
          body: SafeArea(
              child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(left: 10.w),
                child: const ContainerHeader(
                  title: "Edit",
                ),
              ),
              10.h.verticalSpace,
              Expanded(
                  child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: 20.0, right: 20.0, bottom: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Location Name",
                        style: outrequeMediumStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                          color: DynamicColors.whiteColor,
                        ),
                      ),
                      10.h.verticalSpace,
                      TextFormFieldComponent(
                        textEditingController:
                            controller.curentgeoFencingNameController,
                        hintText: "Home",
                      ),
                      20.h.verticalSpace,
                      Text(
                        "Address:",
                        style: outrequeMediumStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w500,
                          color: DynamicColors.whiteColor,
                        ),
                      ),
                      10.h.verticalSpace,
                      TextFormFieldComponent(
                        textEditingController:
                            controller.curentgeoFencingLocationController,
                        hintText: 'e.g., "123 Main St, NY',
                        readOnly: true,
                        onTap: () async {
                          geo_coding.Location location =
                              await Utils.getLocationFromAddress(
                                  controller.currentGeoFencingAddress!);
                          if (context.mounted) {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => MapLocationPicker(
                                          focusNode: focusNode,
                                          topCardColor: Colors.white,

                                          currentLatLng: LatLng(
                                              location.latitude,
                                              location.longitude),
                                          minMaxZoomPreference:
                                              const MinMaxZoomPreference(0, 15),
                                          apiKey: API_KEY,
                                          searchHintText:
                                              "Start typing to search",
                                          // canPopOnNextButtonTaped: true,
                                          popOnNextButtonTaped: true,
                                          onNext: (GeocodingResult? result) {
                                            if (result != null) {
                                              controller
                                                      .setCurrentGeoFencingAddress =
                                                  result.formattedAddress!;
                                            }
                                          },
                                          desiredAccuracy:
                                              LocationAccuracy.high,
                                          bottomCardColor:
                                              DynamicColors.whiteColor,
                                          hideBackButton: true,
                                          decoration: InputDecoration(
                                            border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(50.0),
                                                borderSide: BorderSide.none),
                                            focusedBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(50.0),
                                                borderSide: BorderSide.none),
                                            enabledBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(50.0),
                                                borderSide: BorderSide.none),
                                            errorBorder: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(50.0),
                                                borderSide: BorderSide.none),
                                            filled: true,
                                            fillColor: _isfocus == true
                                                ? DynamicColors.blackColor
                                                    .withOpacity(0.21)
                                                : DynamicColors.whiteColor
                                                    .withOpacity(0.21),
                                          ),
                                          onSuggestionSelected:
                                              (PlacesDetailsResponse? result) {
                                            if (result != null) {}
                                          },
                                        )));
                          }
                        },
                      ),
                      20.h.verticalSpace,
                      Container(
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50.0),
                          color: DynamicColors.whiteColor,
                        ),
                        child: Row(
                          children: [
                            const SizedBox(
                              width: 10,
                            ),
                            Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 5),
                                child: Text(
                                  "${controller.currentgeoFencingRadius} meters",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: DynamicColors.primaryColor),
                                )),
                            const SizedBox(
                              width: 10,
                            ),
                            Expanded(
                                child: FlutterSlider(
                              handlerWidth: 20,
                              onDragging:
                                  (handlerIndex, lowerValue, upperValue) {
                                controller.setCurrentGeoFencingRadius =
                                    lowerValue;
                              },
                              handler: FlutterSliderHandler(
                                  child: Container(
                                margin: const EdgeInsets.all(1),
                                decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xff19E67C)),
                              )),
                              trackBar: FlutterSliderTrackBar(
                                  inactiveTrackBar: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8.0),
                                      color: DynamicColors.primaryColor
                                          .withOpacity(.80)),
                                  activeTrackBar: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8.0),
                                      color: DynamicColors.primaryColor
                                          .withOpacity(.80))),
                              values: [controller.currentgeoFencingRadius!],
                              max: 500,
                              min: 0,
                            )),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ))
            ],
          )),
          bottomNavigationBar:
              GetBuilder<AuthController>(builder: (controller) {
            return Container(
              margin: const EdgeInsets.all(15.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Automatically check in when you arrive at or leave this location.",
                    style: outrequeMediumStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: DynamicColors.whiteColor,
                    ),
                  ),
                  10.h.verticalSpace,
                  Row(
                    children: [
                      Expanded(
                          child: CustomButton(
                              title: "Cancel",
                              onPressed: () {
                                Get.back();
                              })),
                      SizedBox(width: 10.w),
                      Expanded(
                        child: CustomButton(
                          title: "Save",
                          onPressed: () {
                            controller.updateCheckInManagment(
                                homeApiRepository: getIt());
                          },
                          btnColor: DynamicColors.greenColor,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            );
          }),
        ),
      );
    });
  }
}
