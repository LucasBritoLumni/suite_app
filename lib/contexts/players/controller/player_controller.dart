import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:suite14/contexts/players/api/api_player.dart';
import 'package:suite14/core/components/snackbar/snackbar.dart';
import 'package:suite14/routes/app_pages.dart';

class PlayerController extends GetxController {
  bool isLoading = true;

  TextEditingController textEditingController = TextEditingController();

  ///LISTA DE JOGADORES
  List<Map> listPlayers = [];

  int? edit;

  String? idPartida;

  RxInt gener = 0.obs;

  bool isLoadingButton = false;

  RxBool isLoadingButtonCreate = false.obs;

  // Chave para salvar os players no SharedPreferences
  static const String _playersKey = 'local_players';

  setPlayer() async {

    bool register;
    isLoadingButtonCreate.value = true;
    update();
    if (gener.value == 0 || textEditingController.text.isEmpty) {
      AppSnackBar.error(messageText: 'addAllInformation');
    } else {
      register = await registerPlayer(
        name: textEditingController.text,
        gener: gener.toString(),
      );
     

      if (register) {
        // Adiciona o player à lista
        listPlayers.add({
          'jogador': textEditingController.text,
          'genero': gener,
        });
        
        // Salva a lista atualizada no SharedPreferences
        await _savePlayersToLocal();
        
        update();
        textEditingController.clear();
        update();
        gener.value = 0;
        Get.close(0);
      } else {
        textEditingController.clear();
        update();
        gener.value = 0;
        Get.close(0);
      }
      update();
    }
    isLoadingButtonCreate.value = false;
    update();
  }

  // Método para salvar players no SharedPreferences
  Future<void> _savePlayersToLocal() async {
    print("SAVE players");
    final prefs = await SharedPreferences.getInstance();
    
    // Converte a lista para um formato serializável
    List<Map<String, dynamic>> serializablePlayers = listPlayers.map((player) {
      return {
        'jogador': player['jogador'],
        'genero': player['genero'] is RxInt ? player['genero'].value : player['genero'],
      };
    }).toList();
    
    final playersJson = jsonEncode(serializablePlayers);
    await prefs.setString(_playersKey, playersJson);
  }

  // Método para carregar players do SharedPreferences
  Future<List<Map>> _loadPlayersFromLocal() async {
    final prefs = await SharedPreferences.getInstance();
    final playersJson = prefs.getString(_playersKey);
    if (playersJson != null) {
      final List<dynamic> playersList = jsonDecode(playersJson);
      return playersList.map((player) => Map<String, dynamic>.from(player)).toList();
    }
    return [];
  }

  // Método para limpar players do SharedPreferences
  Future<void> _clearLocalPlayers() async {
    print("CLEAR players");
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_playersKey);
  }

  selectPlayer(value, index) {
    textEditingController.text = value;
    edit = index;
    update();
  }

  editPlayer() {
    listPlayers[edit!]['jogador'] = textEditingController.text;
    
    // Atualiza o SharedPreferences após edição
    _savePlayersToLocal();
    
    update();
    textEditingController.clear();
    update();
    Get.close(0);
  }

  removePlayer(value) {
    listPlayers.remove(value);
    
    // Atualiza o SharedPreferences após remoção
    _savePlayersToLocal();
    
    update();
  }

  clearText() {
    textEditingController.clear();
    update();
  }

  setGener(int value) {
    gener.value = value;
    update();
  }

  getPlayers() async {
    List<Map<String, dynamic>> playersM = await PlayerApi().listPlayers(
      partidaId: idPartida!,
    );
    print("LIST - $playersM");
    
    if (playersM.isNotEmpty) {
      // Se a API retornou dados, limpa os dados locais e usa os da API
      await _clearLocalPlayers();
      
      for (var element in playersM) {
        gener.value = element['genero'];

        textEditingController.text = element['nome'].toString();
        update();
        setPlayerApi();
      }
    } else {
      // Se a API não retornou dados, busca do SharedPreferences
      List<Map> localPlayers = await _loadPlayersFromLocal();
      
      if (localPlayers.isNotEmpty) {
        // Adiciona os players locais à lista e registra na API
        for (var player in localPlayers) {
          gener.value = player['genero'];
          textEditingController.text = player['jogador'];
          update();
          
          // Tenta registrar na API
          bool registered = await registerPlayer(
            name: player['jogador'],
            gener: player['genero'].toString(),
          );
          
          if (registered) {
            // Se registrou com sucesso, adiciona à lista atual
            listPlayers.add({
              'jogador': player['jogador'],
              'genero': player['genero'],
            });
          }
        }
        
        // Limpa os dados locais após tentar registrar na API
        // await _clearLocalPlayers();
        update();
      }
    }

    isLoading = false;
    update();
  }

  setPlayerApi() async {
    isLoadingButtonCreate.value = true;
    update();
  
    listPlayers.add({'jogador': textEditingController.text, 'genero': gener});
    
    // Salva no SharedPreferences quando adiciona via API
    await _savePlayersToLocal();
    
    update();
    textEditingController.clear();
    update();
    gener.value = 0;

    update();

    isLoadingButtonCreate.value = false;
    update();
  }

  Future<bool> registerPlayer({
    required String name,
    required String gener,
  }) async {
    bool registred = await PlayerApi().registerPlayer(
      name: name,
      gener: gener,
      partidaId: idPartida!,
    );
    return registred;
  }

  // Future<bool> listPlayersApi() async {
  //   bool registred = await PlayerApi().listPlayers(partidaId: idPartida!);
  //   return registred;
  // }

  goToPage() {
    isLoadingButton = true;
    update();
    if (listPlayers.isNotEmpty) {
      isLoadingButton = false;
      update();
      Get.toNamed('${AppRoutes.partida}?partidaId=$idPartida');
    }
    isLoadingButton = false;
    update();
  }

  @override
  void onInit() async {
    idPartida = Get.parameters['partidaId'];
    //listPlayersApi();
    await getPlayers();
    super.onInit();
  }
}
