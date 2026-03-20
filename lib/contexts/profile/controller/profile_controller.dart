import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:suite14/contexts/profile/api/profile_api.dart';
import 'package:suite14/core/controller/main_controller.dart';
import 'package:suite14/core/model/user_model.dart';

class ProfileController extends GetxController {
  UserModel? user;

  bool isLoading = true;

  ///Função para saber se o usuário possuí plano premio
  bool userPremium = false;

  ///Fail é utilizado quando qualquer função na tela der problema,
  ///mostra uma tela diferente para o usuário
  bool faill = false;

  ///FUNÇÃO PARA BUSCAR NA API OS DADOS ATUALIZADOS DO USUÁRIO
  Future<UserModel?> getUser() async {
    UserModel? u;
    u = await ProfileApi().getUser();

    return u;
  }

  ///FUNÇÃO PARA SETAR O USUÁRIO
  setUser() async {
    isLoading = true;
    update();
    user = await getUser();
    user ??= await getUser();
    if (user != null) {
      user!.plan = Get.find<MainController>().user.plan;
      user!.status = Get.find<MainController>().user.status;
      user!.expiracao = Get.find<MainController>().user.expiracao;
      user!.token = Get.find<MainController>().user.token;
      Get.find<MainController>().user.email = user!.email;
      setUserInMemorie(userModel: user!);
      user!.plan != "PREMIUM" ? userPremium = false : userPremium = true;
      Get.find<MainController>().getUserInMemory();
    } else {
      faill = true;
      update();
    }
    update();
    isLoading = false;
    update();
  }

  ///FUNÇÃO PARA SALVAR EM MEMÓRIA OS NOVOS DADOS DO USUÁRIO
  setUserInMemorie({required UserModel userModel}) async {
    var prefs = await SharedPreferences.getInstance();

    await prefs.setString('user', jsonEncode(userModel.toMap()));
  }

  @override
  void onInit() async {
    await setUser();
    super.onInit();
  }
}
