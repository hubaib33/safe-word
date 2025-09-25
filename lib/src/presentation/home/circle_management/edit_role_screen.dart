import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

class EditRoleScreen extends StatefulWidget {
  const EditRoleScreen({super.key});

  @override
  State<EditRoleScreen> createState() => _EditRoleScreenState();
}

class _EditRoleScreenState extends State<EditRoleScreen> {
  List<String> myRoleName = ["Mom", "Dad", "Son/Daughter", "Grandparent"];

  String selectedName = "Mom";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: const ContainerHeader(title: "My role"),
            ),
            Padding(
                padding: const EdgeInsets.only(
                    left: 20.0, top: 10.0, right: 20.0, bottom: 10),
                child: Column(
                  children: [
                    SizedBox(
                      width: 310.w,
                      child: Text(
                        "What’s your role in the Extended",
                        style: outrequeRegularStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 19.sp,
                          color: DynamicColors.whiteColor,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      "Family Circle?",
                      style: outrequeMediumStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 19.sp,
                        color: DynamicColors.whiteColor,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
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
                )),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        bottom: Platform.isIOS ? true : false,
        child: Container(
          margin: const EdgeInsets.all(8.0),
          child: CustomButton(
            title: "Save",
            onPressed: () {
              Get.back();
            },
            btnColor: DynamicColors.greenColor,
          ),
        ),
      ),
    );
  }
}
