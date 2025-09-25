import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:safe_word/core/components/custom_button.dart';
import 'package:safe_word/core/enums/enums.dart';
import 'package:safe_word/core/routes/routes.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

import '../../../../core/components/container_header.dart';
import '../../../../core/entities/payment_model.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  late final AuthController authController;
  @override
  void initState() {
    super.initState();
    if (Get.isRegistered<AuthController>()) {
      authController = Get.find<AuthController>();
    } else {
      authController = Get.put(AuthController());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DynamicColors.primaryColor,
      body: SafeArea(
          child: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: const ContainerHeader(title: "Payment"),
            ),
            Padding(
              padding: const EdgeInsets.only(
                  left: 20.0, top: 10.0, right: 20.0, bottom: 10),
              child: Column(
                children: [
                  SizedBox(
                    width: 333.w,
                    child: Center(
                      child: Text(
                        "Select the Payment method you want to use,",
                        style: outrequeMediumStyle(
                          fontSize: 19.sp,
                          fontWeight: FontWeight.w500,
                          color: DynamicColors.whiteColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  25.h.verticalSpace,
                  GetBuilder<AuthController>(builder: (controller) {
                    return ListView.separated(
                      shrinkWrap: true,
                      separatorBuilder: (context, index) => SizedBox(
                        height: 10.h,
                      ),
                      itemBuilder: (context, index) {
                        PaymentModel payment = controller.paymentModel[index];
                        return GestureDetector(
                          onTap: () {
                            controller.setPaymentEnum = payment.paymentEnum;
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                color: DynamicColors.whiteColor,
                                borderRadius: BorderRadius.circular(50.0.r)),
                            child: ListTile(
                              leading: Container(
                                width: 60.w,
                                padding: const EdgeInsets.all(8.0),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(50.0.r),
                                    border: Border.all(
                                      color: const Color(0xff3C4043),
                                    )),
                                child: SvgPicture.asset(payment.image),
                              ),
                              title: Text(
                                payment.title,
                                style: outrequeBoldStyle(
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xff3C4043)),
                              ),
                              contentPadding: EdgeInsets.only(left: 10.w),
                              trailing: Radio<PaymentEnum>(
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                activeColor: DynamicColors.primaryColor,
                                fillColor: WidgetStateColor.resolveWith(
                                  (states) {
                                    if (states.contains(WidgetState.selected)) {
                                      return DynamicColors.primaryColor;
                                    }
                                    return const Color(0xffC9C9C9);
                                  },
                                ),
                                value: payment.paymentEnum,
                                groupValue: controller.paymentEnum,
                                onChanged: (PaymentEnum? value) {
                                  if (value != null) {
                                    controller.setPaymentEnum = value;
                                  }
                                },
                              ),
                            ),
                          ),
                        );
                      },
                      itemCount: controller.paymentModel.length,
                    );
                  })
                ],
              ),
            )
          ],
        ),
      )),
      bottomNavigationBar: SafeArea(
        bottom: Platform.isIOS ? true : false,
        child: Container(
          margin: const EdgeInsets.all(8.0),
          child: CustomButton(
            title: "Continue",
            onPressed: () {
              Get.toNamed(Routes.paymentSuccessScreen);
            },
            btnColor: DynamicColors.greenColor,
          ),
        ),
      ),
    );
  }
}
