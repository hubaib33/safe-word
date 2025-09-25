import 'package:flutter/material.dart';
import 'package:safe_word/core/utils/colors.dart';


class TextOnImageOne extends StatelessWidget {
  const TextOnImageOne({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 30,
      backgroundColor: DynamicColors.whiteColor,
      child: CircleAvatar(
        radius: 20,
        backgroundColor: DynamicColors.primaryColor,
      ),
    );
  }
}
