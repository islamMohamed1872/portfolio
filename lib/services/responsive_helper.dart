import 'package:flutter/material.dart';

class Responsive {
  static bool isMobile(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final shortestSide = size.shortestSide;
    final width = size.width;

    // On web/desktop, use width to avoid misclassification
    if (width > 1024) return false;
    return shortestSide < 600;
  }

  static bool isTablet(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final shortestSide = size.shortestSide;
    final width = size.width;

    // Use shortestSide for actual tablet detection on mobile devices
    return (shortestSide >= 600 && shortestSide < 1024) && width < 1024;
  }

  static bool isDesktop(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= 1024; // solid threshold for web/desktop
  }
}
