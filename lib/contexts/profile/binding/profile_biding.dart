import 'package:get/get.dart';
import 'package:suite14/contexts/profile/controller/profile_controller.dart';
import 'package:suite14/core/controller/main_controller.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MainController(), permanent: true);
    Get.put(ProfileController());
  }
}
