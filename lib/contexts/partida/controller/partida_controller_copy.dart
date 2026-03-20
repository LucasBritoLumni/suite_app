import 'dart:async';

import 'package:get/get.dart';
import 'package:suite14/contexts/partida/api/partida_api.dart';
import 'package:suite14/contexts/partida/model/partida_model.dart';
import 'package:suite14/contexts/partida/model/sentencas_model.dart';
import 'package:suite14/core/components/alerts/alerts.dart';
import 'package:suite14/core/components/cards/suite_cards.dart';
import 'package:suite14/core/utils/enuns.dart';

class PartidaController extends GetxController
    with GetSingleTickerProviderStateMixin {
  static PartidaController to = Get.find();

  ///AVALIAÇÃO DO USUÁRIO DE 0 A 5
  RxInt hate = 0.obs;

  ///isLoading ativa o carregamento na página inteira
  bool isLoading = true;

  ///isLoading ativa o carregamento quando tem mudanças na sentença
  bool isLoadingSentenca = true;

  ///isLoading ativa o carregamento quando tem mudanças na sentença
  bool finish = false;

  ///Indica que o baralho já foi aberto
  bool openDeck = false;

  ///Nome dos jogadores
  String executor = '';

  ///Tipo da partida atual
  TypeGame? typeGame;

  ///Lista de partidas
  RodadaModel? rodadaModel;

  ///Lista de sentenças
  List<InterationModel> interacao = [];

  ///Lista das sentenças selecionadas, raspadas, rodadas...
  List<SentencasModel> listSelectedSentencas = [];

  /// Lista com ids que já foram raspados na raspadinha
  List<int> idsRaspados = [];

  ///ID DA PARTIDA
  String? idPartida;

  ///FUNÇÃO PARA BUSCAR NA API A LISTA DE TIPOS DE JOGOS
  Future<RodadaModel?> getPartida() async {
    RodadaModel? getListPartida;
    getListPartida = await PartidaApi().partida(partidaId: idPartida!);

    return getListPartida;
  }

  final StreamController dividerController = StreamController<int>();

  ///Função para setar a lista de sentenças e o tipo da partida
  setPartida() async {
    isLoading = true;
    update();
    rodadaModel = await getPartida();
    typeGame = rodadaModel!.jogoChave;
    interacao = rodadaModel!.interacoes!;
    executor = rodadaModel!.interacoes![0].executor!;
    isLoading = false;
    isLoadingSentenca = false;
    if (typeGame == TypeGame.baralho && openDeck == false) {
      interacao.insert(
          0,
          InterationModel(
              executor: '',
              receptor: '',
              sentenca: SentencasModel(
                  id: 100000,
                  duracao: 0,
                  descricao: 'Arraste para qualquer\nlado para retirar a carta',
                  tipo: 'Desafio',
                  complementos: [])));
    }
    update();
  }

  ///FUNÃO UTILIZADA PARA SETAR AS OUTRAS FUNÇÕES IDENTIFICANDO QUAL FUNÇÃO
  ///PRECISA SER EXECUTADA
  setAny(
      {required int index,
      required SentencasModel sentencasModel,
      required context}) {
    if (typeGame == TypeGame.raspadinha) {
      roulesRaspadinha(
          index: index, sentencasModel: sentencasModel, context: context);
    }
  }

  ///regras da raspadinha
  roulesRaspadinha(
      {required int index,
      required SentencasModel sentencasModel,
      required context}) {
    if (listSelectedSentencas.isEmpty) {
      setComplmentoInSentencas(
          index: index, sentencasModel: sentencasModel, context: context);
      if (sentencasModel.complementos!.isEmpty) {
        finishRaspadinha();
      }
    } else {
      if (listSelectedSentencas[0].complementos![0].complementos!.isEmpty) {
        showAlertWithSentencasSelecteds(
            index: index, sentencasModel: sentencasModel, context: context);
      } else {
        setComplmentoInSentencas(
            index: index, sentencasModel: sentencasModel, context: context);
      }
    }
  }

  ///FUNÇÃO UTILIZADA PARA VALIDAR SE A RASPADINHA FOI FINALIZADA
  finishRaspadinha() {
    if (idsRaspados.length < rodadaModel!.interacoes!.length) {
    } else {
      finish = true;

      update();
      setPartida();
      finish = false;
      update();
    }
  }

  ///FUNÇÃO FINALIZAR
  finishAny() {
    finish = true;
    update();
    setPartida();
    update();
    finish = false;
    hate.value = 0;
    update();
  }

  updateCardOpen() {
    openDeck = true;
  }

  //Função para implenetar os complementos no lugar das sentença, baseado na
  ///sentença "escolhida, raspada..." pelo usuário; Essa função também salva o
  ///resultado da sentença
  setComplmentoInSentencas(
      {required int index,
      required SentencasModel sentencasModel,
      required context}) async {
    if (interacao[index].sentenca!.complementos!.isNotEmpty) {
      isLoadingSentenca = true;
      update();
      listSelectedSentencas.add(sentencasModel);
      setIdsRaspados(sentencasModel.id);

      ///REVER ISSO AQUI ------------------------------------------------------
      //interacao = sentenca[index].complementos!;
      update();
      await Future.delayed(const Duration(seconds: 1));
      isLoadingSentenca = false;
      update();
    } else {
      setIdsRaspados(sentencasModel.id);
      update();
    }
  }

  ///Seta o id das sentenças que já foram raspadas ou vistas
  setIdsRaspados(value) {
    idsRaspados.add(value);
    executor = executor == rodadaModel!.interacoes![0].executor
        ? rodadaModel!.interacoes![0].receptor!
        : rodadaModel!.interacoes![0].executor!;
    update();
  }

  ///Abre o popup com os cards raspados
  showAlertWithSentencasSelecteds(
      {required SentencasModel sentencasModel, required context, index}) {
    listSelectedSentencas.add(sentencasModel);
    update();
    AppAlertsDialog.alertOutWidget(
        context: context, widget: AppCards.cardHateRaspadinha());
  }

  ///Muda o executor e o recepitor quando a partida ainda não acabou
  nextPlayer() {
    listSelectedSentencas.clear();
    hate.value = 0;
    update();
    setSentencas();
    update();
    executor = rodadaModel!.interacoes![0].executor!;
    update();
  }

  ///SETA A SENTENÇA ATUAL
  setSentencas() async {
    isLoadingSentenca = true;
    setPartida();
    update();
    await Future.delayed(const Duration(seconds: 1));
    isLoadingSentenca = false;
    update();
  }

  ///Seta o valor da avaliação do usuário
  setHate(index) {
    hate.value = index;
    update();
  }

  @override
  void onInit() async {
    idPartida = Get.parameters['partidaId'];
    await setPartida();

    super.onInit();
  }
}
