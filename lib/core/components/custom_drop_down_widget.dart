import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:safe_word/core/entities/circle_roles_model.dart' as circl;
import 'package:safe_word/core/entities/circle_model.dart' as circle_model;
import 'package:safe_word/core/utils/colors.dart';
import 'package:safe_word/core/utils/styles.dart';

typedef OnChanged = void Function(dynamic onChanged)?;

class CustomDropDownWidget extends StatefulWidget {
  String? hintText;
  final List<dynamic>? data;
  final List<circl.Data>? circle;
  final List<circle_model.Data>? circles;
  final OnChanged onChanged;
  CustomDropDownWidget(
      {super.key,
      this.hintText,
      this.data,
      this.onChanged,
      this.circle,
      this.circles});

  @override
  State<CustomDropDownWidget> createState() => _CustomDropDownWidgetState();
}

class _CustomDropDownWidgetState extends State<CustomDropDownWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;
  bool isSelect = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
    _animationController.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
    _expandAnimation =
        CurvedAnimation(parent: _animationController, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    super.dispose();
    _animationController.dispose();
  }

  void isSelected() {
    if (mounted) {
      setState(() {
        isSelect = !isSelect;
      });
    }

    if (isSelect == true) {
      _animationController.forward();
    } else {
      _animationController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            isSelected();
          },
          child: Container(
            height: 50.h,
            decoration: BoxDecoration(
              color: DynamicColors.whiteColor.withOpacity(0.21),
              borderRadius: BorderRadius.circular(50.0),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.hintText ?? "Select a here",
                    style: outrequeLightStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w300,
                      color: DynamicColors.whiteColor,
                    ),
                  ),
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: isSelect ? 3.14 : 0),
                    duration: const Duration(milliseconds: 300),
                    builder: (context, angle, child) {
                      return Transform.rotate(
                        angle: (widget.data != null ||
                                widget.circle != null ||
                                widget.circles != null)
                            ? angle
                            : 0,
                        child: Icon(
                          Icons.keyboard_arrow_down,
                          color: DynamicColors.whiteColor,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        10.h.verticalSpace,
        if (widget.data != null ||
            widget.circle != null ||
            widget.circles != null)
          SizeTransition(
            sizeFactor: _expandAnimation,
            child: Container(
              padding: const EdgeInsets.all(8.0),
              width: double.infinity,
              decoration: BoxDecoration(
                color: DynamicColors.whiteColor,
                borderRadius: BorderRadius.circular(15.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (widget.data != null)
                    ...widget.data!.map((data) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            widget.hintText = data;
                            isSelected();
                          });
                          if (widget.onChanged != null) {
                            widget.onChanged!(data);
                          }
                        },
                        child: Container(
                          margin: EdgeInsets.only(
                            bottom: 5.h,
                          ),
                          padding: const EdgeInsets.all(5.0),
                          child: Text(
                            data,
                            style: outrequeMediumStyle(
                              fontSize: 16.sp,
                              color: DynamicColors.blackColor,
                            ),
                          ),
                        ),
                      );
                    }),
                  if (widget.circle != null)
                    ...widget.circle!.map((data) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            widget.hintText = data.title;
                            isSelected();
                          });
                          if (widget.onChanged != null) {
                            widget.onChanged!(data);
                          }
                        },
                        child: Container(
                          margin: EdgeInsets.only(
                            bottom: 5.h,
                          ),
                          padding: const EdgeInsets.all(5.0),
                          child: Text(
                            data.title ?? "",
                            style: outrequeMediumStyle(
                              fontSize: 16.sp,
                              color: DynamicColors.blackColor,
                            ),
                          ),
                        ),
                      );
                    }),
                  if (widget.circles != null)
                    ...widget.circles!.map((data) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            widget.hintText = data.name;
                            isSelected();
                          });
                          if (widget.onChanged != null) {
                            widget.onChanged!(data);
                          }
                        },
                        child: Container(
                          margin: EdgeInsets.only(
                            bottom: 5.h,
                          ),
                          padding: const EdgeInsets.all(5.0),
                          child: Text(
                            data.name ?? "",
                            style: outrequeMediumStyle(
                              fontSize: 16.sp,
                              color: DynamicColors.blackColor,
                            ),
                          ),
                        ),
                      );
                    }),
                ],
              ),
            ),
          )
      ],
    );
  }
}
