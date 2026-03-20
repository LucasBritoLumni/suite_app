import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:suite14/core/controller/main_controller.dart';
import 'package:suite14/core/model/user_model.dart';

class ProfileApi {
  static const baseApiUrl = 'https://suite.app.br/api/Usuarios/Detalhes';
  static const baseApiUrlLocal = 'http://localhost:3000/api/aplicativo/user';

  Future<UserModel?> getUser() async {
    String url = baseApiUrl;
    String token;
    await Get.find<MainController>().getUserInMemory();
    token = Get.find<MainController>().user.token;
    http.Response response = await http.post(
      Uri.parse(url),
      body: {
        'token': token,
      },
    );

    if (response.statusCode == 200) {
      var body = jsonDecode(response.body);
      print(body);

      UserModel user;
      user = UserModel.fromJson(body['cliente']);
      return user;
    } else {
      return null;
    }
  }
}
