import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/image_string.dart';
import 'package:safe_word/core/utils/styles.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final Color? btnColor;
  final VoidCallback onPressed;
  final double? height, width;
  final bool showIcon;
  final Widget? icon;
  final Color? textColor;
  final bool? leftAlign;
  const CustomButton({
    super.key,
    required this.title,
    required this.onPressed,
    this.btnColor,
    this.height,
    this.width,
    this.showIcon = false,
    this.icon,
    this.textColor,
    this.leftAlign = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height ?? 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
            elevation: 5.0,
            backgroundColor: btnColor ?? DynamicColors.whiteColor),
        child: showIcon
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (leftAlign == false) ...[
                    icon ?? SvgPicture.asset(ImageString.pinLogoImage),
                    10.horizontalSpace,
                  ],
                  Text(title,
                      style: outrequeMediumStyle(
                        color: DynamicColors.blackColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      )),
                  if (leftAlign == true) ...[
                    10.horizontalSpace,
                    icon ?? SvgPicture.asset(ImageString.pinLogoImage),
                  ]
                ],
              )
            : Center(
                child: Text(title,
                    style: outrequeMediumStyle(
                      color: textColor ?? DynamicColors.blackColor,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    )),
              ),
      ),
    );
  }
}
