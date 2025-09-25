import 'package:flutter/material.dart';

class SelectPlaceWidget extends StatelessWidget {
  /// Name of the selected place
  final String? locationName;

  /// Formatted address of the selected place
  final String? formattedAddress;

  /// Text that has to be shown on the select action button
  final String? actionText;

  /// Optional void call back of the button
  final VoidCallback? onTap;

  final TextStyle? locationNameStyle;
  final TextStyle? formattedAddressStyle;
  final Widget? actionChild;

  const SelectPlaceWidget({
    super.key,
    this.locationName,
    required this.onTap,
    this.formattedAddress,
    this.actionText,
    this.locationNameStyle,
    this.formattedAddressStyle,
    this.actionChild,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: actionText != null
          ? SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: onTap,
                style: ElevatedButton.styleFrom(
                    elevation: 5.0, backgroundColor: const Color(0xff19E67C)),
                child: Center(
                  child: actionChild ??
                      Text(
                        actionText!,
                        style: const TextStyle(
                          color: Color(0xff1E1E1E),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                ),
              ),
            )
          : const SizedBox(),
    );
  }
}
   // if (locationName != null)
          //   Text(
          //     locationName!,
          //     style: locationNameStyle ?? const TextStyle(fontSize: 16),
          //   ),
          // if (formattedAddress != null)
          //   Text(
          //     formattedAddress!,
          //     style: formattedAddressStyle ??
          //         const TextStyle(
          //           color: Colors.grey,
          //           fontSize: 14,
          //         ),
          //   ),
          // if (actionText != null)
          //   const SizedBox(
          //     height: 12.0,
          //   ),