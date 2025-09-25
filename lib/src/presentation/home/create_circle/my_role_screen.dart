import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/routes/app_route_name.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

class MyRoleScreen extends StatefulWidget {
  const MyRoleScreen({super.key});

  @override
  State<MyRoleScreen> createState() => _MyRoleScreenState();
}

class _MyRoleScreenState extends State<MyRoleScreen> {
  List<String> myRoleName = [
    "Mom",
    "Dad",
    "Son/Daughter",
    "Grandparent",
    "Name here"
  ];
  String selectedName = "Mom";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: const ContainerHeader(title: "My role"),
            ),
            Expanded(
                child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 20.0, top: 0.0, right: 20.0, bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    20.h.verticalSpace,
                    ...myRoleName.map((data) {
                      return ListTile(
                          splashColor: Colors.transparent,
                          onTap: () {
                            setState(() {
                              selectedName = data;
                            });
                          },
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                            padding: const EdgeInsets.all(1.5),
                            width: 20.w,
                            height: 20.h,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: DynamicColors.greenColor)),
                            child: Container(
                              decoration: BoxDecoration(
                                color:
                                    selectedName == data ? Colors.white : null,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                          title: Text(
                            data,
                            style: outrequeMediumStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w500,
                              color: DynamicColors.whiteColor,
                            ),
                          ));
                    })
                  ],
                ),
              ),
            ))
          ],
        ),
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.all(10.0),
        child: CustomButton(
          title: "Next",
          onPressed: () {
            Get.offAllNamed(Routes.entryPointScreen);
          },
          btnColor: DynamicColors.greenColor,
        ),
      ),
    );
  }
}
