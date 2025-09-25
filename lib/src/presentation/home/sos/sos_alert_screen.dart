import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
import 'package:safe_word/main.dart';

class SosAlertScreen extends StatefulWidget {
  const SosAlertScreen({super.key});

  @override
  State<SosAlertScreen> createState() => _SosAlertScreenState();
}

class _SosAlertScreenState extends State<SosAlertScreen> {
  final FocusNode focusNode = FocusNode();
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
        inAsyncCall: controller.sosAlertLoading,
        progressIndicator: Utils.showCircularProgressIndicator(),
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, result) {
            if (!didPop) {
              controller.sosAlertController.clear();
              controller.setSelectedDateTime = null;
              Get.back();
            }
          },
          child: Scaffold(
            extendBody: true,
            backgroundColor: DynamicColors.primaryColor,
            body: SafeArea(
                child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 10.w),
                    child: ContainerHeader(
                      title: "SOS Alert",
                      onBack: () {
                        controller.sosAlertController.clear();
                        controller.setSelectedDateTime = null;
                        Get.back();
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                        left: 20.0, top: 20.0, right: 20.0, bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12.0, vertical: 8.0),
                          width: double.infinity,
                          decoration: BoxDecoration(
                              color: DynamicColors.whiteColor,
                              borderRadius: BorderRadius.circular(21.r)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              10.h.verticalSpace,
                              Text(
                                "Your Current Location",
                                style: outrequeLightStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w200,
                                  color: DynamicColors.blackColor,
                                ),
                              ),
                              TextFormFieldComponent(
                                contentPadding: EdgeInsets.zero,
                                readOnly: true,
                                textEditingController:
                                    controller.sosAlertController,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => MapLocationPicker(
                                        focusNode: focusNode,
                                        topCardColor: Colors.white,
                                        hideMapTypeButton: true,
                                        currentLatLng: LatLng(
                                            controller.latitude!,
                                            controller.longitude!),
                                        minMaxZoomPreference:
                                            const MinMaxZoomPreference(0, 15),
                                        apiKey: API_KEY,

                                        searchHintText:
                                            "Start typing to search",
                                        // canPopOnNextButtonTaped: true,
                                        popOnNextButtonTaped: true,
                                        onNext: (GeocodingResult? result) {
                                          if (result != null) {
                                            controller.sosAlertController.text =
                                                result.formattedAddress!;
                                          }
                                        },
                                        desiredAccuracy: LocationAccuracy.high,
                                        bottomCardColor:
                                            DynamicColors.whiteColor,
                                        hideBackButton: true,

                                        onSuggestionSelected:
                                            (PlacesDetailsResponse? result) {
                                          if (result != null) {}
                                        },
                                      ),
                                    ),
                                  );
                                },
                                hintText: "Dummy Address here ",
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
                              20.h.verticalSpace,
                              Text(
                                "Date and Time",
                                style: outrequeLightStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w200,
                                  color: DynamicColors.blackColor,
                                ),
                              ),
                              10.h.verticalSpace,
                              GestureDetector(
                                onTap: () async {
                                  controller.setSelectedDateTime =
                                      await Utils.selectDateTime(context);
                                },
                                child: Text(
                                  Utils.getFormattedDateTime(
                                      controller.selectedDateTime),
                                  style: outrequeBoldStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 18.sp,
                                    color: DynamicColors.primaryColor,
                                  ),
                                ),
                              ),
                              10.h.verticalSpace,
                            ],
                          ),
                        ),
                        20.h.verticalSpace,
                        Text(
                          "Additional Message",
                          style: outrequeMediumStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 18.sp,
                            color: DynamicColors.whiteColor,
                          ),
                        ),
                        10.h.verticalSpace,
                        TextFormFieldComponent(
                          textEditingController:
                              controller.sosAlertAdditionalMessageController,
                          hintText: "type here",
                          maxLines: 4,
                          textInputType: TextInputType.multiline,
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(22.0),
                              borderSide: const BorderSide(
                                  color: Colors.transparent, width: 0)),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(22.0),
                              borderSide: const BorderSide(
                                  color: Colors.transparent, width: 0)),
                          enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(22.0),
                              borderSide: const BorderSide(
                                  color: Colors.transparent, width: 0)),
                          disabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(22.0),
                              borderSide: const BorderSide(
                                  color: Colors.transparent, width: 0)),
                        )
                      ],
                    ),
                  )
                ],
              ),
            )),
            bottomNavigationBar: SafeArea(
              bottom: true,
              child: Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.viewInsetsOf(context).bottom),
                child: Container(
                  margin: const EdgeInsets.all(8.0),
                  child: CustomButton(
                    title: "Send Alert",
                    onPressed: () {
                      if (controller.sosAlertController.text.isEmpty ||
                          controller.selectedDateTime == null ||
                          controller.sosAlertAdditionalMessageController.text
                              .isEmpty) {
                        BotToast.showText(text: "Field Required!");
                      } else if (controller.selectedCircleData == null) {
                        BotToast.showText(text: "Selected Your Circle!");
                      } else if (controller.selectedDesaster == null) {
                        BotToast.showText(text: "Selected Your Crisis!");
                      } else {
                        controller.createSosAlert(homeApiRepository: getIt());
                      }
                    },
                    btnColor: DynamicColors.redColor,
                    textColor: DynamicColors.whiteColor,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
