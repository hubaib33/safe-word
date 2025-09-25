import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/components/custom_drop_down_widget.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/routes/app_route_name.dart';
import 'package:safe_word/core/singleton/singleton.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/core/utils/utils.dart';
import 'package:safe_word/main.dart';

import '../../../controller/auth_controller.dart';

class InviteMemberScreen extends StatefulWidget {
  const InviteMemberScreen({super.key});

  @override
  State<InviteMemberScreen> createState() => _InviteMemberScreenState();
}

class _InviteMemberScreenState extends State<InviteMemberScreen> {
  final bool isFromCreateCircle = Get.arguments?["isFromCreateCircle"] ?? false;
  late final AuthController authController;

  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<AuthController>()) {
      authController = Get.find<AuthController>();
    } else {
      authController = AuthController();
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      authController.getCircle(getCircleRepository: getIt());
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return ModalProgressHUD(
        inAsyncCall: controller.isCircleLoading,
        progressIndicator: Utils.showCircularProgressIndicator(),
        child: Scaffold(
          backgroundColor: DynamicColors.primaryColor,
          appBar: isFromCreateCircle
              ? AppBar(
                  backgroundColor: Colors.transparent,
                  leading: GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      margin: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: DynamicColors.whiteColor,
                      ),
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: DynamicColors.blackColor,
                      ),
                    ),
                  ),
                )
              : null,
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isFromCreateCircle)
                    const ContainerHeader(title: "Add Circle Member"),
                  // RichText(
                  //     text: TextSpan(children: [
                  //   TextSpan(
                  //     text: "Invite ",
                  //     style: outrequeMediumStyle(
                  //       fontSize: 40.sp,
                  //       color: DynamicColors.whiteColor,
                  //     ),
                  //   ),
                  //   TextSpan(
                  //       text: "Members ",
                  //       style: outrequeBlackStyle(
                  //         fontWeight: FontWeight.w900,
                  //         fontSize: 40.sp,
                  //         color: DynamicColors.greenColor,
                  //       )),
                  // ])),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15.0, vertical: 10),
                    child: Column(
                      children: [
                        Center(
                          child: Text(
                            "Invite Members",
                            style: outrequeMediumStyle(
                              fontSize: 19.sp,
                              fontWeight: FontWeight.w500,
                              color: DynamicColors.whiteColor,
                            ),
                          ),
                        ),
                        20.verticalSpace,
                        const TextFormFieldComponent(
                          hintText: "Enter email or phone number.",
                        ),
                        10.verticalSpace,
                        ...List.generate(2, (_) {
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Container(
                              width: 50.w,
                              height: 50.w,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                      image: NetworkImage(dummyProfile))),
                            ),
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Sara",
                                  style: outrequeBoldStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14.sp,
                                    color: DynamicColors.whiteColor,
                                  ),
                                ),
                                Text(
                                  "infoSara@gmail.com",
                                  style: outrequeLightStyle(
                                    fontWeight: FontWeight.w300,
                                    fontSize: 14.sp,
                                    color: DynamicColors.whiteColor,
                                  ),
                                ),
                              ],
                            ),
                            trailing: Container(
                              padding: const EdgeInsets.all(8.0),
                              decoration: BoxDecoration(
                                color: DynamicColors.whiteColor,
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              child: Icon(
                                Icons.close,
                                color: DynamicColors.darkGreenColor,
                              ),
                            ),
                          );
                        }),
                        10.verticalSpace,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Circle Head",
                              style: outrequeMediumStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 18.sp,
                                color: DynamicColors.whiteColor,
                              ),
                            ),
                            10.verticalSpace,
                            // const CustomDropDownButtonFormField(
                            //   labelText: "Select a Circle Head.",
                            // ),
                            CustomDropDownWidget(
                              hintText: controller.selectedCircle,
                              circles: controller.circleModelList,
                            ),
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          bottomNavigationBar: SafeArea(
              child: Container(
            margin: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomButton(
                  title: "Generate Invite Link",
                  onPressed: () {
                    Get.toNamed(Routes.generateInviteLinkScreen, arguments: {
                      "isFromCreateCircle": (UserSingleton().token == null ||
                              UserSingleton().token!.isEmpty)
                          ? false
                          : true
                    });
                  },
                  btnColor: DynamicColors.newWhiteColor,
                  showIcon: true,
                ),
                10.verticalSpace,
                CustomButton(
                  title: "Add",
                  onPressed: () {
                    // Get.toNamed(Routes.checkInScreen);
                  },
                  btnColor: DynamicColors.greenColor,
                ),
              ],
            ),
          )),
        ),
      );
    });
  }
}
