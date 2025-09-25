import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/components/custom_drop_down_widget.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/singleton/singleton.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/core/utils/utils.dart';
import 'package:safe_word/main.dart';

class CreateCircleScreen extends StatefulWidget {
  const CreateCircleScreen({super.key});

  @override
  State<CreateCircleScreen> createState() => _CreateCircleScreenState();
}

class _CreateCircleScreenState extends State<CreateCircleScreen> {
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
    if (!isFromCreateCircle) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        authController.getCircleRoles(getCircleRoleRepository: getIt());
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return ModalProgressHUD(
        inAsyncCall: controller.getCircleRolesLoading ||
            controller.isSignUpCreateCircleLoading,
        progressIndicator: Utils.showCircularProgressIndicator(),
        child: Scaffold(
          backgroundColor: DynamicColors.primaryColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            centerTitle: true,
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
            title: isFromCreateCircle
                ? null
                : Text(
                    "Create Your Circle",
                    style: outrequeBoldStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w700,
                      color: DynamicColors.greenColor,
                    ),
                  ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Form(
                  key: controller.createCircleformKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isFromCreateCircle) ...[
                        10.verticalSpace,
                        Center(
                          child: Text(
                            "Create Your Circle",
                            style: outrequeBoldStyle(
                              fontSize: 19.sp,
                              fontWeight: FontWeight.w700,
                              color: DynamicColors.greenColor,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                      10.verticalSpace,
                      Center(
                        child: SizedBox(
                          width: 273.w,
                          child: Text(
                            "Stay connected with your family by creating a secure group.",
                            style: outrequeMediumStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 16.sp,
                              color: DynamicColors.whiteColor.withOpacity(.80),
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      25.h.verticalSpace,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Circle Name",
                            style: outrequeMediumStyle(
                              fontSize: 18.sp,
                              color: DynamicColors.whiteColor,
                            ),
                          ),
                          10.verticalSpace,
                          TextFormFieldComponent(
                            textEditingController:
                                controller.createCircleFullNameController,
                            hintText: "Full Name",
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Enter the circle name";
                              } else {
                                return null;
                              }
                            },
                          ),
                        ],
                      ),
                      if (!isFromCreateCircle) ...[
                        10.verticalSpace,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Your Role",
                              style: outrequeMediumStyle(
                                fontSize: 18.sp,
                                color: DynamicColors.whiteColor,
                              ),
                            ),
                            // 10.verticalSpace,
                            // const TextFormFieldComponent(
                            //   hintText: "Select a here",
                            // ),
                            10.verticalSpace,
                            CustomDropDownWidget(
                              hintText: controller.selectedRole,
                              onChanged: (onChanged) {
                                controller.setSelectedRole = onChanged.title;
                                controller.setSelectedRoleId = onChanged.id;
                              },
                              circle: controller.circlesRoles,
                            ),
                          ],
                        ),
                      ]
                    ],
                  ),
                ),
              ),
            ),
          ),
          bottomNavigationBar: SafeArea(
              child: Container(
            margin: const EdgeInsets.all(10.0),
            child: CustomButton(
              title: "Next",
              onPressed: () {
                final validate =
                    controller.createCircleformKey.currentState!.validate();
                if (!validate) {
                  return;
                } else if (isFromCreateCircle == false &&
                    controller.selectedRole == "Select a here") {
                  BotToast.showText(text: "Please selected role");
                } else {
                  isFromCreateCircle == false
                      ? controller.createCircle(
                          createCircleApiRepository: getIt())
                      : Get.toNamed(Routes.inviteMemberScreen, arguments: {
                          "isFromCreateCircle":
                              (UserSingleton().token == null ||
                                      UserSingleton().token!.isEmpty)
                                  ? false
                                  : true
                        });
                }
              },
              btnColor: DynamicColors.greenColor,
            ),
          )),
        ),
      );
    });
  }
}
