import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safe_word/core/components/container_header.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

class TermsAndConditionScreen extends StatelessWidget {
  const TermsAndConditionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
          child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 10.w),
            child: const ContainerHeader(title: "Terms & Conditions"),
          ),
          10.verticalSpace,
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding:
                    const EdgeInsets.only(left: 20.0, right: 20.0, bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 361.w,
                      child: RichText(
                          text: TextSpan(children: [
                        TextSpan(
                            text: "What is ",
                            style: outrequeMediumStyle(
                                fontSize: 40.sp,
                                fontWeight: FontWeight.w500,
                                color: DynamicColors.whiteColor)),
                        TextSpan(
                            text: "Lorem ",
                            style: outrequeMediumStyle(
                                fontSize: 40.sp,
                                fontWeight: FontWeight.w500,
                                color: DynamicColors.greenColor)),
                        TextSpan(
                            text: "Ipsum? ",
                            style: outrequeMediumStyle(
                                fontSize: 40.sp,
                                fontWeight: FontWeight.w500,
                                color: DynamicColors.greenColor)),
                      ])),
                    ),
                    20.h.verticalSpace,
                    SizedBox(
                      width: 361.w,
                      child: Text(
                        "is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the",
                        style: outrequeRegularStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: DynamicColors.whiteColor,
                        ),
                      ),
                    ),
                    10.h.verticalSpace,
                    SizedBox(
                      width: 361.w,
                      child: Text(
                        "is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard ",
                        style: outrequeRegularStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: DynamicColors.whiteColor,
                        ),
                      ),
                    ),
                    10.h.verticalSpace,
                    ...List.generate(5, (index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: 10.h),
                        child: Row(
                          children: [
                            Container(
                              width: 10.w,
                              height: 10.w,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: DynamicColors.whiteColor,
                              ),
                            ),
                            10.w.horizontalSpace,
                            Expanded(
                              child: FittedBox(
                                child: Text(
                                  "is simply dummy text of the printing survived",
                                  style: outrequeRegularStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w400,
                                    color: DynamicColors.whiteColor,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            )
                          ],
                        ),
                      );
                    }),
                    20.h.verticalSpace,
                    Text(
                      "Lorem Ipsum?",
                      style: outrequeBoldStyle(
                        fontSize: 40.sp,
                        fontWeight: FontWeight.w700,
                        color: DynamicColors.greenColor,
                      ),
                    ),
                    10.h.verticalSpace,
                    SizedBox(
                      width: 361.w,
                      child: Text(
                        "is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard ",
                        style: outrequeRegularStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w400,
                          color: DynamicColors.whiteColor,
                        ),
                      ),
                    ),
                    10.h.verticalSpace,
                  ],
                ),
              ),
            ),
          )
        ],
      )),
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              Expanded(child: CustomButton(title: "Decline", onPressed: () {})),
              SizedBox(
                width: 10.w,
              ),
              Expanded(
                child: CustomButton(
                  title: "Accept",
                  onPressed: () {},
                  btnColor: DynamicColors.greenColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
