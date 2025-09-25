import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/components/custom_drop_down_widget.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/core/utils/utils.dart';
import 'package:safe_word/main.dart';

class GeoFencingScreen extends StatefulWidget {
  const GeoFencingScreen({super.key});

  @override
  State<GeoFencingScreen> createState() => _GeoFencingScreenState();
}

class _GeoFencingScreenState extends State<GeoFencingScreen> {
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
      authController.getGeoFencing(homeHttpRepository: getIt());
      authController.setSelectedGeoFencingData = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return ModalProgressHUD(
        inAsyncCall: controller.getGeoFencingLoading,
        progressIndicator: Utils.showCircularProgressIndicator(),
        child: Scaffold(
          backgroundColor: DynamicColors.primaryColor,
          body: SafeArea(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 10.w),
                child: const ContainerHeader(title: "Geo-fencing"),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    left: 20.0, top: 20.0, right: 20.0, bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        "Geo-Fencing",
                        style: outrequeBlackStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 19.sp,
                          color: DynamicColors.whiteColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    10.h.verticalSpace,
                    Center(
                      child: SizedBox(
                        width: 288.w,
                        child: Text(
                          "Define virtual boundaries to stay updated on movements.",
                          style: outrequeLightStyle(
                            fontWeight: FontWeight.w300,
                            fontSize: 16.sp,
                            color: DynamicColors.whiteColor,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    15.h.verticalSpace,
                    Text(
                      "Geofence Name",
                      style: outrequeMediumStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 18.sp,
                        color: DynamicColors.whiteColor,
                      ),
                    ),
                    15.h.verticalSpace,

                    // const CustomDropDownButtonFormField(
                    //   labelText: "e.g.., Home, School, Office",
                    // )

                    CustomDropDownWidget(
                      onChanged: (onChanged) {
                        controller.setSelectedGeoFencingData = onChanged.title;
                        controller.setSelectedGeoFencingId = onChanged.id;
                      },
                      hintText: controller.selectedGeoFencingData ??
                          "e.g.., Home, School, Office",
                      circle: controller.getGeoFencingList,
                    )
                  ],
                ),
              )
            ],
          )),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.viewPaddingOf(context).bottom),
            child: Container(
              margin: const EdgeInsets.all(8.0),
              child: CustomButton(
                title: "Next",
                onPressed: () {
                  if (controller.selectedGeoFencingData == null ||
                      controller.selectedGeoFencingData!.isEmpty) {
                    BotToast.showText(text: "Select Geo Fencing Data");
                  } else {
                    Get.toNamed(Routes.geoFencingAddress);
                  }
                },
                btnColor: DynamicColors.greenColor,
              ),
            ),
          ),
        ),
      );
    });
  }
}
