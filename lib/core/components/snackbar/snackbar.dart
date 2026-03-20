import 'package:get/get.dart';
import 'package:suite14/core/themes/suite_themes.dart';

class AppSnackBar {
  static success({required String messageText}) {
    return Get.snackbar('Sucesso', messageText,
        colorText: AppThemes.white, backgroundColor: AppThemes.successRegular);
  }

  static error({required String messageText}) {
    return Get.snackbar('Erro', messageText,
        colorText: AppThemes.white, backgroundColor: AppThemes.errorRegular);
  }

  static warning({required String messageText}) {
    return Get.snackbar('Atenção', messageText,
        colorText: AppThemes.white,
        backgroundColor: AppThemes.warningRegular);
  }
}
