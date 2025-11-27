import 'package:flutter/cupertino.dart';

class SizeConfig {
  static MediaQueryData? _mediaQueryData;
  static double width = 0;
  static double height = 0;

  SizeConfig(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    height = _mediaQueryData!.size.height;
    width = _mediaQueryData!.size.width;
  }
}

double getScreenHeight(double inheight) {
  return SizeConfig.height * inheight / 896;
}

double getScreenWidth(double inwidth) {
  return SizeConfig.width * inwidth / 414;
}

double getResponsiveFontSize(double fontSize) {
  return fontSize * SizeConfig.width / 414;
}

double getResponsivePadding() {
  return 20.0 * SizeConfig.width / 414;
}
