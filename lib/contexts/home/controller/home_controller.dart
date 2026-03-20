import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:get/get.dart';
import 'package:suite14/contexts/home/api/home_api.dart';
import 'package:suite14/core/model/games_type_model.dart';
import 'package:suite14/routes/app_pages.dart';

class HomeController extends GetxController {
  ///LISTA DE TIPOS DE JOGOS
  List<GamesTypeModel> listGames = [];

  ///LISTA DE JOGOS SELECIONADOS
  // List<int> listIdsSelecteds = [];
  int listIdsSelecteds = 0;

  bool isLoading = true;
  bool isLoadingButton = false;

  ///FUNÇÃO PARA BUSCAR NA API A LISTA DE TIPOS DE JOGOS
  Future<List<GamesTypeModel>> getModelitis() async {
    List<GamesTypeModel> getlistGames = [];
    getlistGames = await HomeApi().games();

    return getlistGames;
  }

  final CountDownController countDownController = CountDownController();

  ///FUNÇÃO PARA SETAR NA LISTA A LISTA QUE FOI PEGA NA API
  setListmodalities() async {
    isLoading = true;
    update();
    listGames = await getModelitis();
    update();
    isLoading = false;
    update();
  }

  ///FUNÇÃO UTILIZADA PARA ADICIONAR OU REMOVER A SELEÇÃO DO USUÁRIO
  selectedGamesType(int value) {
    listIdsSelecteds = value;
    // if (listIdsSelecteds.contains(value)) {
    //   listIdsSelecteds.remove(value);
    // } else {
    //   listIdsSelecteds.add(value);
    // }

    update();
  }

  createPartida() async {
    isLoadingButton = true;
    update();
    bool success;
    int created = await HomeApi().cratePatida();
    if (created != 0) {
      String a =
          listIdsSelecteds.toString().replaceAll('[', '').replaceAll(']', '');

      success = await HomeApi().registerGames(ids: a, partidaId: created);
      if (success) {
        isLoadingButton = false;
        update();
        Get.toNamed('${AppRoutes.categories}?ids=$a&partidaId=$created');
      }
    }
    isLoadingButton = false;
    update();
  }

  @override
  void onInit() async {
    await setListmodalities();
    super.onInit();
  }
}
