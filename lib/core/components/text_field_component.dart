import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

typedef Validator = String? Function(String? value)?;
typedef OnChange = void Function(String onChanged)?;
typedef OnFieldSubmitted = void Function(String onFieldSubmitted)?;

class TextFormFieldComponent extends StatefulWidget {
  final InputBorder? border,
      focusedBorder,
      disabledBorder,
      enabledBorder,
      errorBorder;
  final String? hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final BorderSide? borderSide;
  final Color? fillColor;
  final TextEditingController? textEditingController;
  final bool? isTransparentBorder;
  final bool? showBorder;
  final Validator validator;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final OnChange? onChange;
  final OnFieldSubmitted? onFieldSubmitted;
  final bool isObsecure;
  final TextInputType? textInputType;
  final TextStyle? style, hintStyle;
  final bool isCollapsed, isDense;
  final Color? cursorColor;
  final int? maxLines;
  final EdgeInsetsGeometry? contentPadding;
  final void Function()? onTap;
  final bool enabled;
  final bool readOnly;
  const TextFormFieldComponent({
    super.key,
    this.border,
    this.focusedBorder,
    this.disabledBorder,
    this.enabledBorder,
    this.errorBorder,
    this.hintText,
    this.prefixIcon,
    this.hintStyle,
    this.suffixIcon,
    this.borderSide,
    this.fillColor,
    this.textEditingController,
    this.isTransparentBorder,
    this.showBorder,
    this.validator,
    this.focusNode,
    this.textInputAction,
    this.onChange,
    this.onFieldSubmitted,
    this.isObsecure = false,
    this.textInputType,
    this.style,
    this.isCollapsed = false,
    this.isDense = false,
    this.cursorColor,
    this.maxLines = 1,
    this.contentPadding,
    this.enabled = true,
    this.onTap,
    this.readOnly =false
  });

  @override
  State<TextFormFieldComponent> createState() => _TextFormFieldComponentState();
}

class _TextFormFieldComponentState extends State<TextFormFieldComponent> {
  late final FocusNode focusNode = widget.focusNode ?? FocusNode();
  bool _isfocus = false;

  @override
  void initState() {
    super.initState();

    focusNode.addListener(
      () {
        setState(() {
          _isfocus = focusNode.hasFocus;
        });
      },
    );
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: widget.isObsecure,
      maxLines: widget.maxLines,
      onFieldSubmitted: widget.onFieldSubmitted,
      onChanged: widget.onChange,
      focusNode: focusNode,
      textInputAction: widget.textInputAction,
      controller: widget.textEditingController,
      validator: widget.validator,
      keyboardType: widget.textInputType,
      cursorColor: widget.cursorColor,
      style: widget.style,
      readOnly: widget.readOnly,
      onTap: widget.onTap,
      decoration: InputDecoration(
        isDense: widget.isDense,
        isCollapsed: widget.isCollapsed,
        hintStyle: widget.hintStyle ??
            outrequeLightStyle(
              fontWeight: FontWeight.w300,
              fontSize: 16.sp,
              color: DynamicColors.whiteColor,
            ),
        contentPadding: widget.contentPadding,
        filled: true,
        fillColor: widget.fillColor ??
            (_isfocus == true
                ? DynamicColors.blackColor.withOpacity(0.21)
                : DynamicColors.whiteColor.withOpacity(0.21)),
        hintText: widget.hintText ?? "",
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.suffixIcon,
        enabled: widget.enabled,
        border: widget.border ??
            OutlineInputBorder(
                borderRadius: BorderRadius.circular(50.0),
                borderSide: widget.borderSide ?? BorderSide.none),
        focusedBorder: widget.focusedBorder ??
            OutlineInputBorder(
                borderRadius: BorderRadius.circular(50.0),
                borderSide: widget.borderSide ??
                    BorderSide(
                      color: DynamicColors.greenColor,
                    )),
        disabledBorder: widget.disabledBorder ??
            OutlineInputBorder(
                borderRadius: BorderRadius.circular(50.0),
                borderSide: widget.borderSide ?? BorderSide.none),
        enabledBorder: widget.enabledBorder ??
            OutlineInputBorder(
                borderRadius: BorderRadius.circular(50.0),
                borderSide: widget.borderSide ?? BorderSide.none),
        errorBorder: widget.errorBorder ??
            OutlineInputBorder(
                borderRadius: BorderRadius.circular(50.0),
                borderSide: widget.borderSide ?? BorderSide.none),
      ),
    );
  }
}
