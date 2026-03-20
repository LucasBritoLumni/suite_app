import 'package:get/get.dart';
import 'package:suite14/core/controller/main_controller.dart';
import 'package:suite14/core/controllers/translation_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MainController(), permanent: true);
    Get.put(TranslationController(), permanent: true);
  }
}
