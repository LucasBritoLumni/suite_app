import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:suite14/contexts/modalities/api/modalities_api.dart';
import 'package:suite14/contexts/modalities/model/modality_model.dart';
import 'package:suite14/core/controller/main_controller.dart';
import 'package:suite14/routes/app_pages.dart';

class ModalitiesController extends GetxController {
  ///LISTA DE MODALIDADES DE JOGOS
  List<ModalityModel> listModelities = [];

  bool isLoading = true;

  ///FUNÇÃO PARA BUSCAR NA API A LISTA DE MODALIDADES
  Future<List<ModalityModel>> getModelitis() async {
    List<ModalityModel> getlistModalities = [];
    getlistModalities = await ModalitiesApi().modality();

    return getlistModalities;
  }

  ///FUNÇÃO PARA SETAR NA LISTA A LISTA QUE FOI PEGA NA API
  setListmodalities() async {
    isLoading = true;
    update();
    listModelities = await getModelitis();
    update();
    listModelities.sort((a, b) {
      return a.suiteGame == Get.find<MainController>().suiteGame ? 0 : 1;
    });
    isLoading = false;
    update();
  }

  setGameInMemorie({required String key}) async {
    var prefs = await SharedPreferences.getInstance();

    await prefs.setString('key-game', key);
  }

  goToHome({required String key}) async {
    await setGameInMemorie(key: key);
    Get.offAllNamed(AppRoutes.home);
  }

  @override
  void onInit() async {
    await setListmodalities();
    super.onInit();
  }
}
