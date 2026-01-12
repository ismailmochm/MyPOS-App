import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DeviceHelper {
  // Detect apakah device adalah tablet
  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.shortestSide >= 600;
  }

  // Get device type
  static DeviceType getDeviceType(BuildContext context) {
    final shortestSide = MediaQuery.of(context).size.shortestSide;
    if (shortestSide >= 900) {
      return DeviceType.tablet; // Large tablet (landscape)
    } else if (shortestSide >= 600) {
      return DeviceType.tablet;
    } else {
      return DeviceType.mobile;
    }
  }

  // Set portrait orientation (mobile)
  static void setPortraitOnly() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  // Set landscape orientation (tablet)
  static void setLandscapeOnly() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  // Reset to default (both portrait and landscape)
  static void setAllOrientations() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  // Get screen width
  static double getScreenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  // Get screen height
  static double getScreenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  // Get padding/margin based on device
  static EdgeInsets getResponsivePadding(BuildContext context) {
    return isTablet(context)
        ? const EdgeInsets.all(32)
        : const EdgeInsets.all(16);
  }
}

enum DeviceType { mobile, tablet }
