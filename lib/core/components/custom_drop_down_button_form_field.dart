
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

class CustomDropDownButtonFormField extends StatelessWidget {
  final String? labelText;
  final List<DropdownMenuItem>? items;
  const CustomDropDownButtonFormField({
    super.key,
    this.labelText,
    this.items
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      decoration: InputDecoration(
        labelText: labelText?? "Select a here",
        labelStyle: outrequeLightStyle(
          fontWeight: FontWeight.w300,
          fontSize: 16.sp,
          color: DynamicColors.whiteColor,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        filled: true,
        fillColor: DynamicColors.whiteColor.withOpacity(0.21),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50.0),
            borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50.0),
            borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50.0),
            borderSide: BorderSide.none),
        disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50.0),
            borderSide: BorderSide.none),
      ),
      icon: Icon(
        Icons.keyboard_arrow_down_sharp, // Change the dropdown icon
        color: DynamicColors.whiteColor, // Change the icon color
        size: 24.sp, // Change the icon size
      ),
      items: items?? [],
      onChanged: (value) {},
    );
  }
}
