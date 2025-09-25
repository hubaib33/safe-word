import 'package:flutter/material.dart';
import 'package:safe_word/core/utils/colors.dart';

class ContainerComponent extends StatelessWidget {
  final double? width, height;
  final Color? color;
  final bool? showRadius;
  final double? radius;
  final Widget child;
  const ContainerComponent({
    super.key,
    this.width,
    this.height,
    this.color,
    this.showRadius,
    this.radius,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: color ?? DynamicColors.greenColor,
        borderRadius: BorderRadius.circular(radius ?? 50.0),
      ),
      child: child,
    );
  }
}
