import 'package:flutter/material.dart';

outrequeMediumStyle(
    {double? fontSize,
    color,
    fontWeight,
    double? latterSpacing,
    context,
    bool underline = false}) {
  return TextStyle(
    fontSize: fontSize ?? 20,
    color: color ?? Theme.of(context).buttonTheme.colorScheme!.surface,
    fontWeight: fontWeight ?? FontWeight.w500,
    fontFamily: 'OutrequeMedium',
    letterSpacing: latterSpacing ?? 0,
    decoration: underline == false ? null : TextDecoration.underline,
  );
}

outrequeRegularStyle(
    {double? fontSize,
    color,
    fontWeight,
    double? latterSpacing,
    context,
    bool underline = false}) {
  return TextStyle(
    fontSize: fontSize ?? 20,
    color: color ?? Theme.of(context).buttonTheme.colorScheme!.surface,
    fontWeight: fontWeight ?? FontWeight.w500,
    fontFamily: 'OutrequeRegular',
    letterSpacing: latterSpacing ?? 0,
    decoration: underline == false ? null : TextDecoration.underline,
  );
}

outrequeLightStyle(
    {double? fontSize,
    color,
    fontWeight,
    double? latterSpacing,
    context,
    bool underline = false}) {
  return TextStyle(
    fontSize: fontSize ?? 20,
    color: color ?? Theme.of(context).buttonTheme.colorScheme!.surface,
    fontWeight: fontWeight ?? FontWeight.w500,
    fontFamily: 'OutrequeLight',
    letterSpacing: latterSpacing ?? 0,
    decoration: underline == false ? null : TextDecoration.underline,
    
  );
  
}

outrequeBoldStyle(
    {double? fontSize,
    color,
    fontWeight,
    double? latterSpacing,
    context,
    bool underline = false}) {
  return TextStyle(
    fontSize: fontSize ?? 20,
    color: color ?? Theme.of(context).buttonTheme.colorScheme!.surface,
    fontWeight: fontWeight ?? FontWeight.w500,
    fontFamily: 'OutrequeBold',
    letterSpacing: latterSpacing ?? 0,
    decoration: underline == false ? null : TextDecoration.underline,
  );
}

outrequeBlackStyle(
    {double? fontSize,
    color,
    fontWeight,
    double? latterSpacing,
    context,
    bool underline = false}) {
  return TextStyle(
    fontSize: fontSize ?? 20,
    color: color ?? Theme.of(context).buttonTheme.colorScheme!.surface,
    fontWeight: fontWeight ?? FontWeight.w500,
    fontFamily: 'OutrequeBlack',
    letterSpacing: latterSpacing ?? 0,
    decoration: underline == false ? null : TextDecoration.underline,
  );
}


validateMobile(String value) {
  String pattern = r'(^(?:[+0]9)?[0-9]{10,12}$)';
  RegExp regExp = RegExp(pattern);
  if (value.isEmpty) {
    return 'Please enter mobile number';
  } else if (!regExp.hasMatch(value)) {
    return 'Please enter valid mobile number';
  }
  return null;
}
