import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/extension/media_query_extension.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/services/storage/local_storage.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/constant.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';

import '../../../../main.dart';

class OnboardScreen extends StatefulWidget {
  const OnboardScreen({super.key});

  @override
  State<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends State<OnboardScreen> {
  late AuthController _authController;
  @override
  void initState() {
    super.initState();
    _authController = Get.find<AuthController>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GetBuilder<AuthController>(builder: (controller) {
        return Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                  gradient: LinearGradient(
                colors: [Colors.black, Colors.black],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              )),
              child: PageView(
                controller: _authController.pageController,
                onPageChanged: (value) {
                  _authController.setCurrentIndex = value;
                },
                children: const [
                  Onboard1(),
                  Onboard2(),
                  Onboard3(),
                ],
              ),
            ),

            if (!controller.isSkip)
              // Todo Skip Button
              GestureDetector(
                onTap: () async {
                  if (controller.isSkip) {
                    Get.toNamed(Routes.selectedScreen);
                  } else {
                    _authController.pageController.animateToPage(
                        _authController.onBoardModelList.length - 1,
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut);
                  }
                },
                child: Align(
                  alignment: Alignment.topRight,
                  child: SafeArea(
                      child: Container(
                    margin: EdgeInsets.only(right: 15.w, top: 10.h),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15.0, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50.0),
                      color: DynamicColors.whiteColor,
                    ),
                    child: Text("Skip",
                        style: outrequeMediumStyle(
                          color: DynamicColors.darkGreenColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                        )),
                  )),
                ),
              ),

            // Todo Indicator
            Positioned(
              bottom: 15.h,
              left: 0,
              right: 0,
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.0.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          ...List.generate(
                              _authController.onBoardModelList.length, (index) {
                            return Container(
                              margin: EdgeInsets.only(right: 8.w),
                              width: 10.w,
                              height: 10.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _authController.currentIndex == index
                                    ? DynamicColors.lightWhiteColor
                                    : DynamicColors.lightWhiteColor
                                        .withOpacity(0.40),
                              ),
                            );
                          }),
                        ],
                      ),
                      10.verticalSpace,
                      Text(
                        _authController
                            .onBoardModelList[_authController.currentIndex]
                            .title,
                        style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 26.sp,
                            color: DynamicColors.whiteColor),
                      ),
                      10.verticalSpace,
                      Text(
                        _authController
                            .onBoardModelList[_authController.currentIndex]
                            .description,
                        style: outrequeBlackStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 18.sp,
                            color: DynamicColors.whiteColor),
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                      ),
                      10.verticalSpace,
                      CustomButton(
                        title: controller.isSkip ? "Start" : "Next",
                        onPressed: () async {
                          if (controller.isSkip) {
                            await LocalStorage().setValue(isFirstTime, "true");
                            Get.toNamed(Routes.selectedScreen);
                          } else {
                            _authController.pageController.nextPage(
                                duration: const Duration(milliseconds: 500),
                                curve: Curves.easeInOut);
                          }
                        },
                        btnColor: DynamicColors.greenColor,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

class Onboard1 extends StatelessWidget {
  const Onboard1({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            DynamicColors.greenColor,
            DynamicColors.greenColor.withOpacity(0.5),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomCenter,
          stops: const [0.1, 0.9],
        ),
      ),
      child: Stack(
        children: [
          // Background Image

          // SvgPicture.asset(
          //   "assets/images/svg/onboard1.svg",
          //   alignment: Alignment.topCenter,
          //   fit: BoxFit.cover,
          // ),
          Image.asset(
            "assets/images/png/Home.png",
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),

          // Black Gradient Overlay with BackdropFilter
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.black12, Colors.black45],
                begin: Alignment.topRight,
                end: Alignment.bottomRight,
                stops: [0.65, 1],
              ),
            ),
          ),
          // Transform.scale(
          //     scale: .7,
          //     child: ClipRRect(
          //         borderRadius: BorderRadius.circular(12),
          //         child: const HomeScreen())),
        ],
      ),
    );
  }
}

class Onboard2 extends StatelessWidget {
  const Onboard2({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: DynamicColors.primaryColor,
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: context.screenHeight * .20,
              right: 0,
              left: 0,
            ),
            child: Center(
              child: SvgPicture.asset(
                ImageString.onBoardImage2,
                width: context.width,
                // height: context.screenHeight * .85,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top: context.screenHeight * .25,
            child: SvgPicture.asset(
              ImageString.onBoard2SosImage,
              height: context.screenHeight * .35,
            ),
          ),
          Positioned(
            left: 0,
            right: -context.screenWidth * .2,
            top: context.screenHeight * .20,
            child: Image.asset(
              ImageString.saraImage,
              height: context.screenHeight * .35,
            ),
          ),
          Positioned(
            right: 0,
            left: -context.screenWidth * .55,
            top: context.screenHeight * .50,
            child: Image.asset(
              ImageString.meImage,
              height: context.screenHeight * .35,
            ),
          ),
          Positioned(
            left: 0,
            right: -context.screenWidth * .50,
            top: context.screenHeight * .6,
            child: Image.asset(
              ImageString.andersonImage,
              height: context.screenHeight * .35,
            ),
          ),
        ],
      ),
    );
  }
}

class Onboard3 extends StatelessWidget {
  const Onboard3({super.key});
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Stack(
          children: [
            Image.asset(
              ImageString.onBoardImage3,
              fit: BoxFit.cover,
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,
            ),
            Positioned(
              top: context.screenHeight * .5,
              left: context.screenWidth * .3,
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      width: 3,
                      color: DynamicColors.whiteColor.withOpacity(.76),
                    ),
                    image: DecorationImage(image: NetworkImage(dummyProfile))),
              ),
            ),
            Positioned(
              top: context.screenHeight * .45,
              right: context.screenWidth * .3,
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      width: 3,
                      color: DynamicColors.whiteColor.withOpacity(.76),
                    ),
                    image: DecorationImage(image: NetworkImage(dummyProfile))),
              ),
            ),
          ],
        ),
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.black12, Colors.black45],
              begin: Alignment.topRight,
              end: Alignment.bottomRight,
              stops: [0.65, 1],
            ),
          ),
        ),
      ],
    );
  }
}
