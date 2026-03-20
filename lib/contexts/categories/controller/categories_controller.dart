import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:suite14/contexts/categories/api/categories_api.dart';
import 'package:suite14/core/components/alerts/alerts.dart';
import 'package:suite14/core/components/logo/logo.dart';
import 'package:suite14/core/components/snackbar/snackbar.dart';
import 'package:suite14/core/components/spacer/suite_spacer.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/model/categories_model.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/routes/app_pages.dart';

class CategoriesController extends GetxController {
  ///LISTA DE CATEGORIAS
  List<CategoriesModel> listCategories = [];

  ///LISTA DE CATEGORIAS SELECIONADOS
  List<int> listIdsSelecteds = [];

  ///LIST GAMES SELECTEDS
  String? idsGames;

  ///ID DA PARTIDA CRIADA
  String? idPartida;

  String? keyGame;

  bool isLoading = true;
  bool isLoadingButton = false;

  String? userPlan;

  ///FUNÇÃO PARA BUSCAR NA API A LISTA DE TIPOS DE JOGOS
  Future<List<CategoriesModel>> getCategories() async {
    List<CategoriesModel> getlistGames = [];
    String a = idsGames!.replaceAll('[', '').replaceAll(']', '');

    getlistGames = await CategoriesApi().categories(ids: a, keyGame: keyGame!);

    return getlistGames;
  }

  ///Função para buscar chave do jogo escolhida na memoria
  Future<bool> getKeyInMemory() async {
    var prefs = await SharedPreferences.getInstance();
    if (prefs.getString('key-game') != null) {
      var u = prefs.getString('key-game')!;
      keyGame = u;
      update();
      return true;
    } else {
      AppSnackBar.warning(
          messageText:
              'Ocorreu um erro, selecione novamente o jogo que gostaria.');
      Get.toNamed(AppRoutes.modalities);
      return false;
    }
  }

  Future<String> getPlanInMemorie() async {
    var prefs = await SharedPreferences.getInstance();
    log('prefs.getString(p-qwe): ${prefs.getString('p-qwe')}');
    if (prefs.getString('p-qwe') != null) {
      var u = prefs.getString('p-qwe');
      print('userPlan: $u');
      userPlan = u;
      update();
      return u!;
    } else {
      userPlan = "FREE";
      update();
      return "FREE";
    }
  }

  ///FUNÇÃO PARA SETAR NA LISTA A LISTA QUE FOI PEGA NA API
  setListCategories() async {
    isLoading = true;
    update();
    listCategories = await getCategories();
    update();
    isLoading = false;
    update();
  }

  ///FUNÇÃO UTILIZADA PARA ADICIONAR OU REMOVER A SELEÇÃO DO USUÁRIO
  selectedGamesType(value) {
    if (listIdsSelecteds.contains(value)) {
      listIdsSelecteds.remove(value);
    } else {
      listIdsSelecteds.add(value);
    }

    update();
  }

  registerCategories() async {
    isLoadingButton = true;
    update();

    bool registred = await CategoriesApi().registerCategories(
        ids: listIdsSelecteds.toString(), partidaId: idPartida!);

    if (registred) {
      isLoadingButton = false;
      update();
      Get.toNamed('${AppRoutes.players}?partidaId=$idPartida');
    }
    isLoadingButton = false;
    update();
  }

  getPopUp() async {
    if (await getPopUpView() == false) {
      AppAlertsDialog.alertOutWidget(
          context: Get.overlayContext,
          widget: Center(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: AppThemes.primaryDarkerest,
              ),
              constraints: const BoxConstraints(maxWidth: 350, maxHeight: 300),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Stack(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AppLogo.suiteGameApp(height: 40, width: 40),
                        AppSpacer.spacerHeight(height: 9),
                        AppText.title(
                            text: 'NOVIDADES!!!', fontSize: 24),
                        AppSpacer.spacerHeight(),
                        AppText.description(
                            textAlign: TextAlign.center,
                            color: AppThemes.white,
                            text:
                                'Agora você pode selecionar mais de um jogo por vez, por exemplo:\n\nSe quer jogar verdade ou desafio, selecione o tipo de desafio e o tipo de verdade que você quiser.\n\nOu então selecione todos os jogos de uma vez!!! VOCÊ QUE MANDA :D'),
                      ],
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: IconButton(
                        icon: const Icon(
                          Icons.close,
                          color: AppThemes.white,
                          size: 33,
                        ),
                        onPressed: () {
                          setPopUpInMemorie();
                          Get.close(0);
                        },
                      ),
                    )
                  ],
                ),
              ),
            ),
          ));
    }
  }

  setPopUpInMemorie() async {
    var prefs = await SharedPreferences.getInstance();

    await prefs.setString('popUpView', "true");
  }

  Future<bool> getPopUpView() async {
    var prefs = await SharedPreferences.getInstance();
    if (prefs.getString('popUpView') != null) {
      var u = prefs.getString('popUpView')!;
      update();
      return u == "true" ? true : false;
    } else {
      return false;
    }
  }

  @override
  void onInit() async {
  
    idsGames = Get.parameters['ids'];
    idPartida = Get.parameters['partidaId'];
    getPopUp();
    await getKeyInMemory();
    await getPlanInMemorie();
    await setListCategories();

    super.onInit();
  }
}
