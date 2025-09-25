import 'package:flutter/material.dart';

class ClipBehavior extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    // Start at top-left
    path.moveTo(0, 0);

    // Define notch width & height
    double notchWidth = 80;
    double notchHeight = 22;
    double notchX = (size.width - notchWidth) / 2;

    // Create left curve to the notch
    path.lineTo(notchX - 10, 0);

    path.quadraticBezierTo(
        notchX - 15, notchHeight, notchX + notchWidth / 15, notchHeight);
    path.lineTo(notchX + notchWidth, notchHeight);
    path.quadraticBezierTo(
        notchX + notchWidth + 15, notchHeight, notchX + notchWidth + 10, 0);

    // Continue to top-right
    path.lineTo(size.width, 0);

    // Right & Bottom Borders
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
