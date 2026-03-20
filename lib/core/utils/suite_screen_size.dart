import 'package:flutter/material.dart';

class AppScreenSize {
  static bool smallMobile(context) {
    bool screen = MediaQuery.of(context).size.width < 380;
    return screen;
  }

  static bool mediumMobile(context) {
    bool screen = MediaQuery.of(context).size.width > 380 &&
        MediaQuery.of(context).size.width < 450;
    return screen;
  }

  static bool bigMobile(context) {
    bool screen = MediaQuery.of(context).size.width > 450;
    return screen;
  }
}
