import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/components/text_field_component.dart';
import 'package:safe_word/core/services/session_controller/session_controller.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/core/utils/utils.dart';
import 'package:safe_word/main.dart';
import 'package:safe_word/src/repository/auth/auth_repository.dart';

import '../../../controller/auth_controller.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late AuthController authController;
  FocusNode focusNode = FocusNode();
  bool _isfocus = false;
  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<AuthController>()) {
      authController = Get.find<AuthController>();
    } else {
      authController = Get.put(AuthController());
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadPreviousUserData();
      extractNumber(authController.phonecreateController.text);
    });
    focusNode.addListener(() {
      setState(() {
        _isfocus = focusNode.hasFocus;
      });
    });
  }

  PhoneNumber? numberr = PhoneNumber(isoCode: "US");
  extractNumber(String phone) async {
    PhoneNumber number = await PhoneNumber.getRegionInfoFromPhoneNumber(phone);
    numberr =
        PhoneNumber(phoneNumber: number.phoneNumber, isoCode: number.isoCode);
    setState(() {});
  }

  loadPreviousUserData() async {
    authController.setEditFullName =
        SessionController().userModel.userDetail?.fullName ?? "";

    authController.setEditPhoneNumber =
        SessionController().userModel.userDetail?.phoneNumber ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthController>(builder: (controller) {
      return ModalProgressHUD(
        inAsyncCall: controller.isUserUpdateProfile,
        progressIndicator: Utils.showCircularProgressIndicator(),
        child: PopScope(
          canPop: Platform.isIOS ? true : false,
          onPopInvokedWithResult: (didPop, result) {
            if (!didPop) {
              authController.setEditProfileImage = null;
              Get.back();
            }
          },
          child: Scaffold(
            backgroundColor: DynamicColors.primaryColor,
            body: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 10.w),
                    child: ContainerHeader(
                      title: "Edit Profile",
                      onBack: () {
                        authController.setEditProfileImage = null;
                        Get.back();
                      },
                    ),
                  ),
                  Expanded(
                      child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 20.0, right: 20.0, bottom: 10),
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () async {
                              final XFile? image = await Utils()
                                  .showCameraAndGalleryBottomSheet();
                              if (image != null) {
                                controller.setEditProfileImage = image;
                              }
                            },
                            child: Stack(
                              clipBehavior: Clip.none,
                              alignment: Alignment.center,
                              children: [
                                CircleAvatar(
                                  radius: 70.r,
                                  backgroundColor:
                                      DynamicColors.lightWhiteColor,
                                  backgroundImage: controller
                                              .editProfileImage ==
                                          null
                                      ? (SessionController()
                                                  .userModel
                                                  .userDetail
                                                  ?.profileImage !=
                                              null
                                          ? NetworkImage(
                                              "https://safe-word.gologonow.tech/${SessionController().userModel.userDetail!.profileImage!}")
                                          : NetworkImage(dummyProfile))
                                      : FileImage(File(
                                          controller.editProfileImage!.path)),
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
                                        SvgPicture.asset(
                                            ImageString.uploadImage),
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
                          30.h.verticalSpace,
                          Text(
                            "Change image",
                            style: outrequeMediumStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: DynamicColors.whiteColor,
                            ),
                          ),
                          10.h.verticalSpace,
                          // Todo Full Name
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                " Full Name",
                                style: outrequeMediumStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w500,
                                  color: DynamicColors.whiteColor,
                                ),
                              ),
                              10.h.verticalSpace,
                              TextFormFieldComponent(
                                textEditingController:
                                    controller.editFullNameController,
                                hintText: "Mark andrson",
                              )
                            ],
                          ),
                          10.h.verticalSpace,
                          // Todo Email Address
                          // Column(
                          //   crossAxisAlignment: CrossAxisAlignment.start,
                          //   children: [
                          //     Text(
                          //       "Email Address",
                          //       style: outrequeMediumStyle(
                          //         fontSize: 18.sp,
                          //         fontWeight: FontWeight.w500,
                          //         color: DynamicColors.whiteColor,
                          //       ),
                          //     ),
                          //     10.h.verticalSpace,
                          //     const TextFormFieldComponent(
                          //       hintText: "Enter your email address.",
                          //     )
                          //   ],
                          // ),
                          // 10.h.verticalSpace,
                          // Todo Phone Number
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Phone Number",
                                style: outrequeMediumStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w500,
                                  color: DynamicColors.whiteColor,
                                ),
                              ),
                              10.h.verticalSpace,
                              InternationalPhoneNumberInput(
                                textFieldController:
                                    controller.editPhoneNumberController,
                                focusNode: focusNode,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return validateMobile(value!);
                                  }
                                  return null;
                                },
                                onInputChanged: (PhoneNumber number) async {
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
                                      borderRadius: BorderRadius.circular(50.0),
                                      borderSide: BorderSide.none),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(50.0),
                                      borderSide: BorderSide.none),
                                  enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(50.0),
                                      borderSide: BorderSide.none),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(50.0),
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
                                      borderRadius: BorderRadius.circular(50.0),
                                      borderSide: BorderSide.none),
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(50.0),
                                      borderSide: BorderSide.none),
                                  enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(50.0),
                                      borderSide: BorderSide.none),
                                  focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(50.0),
                                      borderSide: BorderSide.none),
                                ),
                                initialValue: numberr,
                                hintText: "9730627087",
                                formatInput: false,
                                spaceBetweenSelectorAndTextField: 0,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        signed: true, decimal: true),
                                inputBorder: InputBorder.none,
                                onSaved: (PhoneNumber number) {},
                              ),
                              // TextFormFieldComponent(
                              //   textEditingController:
                              //       controller.editPhoneNumberController,
                              //   hintText: "Enter your phone number.",
                              // )
                            ],
                          ),
                          10.h.verticalSpace,
                          // Todo Password
                          // GetBuilder<AuthController>(builder: (controller) {
                          //   return Column(
                          //     crossAxisAlignment: CrossAxisAlignment.start,
                          //     children: [
                          //       Text(
                          //         "Password",
                          //         style: outrequeMediumStyle(
                          //           fontSize: 18.sp,
                          //           fontWeight: FontWeight.w500,
                          //           color: DynamicColors.whiteColor,
                          //         ),
                          //       ),
                          //       10.h.verticalSpace,
                          //       TextFormFieldComponent(
                          //         hintText: "Create a strong password.",
                          //         suffixIcon: IconButton(
                          //             onPressed: () {
                          //               controller.setIsEditObsecure();
                          //             },
                          //             icon: Icon(
                          //               controller.isEditObsecure
                          //                   ? Icons.visibility_off
                          //                   : Icons.visibility,
                          //               color: DynamicColors.whiteColor,
                          //             )),
                          //         isObsecure: controller.isEditObsecure,
                          //       )
                          //     ],
                          //   );
                          // }),
                          // 10.h.verticalSpace,
                          // Todo Confirm Password
                          // GetBuilder<AuthController>(builder: (controller) {
                          //   return Column(
                          //     crossAxisAlignment: CrossAxisAlignment.start,
                          //     children: [
                          //       Text(
                          //         "Confirm Password",
                          //         style: outrequeMediumStyle(
                          //           fontSize: 18.sp,
                          //           fontWeight: FontWeight.w500,
                          //           color: DynamicColors.whiteColor,
                          //         ),
                          //       ),
                          //       10.h.verticalSpace,
                          //       TextFormFieldComponent(
                          //         hintText: "Re-enter your password.",
                          //         suffixIcon: IconButton(
                          //             onPressed: () {
                          //               controller.setIsConfirmEditObsecure();
                          //             },
                          //             icon: Icon(
                          //               controller.isEditConfirmObsecure
                          //                   ? Icons.visibility_off
                          //                   : Icons.visibility,
                          //               color: DynamicColors.whiteColor,
                          //             )),
                          //         isObsecure: controller.isEditConfirmObsecure,
                          //       )
                          //     ],
                          //   );
                          // }),
                          // 10.h.verticalSpace,
                        ],
                      ),
                    ),
                  )),
                ],
              ),
            ),
            bottomNavigationBar:
                GetBuilder<AuthController>(builder: (controller) {
              return SafeArea(
                  child: Container(
                margin: const EdgeInsets.all(8.0),
                child: CustomButton(
                  title: "Update",
                  onPressed: () {
                    controller.updateProfile(getUserUpdateRepository: getIt());
                  },
                  btnColor: DynamicColors.greenColor,
                ),
              ));
            }),
          ),
        ),
      );
    });
  }
}
