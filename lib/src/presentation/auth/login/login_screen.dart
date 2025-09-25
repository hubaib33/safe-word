import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/components/social_buttons.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/singleton/singleton.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/core/utils/utils.dart';
import 'package:safe_word/main.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late FocusNode emailfocusNode;
  late FocusNode passwordfocusNode;
  late AuthController authController;

  @override
  void initState() {
    super.initState();
    emailfocusNode = FocusNode();
    passwordfocusNode = FocusNode();

    if (Get.isRegistered<AuthController>()) {
      authController = Get.find<AuthController>();
    } else {
      authController = Get.put(AuthController());
    }
    authController.getCurrentLcoation();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return ModalProgressHUD(
        inAsyncCall: controller.isLoginLoading,
        progressIndicator: Utils.showCircularProgressIndicator(),
        color: Colors.black,
        child: Scaffold(
          backgroundColor: DynamicColors.primaryColor,
          body: SafeArea(
            child: SingleChildScrollView(
              child: SizedBox(
                height: context.height -
                    kBottomNavigationBarHeight -
                    kToolbarHeight -
                    MediaQuery.paddingOf(context).top,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12.0, vertical: 10.0),
                  child: Form(
                    key: controller.logInformKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        10.h.verticalSpace,
                        Center(
                          child: Text(
                            "Sign in",
                            style: outrequeBoldStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 26.sp,
                              color: DynamicColors.greenColor,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        10.h.verticalSpace,
                        Center(
                          child: Text(
                            "Welcome Back!",
                            style: outrequeMediumStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 22.sp,
                                color: DynamicColors.whiteColor),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        15.h.verticalSpace,
                        Center(
                          child: Text(
                            "Log in to access your Circle and stay connected.",
                            style: outrequeRegularStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 16.sp,
                              color: DynamicColors.whiteColor.withOpacity(.80),
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        40.h.verticalSpace,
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
                              textInputType: TextInputType.emailAddress,
                              textEditingController: controller.emailController,
                              focusNode: emailfocusNode,
                              textInputAction: TextInputAction.next,
                              hintText: UserSingleton().isUser
                                  ? "Enter your email address"
                                  : "Full Name",
                              onFieldSubmitted: (onFieldSubmitted) {
                                FocusScope.of(context)
                                    .requestFocus(passwordfocusNode);
                              },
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
                              "Password",
                              style: outrequeMediumStyle(
                                fontSize: 18.sp,
                                color: DynamicColors.whiteColor,
                              ),
                            ),
                            10.h.verticalSpace,
                            TextFormFieldComponent(
                              textInputType: TextInputType.visiblePassword,
                              isObsecure: controller.isObsecure,
                              suffixIcon: IconButton(
                                  onPressed: () {
                                    controller.setObsecure();
                                  },
                                  icon: Icon(
                                    controller.isObsecure
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: DynamicColors.whiteColor,
                                  )),
                              textEditingController:
                                  controller.passwordController,
                              focusNode: passwordfocusNode,
                              textInputAction: TextInputAction.done,
                              hintText: "Enter your password",
                              validator: (value) {
                                if (value != null && value.isEmpty) {
                                  return "Please enter a password.";
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                        Align(
                          alignment: Alignment.topRight,
                          child: TextButton(
                            onPressed: () {
                              Get.toNamed(Routes.forgotPasswordScreen);
                            },
                            child: Text("Forgot Password?",
                                style: outrequeMediumStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16.sp,
                                  color: DynamicColors.newWhiteColor,
                                )),
                          ),
                        ),
                        const Spacer(),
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
                          height: 20.h,
                        ),
                        const SocialButtons(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: RichText(
                        text: TextSpan(children: [
                      TextSpan(
                          text: "Don't have an account? ",
                          style: outrequeMediumStyle(
                            fontSize: 14.sp,
                            color: DynamicColors.newWhiteColor,
                          )),
                      TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              // Navigate to Sign Up
                              Get.offAllNamed(Routes.signUpScreen);
                            },
                          text: "Sign Up",
                          style: outrequeMediumStyle(
                            fontSize: 14.sp,
                            color: DynamicColors.greenColor,
                          )),
                    ])),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  CustomButton(
                    title: "Sign in",
                    onPressed: () {
                      // Get.offAllNamed(Routes.entryPointScreen);
                      final validate =
                          controller.logInformKey.currentState!.validate();
                      if (!validate) {
                        BotToast.showText(
                            text:
                                "Please fill in all required fields correctly.");
                      } else {
                        controller.loginApi(signApiRepository: getIt());
                      }
                    },
                    btnColor: DynamicColors.greenColor,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
