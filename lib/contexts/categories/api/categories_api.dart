import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:suite14/core/components/snackbar/snackbar.dart';
import 'package:suite14/core/controller/main_controller.dart';
import 'package:suite14/core/model/categories_model.dart';

class CategoriesApi {
  static const baseApiUrl = 'https://suite.app.br/api';
  static const baseApiUrlLocal =
      'http://localhost:3000/api/aplicativo/categories';

  Future<List<CategoriesModel>> categories(
      {required ids, required String keyGame}) async {
    String url = '$baseApiUrl/Categorias/Listar';

    http.Response response = await http.post(
      Uri.parse(url),
      body: {'jogosIds': ids, 'appChave': keyGame},
    );

    if (response.statusCode == 200) {
      var body = jsonDecode(response.body);



      if (body['status'] == 'SUCCESS') {
        List<CategoriesModel> categoriesModel = [];
        categoriesModel = body['categorias'] == null ? [] : (body['categorias'] as List).map((item) {
          return CategoriesModel.fromMap(item);
        }).toList();


        return categoriesModel;
      } else {
        AppSnackBar.error(
            messageText: '${body['status']} - Tente novamente mais tarde.');
        return [];
      }
    } else {
      AppSnackBar.error(messageText: 'Tente novamente mais tarde.');

      return [];
    }
  }

  Future<bool> registerCategories(
      {required String ids, required String partidaId}) async {
    String idsCategories = ids.replaceAll('[', '').replaceAll(']', '');

    String url = '$baseApiUrl/Partidas/RegistrarCategorias';

    http.Response response = await http.post(
      Uri.parse(url),
      body: {
        'token': Get.find<MainController>().user.token,
        'categoriasIds': idsCategories,
        'partidaId': partidaId
      },
    );

    if (response.statusCode == 200) {
      var body = jsonDecode(response.body);

      if (body['status'] == 'SUCCESS') {
        //  AppSnackBar.success(messageText: 'SUCESSO AO REGISTRAR');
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
