import 'dart:io';

import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/singleton/singleton.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/core/utils/utils.dart';
import 'package:safe_word/main.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/components/social_buttons.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  late final FocusNode focusNode = FocusNode();
  bool _isfocus = false;
  late AuthController authController;
  late FocusNode namefocusNode;
  late FocusNode emailfocusNode;
  late FocusNode passwordfocusNode;
  late FocusNode confirmpasswordfocusNode;
  late FocusNode phonefocusNode;

  @override
  void initState() {
    super.initState();
    namefocusNode = FocusNode();
    emailfocusNode = FocusNode();
    passwordfocusNode = FocusNode();
    confirmpasswordfocusNode = FocusNode();
    phonefocusNode = FocusNode();
    focusNode.addListener(() {
      setState(() {
        _isfocus = focusNode.hasFocus;
      });
    });

    if (Get.isRegistered<AuthController>()) {
      authController = Get.find<AuthController>();
    } else {
      authController = Get.put(AuthController());
    }
    authController.getCurrentLcoation();
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return ModalProgressHUD(
        color: Colors.black,
        inAsyncCall: controller.isSignUpLoading,
        progressIndicator: Utils.showCircularProgressIndicator(),
        child: Scaffold(
          backgroundColor: DynamicColors.primaryColor,
          body: SafeArea(
              child: SingleChildScrollView(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  10.h.verticalSpace,
                  Center(
                    child: Text(
                      "Sign Up",
                      style: outrequeBoldStyle(
                        fontSize: 26.sp,
                        color: DynamicColors.greenColor,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  10.h.verticalSpace,
                  Center(
                    child: Text(
                      "Create Your Account",
                      style: outrequeMediumStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: UserSingleton().isUser ? 19.sp : 26.sp,
                          color: DynamicColors.whiteColor),
                    ),
                  ),
                  15.h.verticalSpace,
                  Center(
                    child: Text(
                      "Join the Emergency Alert App and stay connected with your Circle.",
                      style: outrequeRegularStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w400,
                        color: DynamicColors.whiteColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  15.h.verticalSpace,
                  GestureDetector(
                    onTap: () async {
                      XFile? image =
                          await Utils().showCameraAndGalleryBottomSheet();
                      if (image != null) {
                        controller.setSignUpProfileImage = image;
                      }
                    },
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        clipBehavior: Clip.none,
                        children: [
                          CircleAvatar(
                            radius: 60.r,
                            backgroundColor: const Color(0xffD6D6D6),
                            backgroundImage: controller.signUpProfileImage ==
                                    null
                                ? null
                                : FileImage(
                                    File(controller.signUpProfileImage!.path),
                                  ),
                            child: controller.signUpProfileImage == null
                                ? SvgPicture.asset(ImageString.cameraImage)
                                : null,
                          ),
                          Positioned(
                            bottom: -10,
                            child: Container(
                              padding: const EdgeInsets.all(5.0),
                              decoration: BoxDecoration(
                                color: DynamicColors.whiteColor,
                                borderRadius: BorderRadius.circular(50.0),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.asset(ImageString.uploadImage),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  Text(
                                    "Upload",
                                    style: outrequeMediumStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16.sp,
                                      color: DynamicColors.darkGreenColor,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  15.h.verticalSpace,
                  Align(
                    alignment: Alignment.center,
                    child: TextButton(
                      onPressed: () {},
                      child: Text("Upload Profile Picture",
                          style: outrequeMediumStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w500,
                            color: DynamicColors.whiteColor,
                          )),
                    ),
                  ),
                  10.h.verticalSpace,
                  Form(
                    key: controller.signUpformKey,
                    child: Column(
                      children: [
                        Column(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Full Name",
                                  style: outrequeMediumStyle(
                                    fontSize: 18.sp,
                                    color: DynamicColors.whiteColor,
                                  ),
                                ),
                                10.h.verticalSpace,
                                TextFormFieldComponent(
                                  onFieldSubmitted: (onFieldSubmitted) {
                                    FocusScope.of(context)
                                        .requestFocus(emailfocusNode);
                                  },
                                  textEditingController:
                                      controller.namecreateController,
                                  focusNode: namefocusNode,
                                  textInputAction: TextInputAction.next,
                                  hintText: "Enter your full name",
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "Enter your full name";
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                            10.h.verticalSpace,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Email Address",
                                  style: outrequeMediumStyle(
                                    fontSize: 18.sp,
                                    color: DynamicColors.whiteColor,
                                  ),
                                ),
                                10.h.verticalSpace,
                                TextFormFieldComponent(
                                  onFieldSubmitted: (onFieldSubmitted) {
                                    FocusScope.of(context)
                                        .requestFocus(phonefocusNode);
                                  },
                                  textInputType: TextInputType.emailAddress,
                                  textEditingController:
                                      controller.emailcreateController,
                                  focusNode: emailfocusNode,
                                  textInputAction: TextInputAction.next,
                                  hintText: "Enter your email address.",
                                  validator: (value) {
                                    return Utils.validateEmail(value);
                                  },
                                ),
                              ],
                            ),
                            10.h.verticalSpace,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Phone Number",
                                  style: outrequeMediumStyle(
                                    fontSize: 18.sp,
                                    color: DynamicColors.whiteColor,
                                  ),
                                ),
                                10.h.verticalSpace,
                                // TextFormFieldComponent(
                                //   onFieldSubmitted: (onFieldSubmitted) {
                                //     FocusScope.of(context)
                                //         .requestFocus(passwordfocusNode);
                                //   },
                                //   textInputType: TextInputType.phone,
                                //   textEditingController:
                                //       controller.phonecreateController,
                                //   focusNode: phonefocusNode,
                                //   textInputAction: TextInputAction.next,
                                //   hintText: "Enter your phone number.",
                                //   validator: (value) {
                                //     if (value != null && value.isEmpty) {
                                //       return "Enter your phone number";
                                //     }
                                //     return null;
                                //   },
                                // ),

                                InternationalPhoneNumberInput(
                                  focusNode: focusNode,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return validateMobile(value!);
                                    }
                                    return null;
                                  },
                                  onInputChanged: (PhoneNumber number) {
                                    controller.phonecreateController.text =
                                        number.phoneNumber.toString();
                                  },
                                  inputDecoration: InputDecoration(
                                    fillColor: _isfocus == true
                                        ? DynamicColors.blackColor
                                            .withOpacity(0.21)
                                        : DynamicColors.whiteColor
                                            .withOpacity(0.21),
                                    errorBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(50.0),
                                        borderSide: BorderSide.none),
                                    border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(50.0),
                                        borderSide: BorderSide.none),
                                    enabledBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(50.0),
                                        borderSide: BorderSide.none),
                                    focusedBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(50.0),
                                        borderSide: BorderSide(
                                          color: DynamicColors.greenColor,
                                        )),
                                    filled: true,
                                    contentPadding: const EdgeInsets.only(
                                      left: 10,
                                    ),
                                    hintText: "Enter your phone number.",
                                    hintStyle: outrequeLightStyle(
                                      fontWeight: FontWeight.w300,
                                      fontSize: 16.sp,
                                      color: DynamicColors.whiteColor,
                                    ),
                                  ),
                                  onInputValidated: (bool value) {},
                                  onFieldSubmitted: (value) {},
                                  textStyle: outrequeLightStyle(
                                    fontWeight: FontWeight.w300,
                                    fontSize: 16.sp,
                                    color: DynamicColors.whiteColor,
                                  ),
                                  selectorConfig: const SelectorConfig(
                                      selectorType:
                                          PhoneInputSelectorType.BOTTOM_SHEET,

                                      // useEmoji: true,
                                      trailingSpace: false,
                                      setSelectorButtonAsPrefixIcon: true,
                                      leadingPadding: 20),
                                  ignoreBlank: false,
                                  autoValidateMode: AutovalidateMode.disabled,
                                  selectorTextStyle: outrequeLightStyle(
                                    fontWeight: FontWeight.w300,
                                    fontSize: 16.sp,
                                    color: DynamicColors.whiteColor,
                                  ),
                                  searchBoxDecoration: InputDecoration(
                                    hintStyle: outrequeLightStyle(
                                      fontWeight: FontWeight.w300,
                                      fontSize: 16.sp,
                                      color: DynamicColors.blackColor,
                                    ),
                                    filled: true,
                                    fillColor: DynamicColors.primaryColor
                                        .withOpacity(0.50),
                                    errorBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(50.0),
                                        borderSide: BorderSide.none),
                                    border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(50.0),
                                        borderSide: BorderSide.none),
                                    enabledBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(50.0),
                                        borderSide: BorderSide.none),
                                    focusedBorder: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(50.0),
                                        borderSide: BorderSide.none),
                                  ),
                                  initialValue: controller.number,
                                  hintText: "9730627087",
                                  formatInput: false,
                                  spaceBetweenSelectorAndTextField: 0,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                          signed: true, decimal: true),
                                  inputBorder: InputBorder.none,
                                  onSaved: (PhoneNumber number) {},
                                ),
                              ],
                            ),
                            10.h.verticalSpace,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Password",
                                  style: outrequeMediumStyle(
                                    fontSize: 18.sp,
                                    color: DynamicColors.whiteColor,
                                  ),
                                ),
                                10.h.verticalSpace,
                                TextFormFieldComponent(
                                  onFieldSubmitted: (onFieldSubmitted) {
                                    FocusScope.of(context)
                                        .requestFocus(confirmpasswordfocusNode);
                                  },
                                  suffixIcon: IconButton(
                                      onPressed: () {
                                        controller.setIsSignObsecure();
                                      },
                                      icon: Icon(
                                        controller.isSignUpObsecure
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                        color: DynamicColors.whiteColor,
                                      )),
                                  isObsecure: controller.isSignUpObsecure,
                                  textEditingController:
                                      controller.passwordcreateController,
                                  focusNode: passwordfocusNode,
                                  textInputAction: TextInputAction.next,
                                  hintText: "Create a strong password.",
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "Create a strong password.";
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                            10.h.verticalSpace,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Confirm Password",
                                  style: outrequeMediumStyle(
                                    fontSize: 18.sp,
                                    color: DynamicColors.whiteColor,
                                  ),
                                ),
                                10.h.verticalSpace,
                                TextFormFieldComponent(
                                  isObsecure:
                                      controller.isSignUpConfirmObsecure,
                                  suffixIcon: IconButton(
                                      onPressed: () {
                                        controller.setIsSignUpObsecure();
                                      },
                                      icon: Icon(
                                        controller.isSignUpConfirmObsecure
                                            ? Icons.visibility_off
                                            : Icons.visibility,
                                        color: DynamicColors.whiteColor,
                                      )),
                                  textEditingController: controller
                                      .confirmpasswordcreateController,
                                  focusNode: confirmpasswordfocusNode,
                                  textInputAction: TextInputAction.done,
                                  hintText: "Re-enter your password.",
                                  validator: (value) {
                                    if (value != null && value.isEmpty) {
                                      return "Please re-enter your password.";
                                    }
                                    if (value !=
                                        controller
                                            .passwordcreateController.text) {
                                      return "Passwords do not match.";
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            )
                          ],
                        ),
                        10.h.verticalSpace,
                        Row(
                          children: [
                            Checkbox(
                              value: controller.isTermsAndCondition,
                              onChanged: (value) {
                                controller.setIsTermsAndCondition();
                              },
                              activeColor: DynamicColors.greenColor,
                              checkColor: DynamicColors.whiteColor,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4.0)),
                            ),
                            Expanded(
                              child: Text(
                                "I agree to the Terms & Conditions and Privacy Policy.",
                                style: outrequeRegularStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14.sp,
                                  color: DynamicColors.whiteColor,
                                ),
                              ),
                            )
                          ],
                        ),
                        10.h.verticalSpace,
                        Row(
                          children: [
                            Expanded(
                              child: Divider(
                                height: 1,
                                color: DynamicColors.whiteColor,
                              ),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Text(
                              "or",
                              style: outrequeMediumStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 16.sp,
                                color: DynamicColors.whiteColor,
                              ),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Expanded(
                              child: Divider(
                                color: DynamicColors.whiteColor,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        const SocialButtons(),
                        SizedBox(
                          height: 10.h,
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: RichText(
                              text: TextSpan(children: [
                            TextSpan(
                                text: "Already have an account? ",
                                style: outrequeMediumStyle(
                                  fontSize: 14.sp,
                                  color: DynamicColors.newWhiteColor,
                                )),
                            TextSpan(
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    // Navigate to Sign Up
                                    Get.offAllNamed(Routes.loginScreen);
                                  },
                                text: "Sign In",
                                style: outrequeMediumStyle(
                                  fontSize: 14.sp,
                                  color: DynamicColors.greenColor,
                                )),
                          ])),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          )),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomButton(
                title: "Sign up",
                onPressed: () {
                  final validate =
                      controller.signUpformKey.currentState!.validate();
                  if (!validate) {
                    BotToast.showText(
                        text: "Please fill in all required fields correctly.");
                  } else if (!controller.isTermsAndCondition) {
                    BotToast.showText(
                        text: "Please accept Terms and Conditions.");
                  }
                  //  else if (controller.signUpProfileImage == null) {
                  //   BotToast.showText(text: "Please upload an image.");
                  // }
                  else {
                    // Call API if all conditions are met
                    controller.signUpApi(signApiRepository: getIt());
                  }
                  // Get.toNamed(Routes.verifcationScreen);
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
