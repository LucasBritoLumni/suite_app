import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:suite14/core/components/snackbar/snackbar.dart';
import 'package:suite14/core/controller/main_controller.dart';
import 'package:suite14/core/model/games_type_model.dart';
import 'package:suite14/routes/app_pages.dart';

class HomeApi {
  static const baseApiUrl = 'https://suite.app.br/api';
  static const baseApiUrlLocal = 'http://localhost:3000/api/aplicativo/games';

  Future<List<GamesTypeModel>> games() async {
    String url = '$baseApiUrl/Jogos/Listar';
    // String url = baseApiUrlLocal;
   await Get.find<MainController>().getUserInMemory();
    // print('TOKEN - ${Get.find<MainController>().user.token}');
    http.Response response = await http
        .get(Uri.parse('$url?token=${Get.find<MainController>().user.token}'));

    if (response.statusCode == 200) {
      var body = jsonDecode(response.body);

      if (body['status'] == 'EXPIRED_TOKEN' ||
          body['status'] == 'TOKEN_NOT_FOUND') {
        Get.offAndToNamed(AppRoutes.login);
        return [];
      } else {
        List<GamesTypeModel> gamesModel = [];
        gamesModel = (body['jogos'] as List).map((item) {
          return GamesTypeModel.fromMap(item);
        }).toList();

        return gamesModel;
      }
    } else {
      return [];
    }
  }

  Future<int> cratePatida() async {
    String url = '$baseApiUrl/Partidas/Criar';
    // String url = baseApiUrlLocal;

    http.Response response = await http.post(Uri.parse(url),
        body: {"token": Get.find<MainController>().user.token});

    if (response.statusCode == 200) {
      var body = jsonDecode(response.body);

      if (body['status'] == 'SUCCESS') {
        return body['partidaId'];
      } else {
        if (body['status'] == 'EXPIRED_TOKEN' ||
            body['status'] == 'TOKEN_NOT_FOUND') {
          Get.offAndToNamed(AppRoutes.login);
          return 0;
        }
        AppSnackBar.error(
            messageText:
                'Ocorreu um erro ao criar a partida - ${body['status']}');
        return 0;
      }
    } else {
      AppSnackBar.error(messageText: 'Ocorreu um erro ao criar a partida');
      return 0;
    }
  }

  Future<bool> registerGames({required ids, required int partidaId}) async {
    String url = '$baseApiUrl/Partidas/RegistrarJogos';

    http.Response response = await http.post(
      Uri.parse(url),
      body: {
        'token': Get.find<MainController>().user.token,
        'jogosIds': ids,
        'partidaId': partidaId.toString()
      },
    );

    if (response.statusCode == 200) {
      var body = jsonDecode(response.body);

      if (body['status'] == 'SUCCESS') {
        return true;
      } else {
        AppSnackBar.error(
            messageText:
                'Tente novamente mais tarde. - ${response.statusCode}');
        return false;
      }
    } else {
      AppSnackBar.error(
          messageText: 'Tente novamente mais tarde. - ${response.statusCode}');

      return false;
    }
  }
}
