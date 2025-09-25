import 'dart:io';

import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/core/utils/utils.dart';
import 'package:safe_word/main.dart';

class EditCircleNameScreen extends StatefulWidget {
  const EditCircleNameScreen({super.key});

  @override
  State<EditCircleNameScreen> createState() => _EditCircleNameScreenState();
}

class _EditCircleNameScreenState extends State<EditCircleNameScreen> {
  late AuthController authController;

  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<AuthController>()) {
      authController = Get.find<AuthController>();
    } else {
      authController = Get.put(AuthController());
    }

    if (authController.selectedCircleData != null) {
      authController.editCircleNameController.text =
          authController.selectedCircleData!.name!;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return ModalProgressHUD(
        inAsyncCall: controller.updateCircleNameLoading, 
        progressIndicator: Utils.showCircularProgressIndicator(), 
        child: Scaffold(
          backgroundColor: DynamicColors.primaryColor,
          body: SafeArea(
              child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: ContainerHeader(title: "Edit Circle name"),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                      left: 20.0, top: 20.0, right: 20.0, bottom: 10),
                  child: Column(
                    children: [
                      Text(
                        "Lorem Ipsum is simply dummy text of the printing",
                        style: outrequeRegularStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 19.sp,
                          color: DynamicColors.whiteColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      30.h.verticalSpace,
                      TextFormFieldComponent(
                        textEditingController:
                            authController.editCircleNameController,
                        hintText: "Circle name",
                        fillColor: DynamicColors.blackColor.withOpacity(0.21),
                        borderSide: BorderSide(color: DynamicColors.whiteColor),
                      )
                    ],
                  ),
                ),
              ],
            ),
          )),
          bottomNavigationBar: SafeArea(
            bottom: Platform.isIOS ? true : false,
            child: Container(
              margin: const EdgeInsets.all(8.0),
              child: CustomButton(
                title: "Update",
                onPressed: authController.selectedCircleData == null
                    ? () {}
                    : () {
                        if (authController.editCircleNameController.text ==
                            authController.selectedCircleData!.name) {
                          BotToast.showText(text: "Nothing Changed!");
                        } else {
                          authController.updateEditCircleName(
                              homeApiRepository: getIt());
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
