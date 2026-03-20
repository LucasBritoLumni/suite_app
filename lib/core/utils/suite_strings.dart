import 'package:get/get.dart';
import 'package:suite14/core/controller/main_controller.dart';
import 'package:suite14/core/utils/enuns.dart';

class AppStrings {
  static String suiteGameNumber() {
    switch (Get.find<MainController>().suiteGame) {
      case SuiteGame.todos:
        return 'app14';
      case SuiteGame.casais:
        return 'app69';
      case SuiteGame.bebidas:
        return 'app51';
      default:
        return 'app14';
    }
  }
}
