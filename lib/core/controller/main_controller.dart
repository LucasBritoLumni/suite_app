import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:suite14/core/model/user_model.dart';
import 'package:suite14/core/utils/enuns.dart';
import 'package:suite14/routes/app_pages.dart';

class MainController extends GetxController {
  static MainController to = Get.find();

  /// Suite game é tipo de jogo do app - Casais, Bebidas, Todos, A distância
  SuiteGame suiteGame = SuiteGame.todos;

  ///Utilizada para saber se o usuário está logado
  bool isLoggedin = false;

  ///Utilizada para saber se o usuário está logado
  bool passConfirm = false;

  ///Utilizado para saber quuem é o usuário dono da conta
  UserModel user = UserModel(token: '', plan: 'FREE');

  ///Utilizada para saber se o usuário completou o onboarding
  bool hasSeenOnboarding = false;

  ///FUNÇÃO PARA VERIFICAR SE O USUÁRIO ESTÁ LOGADO
  ///ESSA FUNÇÃO QUE DECIDE PARA QUAL PÁGINA O USUÁRIO DEVE IR
  verifyUserIsLoggedIn() async {
    bool hasUserInMemory = await getUserInMemory();
    bool hasSeenOnboarding = await getHasSeenOnboarding();

    if (hasUserInMemory) {
      if (!hasSeenOnboarding) {
        Get.offAllNamed(AppRoutes.onboarding);
      } else {
        Get.offAllNamed(AppRoutes.modalities);
      }
    } else {
      if (!hasSeenOnboarding) {
        Get.offAllNamed(AppRoutes.onboarding);
      } else {
        Get.offAllNamed(AppRoutes.login);
      }
    }
  }

  Future<String> getPlanInMemorie() async {
    var prefs = await SharedPreferences.getInstance();
    log('prefs.getString(p-qwe): ${prefs.getString('p-qwe')}');
    if (prefs.getString('p-qwe') != null) {
      var u = prefs.getString('p-qwe');
      print('userPlan: $u');
      user.plan = u;
      update();
      return u!;
    } else {
      user.plan = "FREE";
      update();
      return "FREE";
    }
  }

  /// Marca que o usuário completou o onboarding
  Future<void> completeOnboarding() async {
    var prefs = await SharedPreferences.getInstance();

    try {
      log('AppController: Completando onboarding...');
      await prefs.setBool('hasSeenOnboarding', true);

      hasSeenOnboarding = true;
      update();
      Get.offAllNamed(AppRoutes.login);
    } catch (e) {
      log('AppController: Erro ao completar onboarding - $e');
    }
  }

  ///FUNÇÃO PARA VERIFICAR SE EXISTE UM USUÁRIO SALVO NO ARMAZENAMENTO INTERNO
  ///CASO EXISTA UM USUÁRIO, ESSA FUNÇÃO VAI SETARR NO USERMODEL OS DADOS SALVOS
  Future<bool> getUserInMemory() async {
    var prefs = await SharedPreferences.getInstance();
    if (prefs.getString('user') != null) {
      var u = jsonDecode(prefs.getString('user')!);
      UserModel userModel = UserModel.fromJson(u);
      user = userModel;
      update();
      getPlanInMemorie();
      return true;
    } else {
      return false;
    }
  }

  ///FUNÇÃO PARA VERIFICAR SE EXISTE UM USUÁRIO SALVO NO ARMAZENAMENTO INTERNO
  ///CASO EXISTA UM USUÁRIO, ESSA FUNÇÃO VAI SETARR NO USERMODEL OS DADOS SALVOS
  Future<bool> getHasSeenOnboarding() async {
    var prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('hasSeenOnboarding') != null) {
      hasSeenOnboarding = prefs.getBool('hasSeenOnboarding')!;
      update();
      return hasSeenOnboarding;
    } else {
      hasSeenOnboarding = false;
      update();
      return false;
    }
  }

  ///Função utilizada para sair do aplicativo
  signout() async {
    await removeUserInMemorie();
    await removeHasSeenOnboarding();
    await verifyUserIsLoggedIn();
  }

  ///Função utilizada para remover o usuário da memória
  removeUserInMemorie() async {
    var prefs = await SharedPreferences.getInstance();
    await prefs.remove('user');
    await prefs.remove('email');
    await prefs.remove('password');
    await prefs.remove('p-qwe');
  }

  removeHasSeenOnboarding() async {
    var prefs = await SharedPreferences.getInstance();
    await prefs.remove('hasSeenOnboarding');
  }



  @override
  void onReady() async {
    await verifyUserIsLoggedIn();
    // signout();
    super.onReady();
  }
}
