import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/main.dart';
import 'package:safe_word/src/controller/auth_controller.dart';

class DeleteCircleMemberScreen extends StatefulWidget {
  const DeleteCircleMemberScreen({super.key});

  @override
  State<DeleteCircleMemberScreen> createState() =>
      _DeleteCircleMemberScreenState();
}

class _DeleteCircleMemberScreenState extends State<DeleteCircleMemberScreen>
    with SingleTickerProviderStateMixin {
  late AuthController authController;
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;
  bool isSelect = false;

  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<AuthController>()) {
      authController = Get.find<AuthController>();
    } else {
      authController = Get.put(AuthController());
    }

    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 400));
    _expandAnimation =
        CurvedAnimation(parent: _animationController, curve: Curves.easeInOut);
  }

  void isSelected() {
    setState(() {
      isSelect = !isSelect;
      if (isSelect == true) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  void dispose() {
    super.dispose();
    _animationController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
          child: Stack(
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(
              left: 10,
            ),
            child: ContainerHeader(title: "Delete Member"),
          ),
          Padding(
            padding: EdgeInsets.only(
                left: 20.0, top: 120.0.h, right: 20.0, bottom: 10),
            child: ListView.builder(
              itemBuilder: (context, index) {
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    width: 50.w,
                    height: 50.w,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image:
                            DecorationImage(image: NetworkImage(dummyProfile))),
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
                  trailing: Transform.scale(
                    scale: 1.1,
                    child: Checkbox(
                      value: index == 1 ? true : false,
                      onChanged: (value) {},
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3.0)),
                      activeColor: DynamicColors.greenColor,
                      checkColor: DynamicColors.primaryColor,
                      side:
                          BorderSide(color: DynamicColors.greenColor, width: 2),
                    ),
                  ),
                );
              },
              itemCount: 2,
            ),
          ),

          // Todo  Drop Down of Mark Family
          Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                    left: 20.0, top: 70.0.h, right: 20.0, bottom: 10),
                child: GetBuilder<AuthController>(builder: (controller) {
                  return SafeArea(
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              isSelected();
                            },
                            child: SizedBox(
                              width: 157.h,
                              height: 44.w,
                              child: Card(
                                elevation: 8,
                                color: DynamicColors.whiteColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50.r),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Text(
                                      "Mark Family",
                                      style: outrequeBoldStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w700,
                                        color: DynamicColors.blackColor,
                                      ),
                                    ),
                                    TweenAnimationBuilder(
                                      tween: Tween<double>(
                                          begin: 0, end: isSelect ? 3.14 : 0),
                                      duration:
                                          const Duration(milliseconds: 300),
                                      builder: (context, angle, child) {
                                        return Transform.rotate(
                                          angle: angle,
                                          child: Icon(
                                            Icons.keyboard_arrow_down,
                                            color: DynamicColors.blackColor,
                                          ),
                                        );
                                      },
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
              SizeTransition(
                sizeFactor: _expandAnimation,
                child: Container(
                  padding: const EdgeInsets.all(12.0),
                  margin: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.0.r),
                    color: Colors.white,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 12.0.w, vertical: 5.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50.0.r),
                          color: DynamicColors.primaryColor.withOpacity(0.2),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40.w,
                              height: 40.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: DynamicColors.greenColor,
                                ),
                                color: DynamicColors.whiteColor,
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  ImageString.checkLogoImage,
                                  width: 20,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Center(
                              child: Text(
                                "Mark Family",
                                style: outrequeBoldStyle(
                                  fontWeight: FontWeight.w700,
                                  color: DynamicColors.blackColor,
                                  fontSize: 18.sp,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      10.h.verticalSpace,
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: 12.0.w, vertical: 5.h),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50.0.r),
                          color: DynamicColors.primaryColor.withOpacity(0.2),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40.w,
                              height: 40.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: DynamicColors.greenColor,
                                    width: 2.0),
                                color: DynamicColors.whiteColor,
                              ),
                            ),
                            SizedBox(
                              width: 10.w,
                            ),
                            Center(
                              child: Text(
                                "Office Friends",
                                style: outrequeBoldStyle(
                                  fontWeight: FontWeight.w700,
                                  color: DynamicColors.blackColor,
                                  fontSize: 18.sp,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      10.h.verticalSpace,
                    ],
                  ),
                ),
              ),
            ],
          )
        ],
      )),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(20.0),
        child: CustomButton(
          title: "Delete",
          onPressed: () {
            Get.back();
          },
          btnColor: DynamicColors.redColor,
          textColor: DynamicColors.whiteColor,
        ),
      ),
    );
  }
}
