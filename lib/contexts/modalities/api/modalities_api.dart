import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:suite14/contexts/modalities/model/modality_model.dart';

class ModalitiesApi {
  static const baseApiUrl = 'https://suite.app.br/api';

  Future<List<ModalityModel>> modality() async {
    // String url = '$baseApiUrl/Categorias/Listar';
    String url = '$baseApiUrl/Apps/Listar';
    // http.Response response = await http.get(Uri.parse('$url?token=${Get.find<MainController>().user.token}'),
    //     );
    http.Response response = await http.get(
      Uri.parse(url),
    );
    if (response.statusCode == 200) {
      var body = jsonDecode(response.body);
      List<ModalityModel> modalityModel = [];
      modalityModel = (body['apps'] as List).map((item) {
        return ModalityModel.fromMap(item);
      }).toList();

      return modalityModel;
    } else {
      return [];
    }
  }
}
