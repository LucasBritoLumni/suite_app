import 'package:get/get.dart';
import 'package:suite14/contexts/home/controller/home_controller.dart';
import 'package:suite14/core/controller/main_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MainController(), permanent: true);
    Get.put(HomeController());
  }
}
