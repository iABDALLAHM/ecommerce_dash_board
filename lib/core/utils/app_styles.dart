import 'package:flutter/material.dart';

abstract class AppStyles {
  static TextStyle textStyle13SemiBold = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
  );
  static TextStyle textStyle11SemiBold = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
  );
  static TextStyle textStyle13Regular = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
  );
  static TextStyle textStyle16Regular = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );
  static TextStyle textStyle13Bold = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
  );
  static TextStyle textStyle23Bold = TextStyle(
    fontSize: 23,
    fontWeight: FontWeight.w700,
  );
  static TextStyle textStyle16Bold = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
  );
  static TextStyle textStyle16SemiBold = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );
  static TextStyle textStyle19Bold = TextStyle(
    fontSize: 19,
    fontWeight: FontWeight.w700,
  );
}

// scale Factor for each platform
// responsive font size
// (min , max)

double getResponsiveFontSize({
  required double baseFontSize,
  required BuildContext context,
}) {
  double scaleFactor = getScaleFactor(context: context);
  double responsiveFontSize = baseFontSize * scaleFactor;
  double lowerLimit = baseFontSize * .8;
  double upperLimit = baseFontSize * 1.2;
  print(
    "base font Size $baseFontSize ,lowerLimit = $lowerLimit ,upperLimit =  $upperLimit ,responsive fontSize $responsiveFontSize   ,final fontSize ${responsiveFontSize.clamp(lowerLimit, upperLimit)}",
  );
  return responsiveFontSize.clamp(lowerLimit, upperLimit);
}

double getScaleFactor({required BuildContext context}) {
  double width = MediaQuery.sizeOf(context).width;
  if (width < 600) {
    return width / 400;
  } else if (width < 900) {
    return width / 700;
  } else {
    return width / 1000;
  }
}
