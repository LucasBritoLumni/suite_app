import 'package:get/get.dart';
import 'package:suite14/contexts/payment/controller/payment_controller.dart';
import 'package:suite14/contexts/payment/payment_subscription/controller/payment_subscription_controller.dart';



class PaymentBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(PaymentSubscriptionController(), permanent: true);
    Get.put(PaymentController(), permanent: true);
  }
}
