import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suite14/core/controller/main_controller.dart';
import 'package:suite14/core/utils/enuns.dart';

class AppLogo {
  static Widget logoAppHeart({
    double? height = 80,
    double? width = 80,
  }) {
    return SizedBox(
      height: height,
      width: width,
      child: Image.asset('assets/images/logo.png',),
    );
  }

  static Widget logoDrinking({
    double? height = 80,
    double? width = 80,
  }) {
    return SizedBox(
      height: height,
      width: width,
      child: Image.asset('assets/images/logoBebidas.webp'),
    );
  }

  static Widget logoDistancia({
    double? height = 120,
    double? width = 120,
  }) {
    return SizedBox(
      height: height,
      width: width,
      child: Image.asset('assets/images/aDistancia3.png'),
    );
  }

  static Widget logoSuiteGameAppCard({
    double? height = 80,
    double? width = 80,
    required SuiteGame suiteGame,
  }) {
    switch (suiteGame) {
      case SuiteGame.bebidas:
        return logoDrinking(width: width, height: height);
      case SuiteGame.casais:
        return logoAppHeart(width: width, height: height);
      case SuiteGame.todos:
        return logoAppHeart(width: width, height: height);
      case SuiteGame.km:
        return logoDistancia(width: width, height: height);
    }
  }

  static Widget suiteGameApp({
    double? height = 80,
    double? width = 80,
  }) {
    switch (Get.find<MainController>().suiteGame) {
      case SuiteGame.bebidas:
        return logoDrinking(width: width, height: height);
      case SuiteGame.casais:
        return logoAppHeart(width: width, height: height);
      case SuiteGame.todos:
        return logoAppHeart(width: width, height: height);
      case SuiteGame.km:
        return logoDistancia(width: width, height: height);
    }
  }
}
