import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StatusPaymentController extends GetxController
    with GetTickerProviderStateMixin {
  AnimationController? animationController;
  Animation<double>? animation;

  @override
  void onInit() {
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    animation = CurvedAnimation(
      parent: animationController!,
      curve: Curves.easeIn,
    );
    animationController!.forward();
    super.onInit();
  }
}
