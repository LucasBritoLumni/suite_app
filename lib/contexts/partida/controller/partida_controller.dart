import 'dart:async';
import 'dart:developer';
import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:get/get.dart';
import 'package:suite14/contexts/partida/api/partida_api.dart';
import 'package:suite14/contexts/partida/model/partida_model.dart';
import 'package:suite14/contexts/partida/model/sentencas_model.dart';
import 'package:suite14/core/components/alerts/alerts.dart';
import 'package:suite14/core/components/cards/suite_cards.dart';
import 'package:suite14/core/utils/enuns.dart';
import 'package:tcard/tcard.dart';

class PartidaController extends GetxController
    with GetSingleTickerProviderStateMixin {
  static PartidaController to = Get.find();

  ///AVALIAÇÃO DO USUÁRIO DE 0 A 5
  RxInt hate = 0.obs;

  RxInt duration = 0.obs;

  ///isLoading ativa o carregamento na página inteira
  bool isLoading = true;

  ///isLoading ativa o carregamento quando tem mudanças na sentença
  bool isLoadingSentenca = true;

  ///isLoading ativa o carregamento quando tem mudanças na sentença
  bool finish = false;

  ///Indica que o baralho já foi aberto
  bool openDeck = false;

  ///Indica que o baralho já foi aberto
  bool complementoRaspadinhaStatus = false;

  ///Nome dos jogadores
  String executor = '';

  ///Nome dos jogadores
  String categoriy = '';

  ///Nome do receptor
  String receptor = '';

  ///Tipo da partida atual
  TypeGame? typeGame;

  ///Lista de partidas
  RodadaModel? rodadaModel;

  ///Lista de sentenças
  List<InterationModel> interacao = [];

  ///Lista das sentenças selecionadas, raspadas, rodadas...
  List<SentencasModel> listSelectedSentencas = [];

  ///Lista dos complementos da raspadinha
  List<SentencasModel> complementosRaspadinha = [];

  /// Lista com ids que já foram raspados na raspadinha
  List<int> idsRaspados = [];

  /// Lista com ids que já foram raspados na raspadinha
  List<int> idsRaspadosComplementos = [];

  ///lista fe jogadores da raspinha
  List<String> playersList = [];

  ///ID DA PARTIDA
  String? idPartida;

  ///JOGADOR RASPADINHA
  int playerRapadinha = 0;

  ///Countdown Controller
  final CountDownController countDownController = CountDownController();

  ///controller do card
  TCardController tCardController = TCardController();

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
    receptor = rodadaModel!.interacoes![0].receptor!;
    categoriy = rodadaModel!.interacoes![0].sentenca!.categoria!;
    log('CATEGORIA - ${rodadaModel!.interacoes![0].sentenca!.categoria!}');
    isLoading = false;
    isLoadingSentenca = false;
    if (typeGame == TypeGame.baralho &&
        openDeck == false &&
        Get.size.height < 700) {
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
                  categoria: categoriy,
                  complementos: [])));
    }
    if (typeGame == TypeGame.raspadinha) {
      for (var i = 0; i < interacao.length; i++) {
        if (playersList.contains(interacao[i].executor)) {
        } else {
          playersList.add(interacao[i].executor!);
          update();
        }
        if (playersList.contains(interacao[i].receptor)) {
        } else {
          playersList.add(interacao[i].receptor!);
          update();
        }
      }
    }
    update();
  }

  ///FUNÃO UTILIZADA PARA SETAR AS OUTRAS FUNÇÕES IDENTIFICANDO QUAL FUNÇÃO
  ///PRECISA SER EXECUTADA
  setAny(
      {required int index,
      required SentencasModel sentencasModel,
      required context,
      required bool complementos}) {
    if (typeGame == TypeGame.raspadinha) {
     
      ///complemento é usado só para saber se vim de uma sentença ou um complemeneto
      if (complementos == true) {
        roulesComplementsRaspadinha(
            index: index, sentencasModel: sentencasModel, context: context);
      } else {
        roulesRaspadinha(
            index: index, sentencasModel: sentencasModel, context: context);
      }
    }
  }

  ///regras da raspadinha
  roulesRaspadinha(
      {required int index,
      required SentencasModel sentencasModel,
      required context}) async {
    int pRaspadinha = playerRapadinha;

    ///SE EXISTIR O ID DA SENTENÇA JÁ NA LISTA DE IDS SELECIONADOS,
    ///NÃO IRÁ MUDAR NOVAMENTE O NOME DO JOGADOR, NEM FAZAR NADA
    if (!idsRaspados.contains(sentencasModel.id)) {
      //como não contem esse id na lista
      idsRaspados.add(sentencasModel.id!);
      update();

      ///SEGUNDA REGRA - VALIDAR DE A SENTENÇA TEM COMPLEMENTO
      ///Caso tenha, adicione esse complemento na lista de complementos e muda
      ///o complementoRaspadinhaStatus para true
      ///Adiciona a lista de selctedSentenças somente se tiver complento
      if (sentencasModel.complementos!.isNotEmpty) {
        isLoadingSentenca = true;
        listSelectedSentencas.add(sentencasModel);
        complementosRaspadinha = sentencasModel.complementos!;
        complementoRaspadinhaStatus = true;
        update();
        await Future.delayed(const Duration(seconds: 1));
        isLoadingSentenca = false;
        update();
      } else {
        if (pRaspadinha + 1 > playersList.length - 1) {
          playerRapadinha = 0;
          update();
        } else {
          playerRapadinha = playerRapadinha + 1;
          update();
        }
      }
      finishRaspadinha();
    }

    ///SE A LISTA DE IDS TIVER A MESMA QUANTIDADE QUE A LISTA DE INTERAÇÃO,
    ///SIGNIFICA QUE A PARTIDA ACABOU ENTÃO ACIONA O FINISH
    else if (idsRaspados.length == interacao.length) {
      finish = true;
      update();
    }
  }

  roulesComplementsRaspadinha(
      {required int index,
      required SentencasModel sentencasModel,
      required context}) async {
    int pRaspadinha = playerRapadinha;
    if (!idsRaspadosComplementos.contains(sentencasModel.id)) {
      //como não contem esse id na lista
      idsRaspadosComplementos.add(sentencasModel.id!);
      update();
      if (listSelectedSentencas.isNotEmpty) {
        isLoadingSentenca = true;
        if (listSelectedSentencas.length < 2) {
          listSelectedSentencas.add(sentencasModel);
          update();
        }
        if (pRaspadinha + 1 > playersList.length - 1) {
          playerRapadinha = 0;
          update();
        } else {
          playerRapadinha = playerRapadinha + 1;
          update();
        }

        showAlertWithSentencasSelecteds(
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
    }
  }

  ///Muda o executor e o recepitor quando a partida ainda não acabou
  nextPlayer() async {
    isLoadingSentenca = true;
    update();
    RodadaModel? nextRodadaModel = await getPartida();
    if (nextRodadaModel!.jogoChave != TypeGame.raspadinha) {
      finishAny();
    } else {
      listSelectedSentencas.clear();
      hate.value = 0;
      complementoRaspadinhaStatus = false;
      executor = rodadaModel!.interacoes![0].executor!;
      receptor = rodadaModel!.interacoes![0].receptor!;
      finishRaspadinha();
      update();
    }
    isLoadingSentenca = false;
    update();
  }

  ///FUNÇÃO FINALIZAR
  finishAny() {
    listSelectedSentencas.clear();
    idsRaspados.clear();
    complementoRaspadinhaStatus = false;
    complementosRaspadinha.clear();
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
      // setIdsRaspados(sentencasModel.id);

      ///REVER ISSO AQUI ------------------------------------------------------
      //interacao = sentenca[index].complementos!;
      update();
    } else {
      //setIdsRaspados(sentencasModel.id);
      update();
    }
  }

  ///Abre o popup com os cards raspados
  showAlertWithSentencasSelecteds(
      {required SentencasModel sentencasModel, required context, index}) {
    update();
    AppAlertsDialog.alertOutWidget(
        context: context, widget: AppCards.cardHateRaspadinha());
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
