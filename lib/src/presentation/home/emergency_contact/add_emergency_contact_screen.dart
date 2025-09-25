import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';
import 'package:safe_word/main.dart';

class AddEmergencyContactScreen extends StatefulWidget {
  const AddEmergencyContactScreen({super.key});

  @override
  State<AddEmergencyContactScreen> createState() =>
      _AddEmergencyContactScreenState();
}

class _AddEmergencyContactScreenState extends State<AddEmergencyContactScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> slideTransition;
  late Animation<Offset> slideTransition2;
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));

    slideTransition =
        Tween<Offset>(begin: const Offset(0.0, 1.0), end: Offset.zero).animate(
            CurvedAnimation(
                parent: _animationController, curve: Curves.easeInOut));
    slideTransition2 =
        Tween<Offset>(begin: const Offset(0.0, -5.0), end: Offset.zero).animate(
            CurvedAnimation(
                parent: _animationController, curve: Curves.easeInOut));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _animationController.reverse();
          Future.delayed(const Duration(milliseconds: 200), () {
            Get.back();
          });
        }
      },
      child: Scaffold(
        backgroundColor: DynamicColors.primaryColor,
        body: SafeArea(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: ContainerHeader(
                title: "Emergency Contact",
                onBack: () {
                  _animationController.reverse();
                  Future.delayed(const Duration(milliseconds: 200), () {
                    Get.back();
                  });
                },
              ),
            ),
            10.h.verticalSpace,
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding:
                    const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Circle name",
                      style: outrequeMediumStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w500,
                        color: DynamicColors.whiteColor,
                      ),
                    ),
                    10.h.verticalSpace,
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 10.w, vertical: 15.h),
                      decoration: BoxDecoration(
                          color: DynamicColors.whiteColor,
                          borderRadius: BorderRadius.circular(50.r)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Mark Family",
                            style: outrequeBoldStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                              color: DynamicColors.primaryColor,
                            ),
                          ),
                          Icon(
                            Icons.keyboard_arrow_up_outlined,
                            color: DynamicColors.blackColor,
                          )
                        ],
                      ),
                    ),
                    10.h.verticalSpace,
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        color: DynamicColors.whiteColor,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SlideTransition(
                            position: slideTransition2,
                            child: Text(
                              "Added Members",
                              style: outrequeBoldStyle(
                                fontSize: 22.sp,
                                fontWeight: FontWeight.w700,
                                color: DynamicColors.blackColor,
                              ),
                            ),
                          ),
                          10.h.verticalSpace,
                          ...List.generate(2, (int index) {
                            return ListTile(
                              contentPadding: const EdgeInsets.only(bottom: 10),
                              leading: Container(
                                width: 45.w,
                                height: 45.w,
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
                                      color: DynamicColors.blackColor,
                                    ),
                                  ),
                                  Text(
                                    "infoSara@gmail.com",
                                    style: outrequeLightStyle(
                                      fontWeight: FontWeight.w300,
                                      fontSize: 14.sp,
                                      color: DynamicColors.blackColor,
                                    ),
                                  ),
                                ],
                              ),
                              trailing: Transform.scale(
                                scale: 1.1,
                                child: Checkbox(
                                  value: true,
                                  onChanged: (value) {},
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(3.0)),
                                  activeColor: DynamicColors.primaryColor,
                                  checkColor: DynamicColors.whiteColor,
                                  side: BorderSide(
                                      color: DynamicColors.primaryColor,
                                      width: 2),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ))
          ],
        )),
        bottomNavigationBar: SafeArea(
          child: SlideTransition(
            position: slideTransition,
            child: Container(
              margin: const EdgeInsets.all(8.0),
              child: CustomButton(
                title: "Add",
                onPressed: () {
                  _animationController.reverse();
                  Future.delayed(const Duration(milliseconds: 200), () {
                    Get.back();
                  });
                },
                btnColor: DynamicColors.greenColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
