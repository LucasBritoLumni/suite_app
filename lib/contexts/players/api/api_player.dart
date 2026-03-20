import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:suite14/core/components/snackbar/snackbar.dart';
import 'package:suite14/core/controller/main_controller.dart';

class PlayerApi {
  static const baseApiUrl = 'https://suite.app.br/api';
  static const baseApiUrlLocal =
      'http://localhost:3000/api/aplicativo/categories';

  Future<bool> registerPlayer(
      {required String name,
      required String gener,
      required String partidaId}) async {
    String url = '$baseApiUrl/Partidas/RegistrarParticipante';

    print('token - ${Get.find<MainController>().user.token}');
    print('partidaId - $partidaId');

    http.Response response = await http.post(
      Uri.parse(url),
      body: {
        'token': Get.find<MainController>().user.token,
        'nome': name,
        'genero': gener,
        'partidaId': partidaId
      },
    );

    if (response.statusCode == 200) {
      var body = jsonDecode(response.body);

      if (body['status'] == 'SUCCESS') {
        //AppSnackBar.success(messageText: 'SUCESSO AO REGISTRAR');
        return true;
      } else {
        AppSnackBar.error(
            messageText:
                'Erro ao registrar participante. - ${body['status']} - ${response.statusCode}');
        return false;
      }
    } else {
      AppSnackBar.error(
          messageText:
              'Erro ao registrar participante. - ${response.statusCode}');

      return false;
    }
  }

  Future<List<Map<String, dynamic>>> listPlayers(
      {required String partidaId}) async {
    String url = '$baseApiUrl/Partidas/ListarParticipantes';

    http.Response response = await http.get(
      Uri.parse('$url?partidaId=$partidaId'),
    );

    if (response.statusCode == 200) {
      var body = jsonDecode(response.body);
      print('LISTA PLAYERS - $body');

      if (body != null && body is List) {
        List<Map<String, dynamic>> players =
            List<Map<String, dynamic>>.from(body);
        return players;
      } else {
        return [];
      }
    } else {
      return [];
    }
  }
}
