
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

import '../../../controller/auth_controller.dart';

class CreateNewPasswordScreen extends StatefulWidget {
  const CreateNewPasswordScreen({super.key});

  @override
  State<CreateNewPasswordScreen> createState() =>
      _CreateNewPasswordScreenState();
}

class _CreateNewPasswordScreenState extends State<CreateNewPasswordScreen> {
  late FocusNode newPasswordFocus;
  late FocusNode confirmPasswordFocus;
  late AuthController authController;
  
  @override
  void initState() {
    super.initState();
    newPasswordFocus = FocusNode();
    confirmPasswordFocus = FocusNode();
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
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ContainerHeader(
              title: "Create New Password",
              showBack: false,
            ),
            25.h.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: SizedBox(
                      width: 282.w,
                      child: Text(
                        "Choose a strong password to secure your account.",
                        style: outrequeMediumStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14.sp,
                          color: DynamicColors.whiteColor.withOpacity(.60),
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  20.h.verticalSpace,
                  GetBuilder<AuthController>(builder: (controller) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "New Password",
                          style: outrequeMediumStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                            color: DynamicColors.whiteColor,
                          ),
                        ),
                        10.h.verticalSpace,
                        TextFormFieldComponent(
                          validator: (value) {
                            if (value != null && value.isEmpty) {}
                            return null;
                          },
                          focusNode: newPasswordFocus,
                          isObsecure: controller.isNewPasswordObsecure,
                          textInputAction: TextInputAction.next,
                          suffixIcon: IconButton(
                              onPressed: () {
                                controller.setNewPasswordObsecure();
                              },
                              icon: Icon(
                                controller.isNewPasswordObsecure
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: DynamicColors.whiteColor,
                              )),
                          hintText: "Enter your new password",
                        ),
                      ],
                    );
                  }),
                  20.h.verticalSpace,
                  GetBuilder<AuthController>(builder: (controller) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Confirm Password",
                          style: outrequeMediumStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w500,
                            color: DynamicColors.whiteColor,
                          ),
                        ),
                        10.h.verticalSpace,
                        TextFormFieldComponent(
                          validator: (value) {
                            if (value != null && value.isEmpty) {}
                            return null;
                          },
                          focusNode: confirmPasswordFocus,
                          textInputAction: TextInputAction.done,
                          isObsecure: controller.isConfirmPasswordObsecure,
                          suffixIcon: IconButton(
                              onPressed: () {
                                controller.setConfirmPasswordObsecure();
                              },
                              icon: Icon(
                                controller.isConfirmPasswordObsecure
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: DynamicColors.whiteColor,
                              )),
                          hintText: "Re-enter your new password",
                        ),
                      ],
                    );
                  })
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        bottom: true,
        child: Container(
          margin: const EdgeInsets.all(8.0),
          child: CustomButton(
            title: "Reset New Password",
            onPressed: () {
              Get.back();
              Get.back();
              Get.back();
            },
            btnColor: DynamicColors.greenColor,
          ),
        ),
      ),
    );
  }
}
