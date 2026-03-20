import 'dart:convert';
import 'dart:developer';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:suite14/contexts/partida/model/partida_model.dart';
import 'package:suite14/core/controller/main_controller.dart';
import 'package:suite14/routes/app_pages.dart';

class PartidaApi {
  static const baseApiUrl = 'https://suite.app.br/api';
  static const baseApiUrlLocal = 'http://localhost:3000/api/aplicativo/partida';

  Future<RodadaModel?> partida({required String partidaId}) async {
    //String url = '$baseApiUrl/Usuario/Entrar';
    String url = "$baseApiUrl/Rodadas/Proxima";

    http.Response response = await http.post(
      Uri.parse(url),
      body: {
        'token': Get.find<MainController>().user.token,
        'partidaId': partidaId.toString()
      },
    );

    if (response.statusCode == 200) {
      var body = jsonDecode(response.body);
      print(body);
      if (body['status'] == 'EXPIRED_TOKEN' ||
          body['status'] == 'INVALID_TOKEN') {
        Get.offAndToNamed(AppRoutes.login);
        return null;
      } else {
        RodadaModel partidaModel = RodadaModel.fromMap(body['rodada']);
        log(partidaModel.toMap().toString());
        return partidaModel;
      }
    } else {
      return null;
    }
  }
}
