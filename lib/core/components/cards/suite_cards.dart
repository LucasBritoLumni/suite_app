import 'package:flip_card/flip_card.dart';
import 'package:flip_card/flip_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:suite14/contexts/modalities/model/modality_model.dart';
import 'package:suite14/contexts/partida/controller/partida_controller.dart';
import 'package:suite14/contexts/partida/model/sentencas_model.dart';
import 'package:suite14/core/components/buttons/buttons.dart';
import 'package:suite14/core/components/logo/logo.dart';
import 'package:suite14/core/components/spacer/suite_spacer.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/controller/main_controller.dart';
import 'package:suite14/core/helpers/conversor/suite_conversor.dart';
import 'package:suite14/core/model/categories_model.dart';
import 'package:suite14/core/model/games_type_model.dart';
import 'package:suite14/core/model/plans_model.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/core/utils/enuns.dart';

class AppCards {
  modality(
      {required ModalityModel modalityModel, required VoidCallback onTap}) {
    return modalityCardFull(modalityModel: modalityModel, onTap: onTap);
  }

  Widget modalityCardFull(
      {required ModalityModel modalityModel, required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Stack(
        children: [
          InkWell(
            onTap: onTap,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(9),
                color: AppThemes.bgCard,
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    AppLogo.logoSuiteGameAppCard(
                        suiteGame: modalityModel.suiteGame, height: 60),
                    AppSpacer.spacerHeight(),
                    AppText.title(
                        text: modalityModel.title, fontSize: 20),
                    AppSpacer.spacerHeight(height: 9),
                    AppText.description(
                        text: modalityModel.title == "App 55"
                            ? "Acesse nosso site para jogar o suite 14.\nhttps://suite.app.br"
                            : modalityModel.description,
                        textAlign: TextAlign.center),
                    AppSpacer.spacerHeight(),
                  ],
                ),
              ),
            ),
          ),
          Visibility(
              visible: modalityModel.suiteGame !=
                      Get.find<MainController>().suiteGame &&
                  Get.find<MainController>().suiteGame != SuiteGame.todos,
              child: Container(
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(9),
                  color: AppThemes.bgCard.withOpacity(0.5),
                ),
              ))
        ],
      ),
    );
  }

  static Widget typeGames(
      {required GamesTypeModel model,
      required Function() onTap,
      required bool selected,
      required context}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(
                  color: selected ? AppThemes.primaryRegular : AppThemes.bgCard),
              color: AppThemes.bgCard,
              borderRadius: BorderRadius.circular(9)),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    SizedBox(
                      height: 41,
                      width: 41,
                      child: Image.network(
                          model.imagem.contains('/no-photo-jogos.jpg')
                              ? ''
                              : model.imagem.replaceAll(
                                  'https://suite14.app.br/',
                                  'https://suite.app.br/api/')),
                    ),
                    AppSpacer.spacerWidth(
                        width: 6,),
                    Container(
                      constraints: const BoxConstraints(
                        maxWidth: 250,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppText.title(text: model.nome),
                          AppText.description(text: model.descricao),
                          Visibility(
                            visible: model.status.isNotEmpty,
                            child: AppSpacer.spacerHeight(),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: Visibility(
                  visible: model.status.isNotEmpty,
                  child: Container(
                    height: 25,
                    width: 100,
                    decoration: const BoxDecoration(
                        color: AppThemes.primaryRegular,
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(9),
                            bottomLeft: Radius.circular(9))),
                    child: Center(
                        child: AppText.description(text: model.status, fontSize: 14)),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  static Widget plans(
      {required Function() onTap,
      required PlansModel model,
      required bool selected}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(left: 12, right: 12, bottom: 21),
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(
                  color: selected
                      ? AppThemes.white
                      : model.destaque
                          ? AppThemes.primaryRegular
                          : AppThemes.bgCard),
              borderRadius: BorderRadius.circular(9),
              color:
                  model.destaque ? AppThemes.primaryRegular : AppThemes.bgCard),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(bottom: 5),
                      child: Icon(
                        FontAwesomeIcons.crown,
                        color: AppThemes.white,
                      ),
                    ),
                    AppSpacer.spacerWidth(),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText.title(
                            text: model.nome,
                            fontSize: 21,
                            textOverflow: TextOverflow.clip),
                        Visibility(
                            visible: model.promoFast!,
                            child: AppText.title(
                                text: 'por ${model.duracao} dias'))
                      ],
                    ),
                    const Spacer(),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Visibility(
                          visible: model.promo,
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 3),
                                child: AppText.title(
                                    fontWeight: FontWeight.w300,
                                    text: r'R$',
                                    fontSize: 16),
                              ),
                              AppText.title(
                                  text: model.valor.toString(),
                                  fontSize: 21,
                                  fontWeight: FontWeight.w300,
                                  decoration: TextDecoration.lineThrough),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Visibility(
                              visible: model.divide,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 2),
                                child: AppText.title(
                                    fontWeight: FontWeight.w300,
                                    text: '${model.qtdParcelas}x de ',
                                    fontSize: 18),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: AppText.title(
                                  text: r'R$', fontSize: 21),
                            ),
                            Visibility(
                              visible: model.divide,
                              child: AppText.title(
                                  text: model.promo
                                      ? '${AppConversor.calcularValorDaParcela(model.valorPromocional, model.qtdParcelas)}'
                                      : '${AppConversor.calcularValorDaParcela(model.valor, model.qtdParcelas)}',
                                  fontSize: 28),
                            ),
                            Visibility(
                              visible: !model.divide,
                              child: AppText.title(
                                  text: model.promo
                                      ? '${model.valorPromocional}'
                                      : '${model.valor}',
                                  fontSize: 28),
                            ),
                          ],
                        ),
                      ],
                    ),
                    AppSpacer.spacerWidth(),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // static Widget paymentTypeCard(
  //     {required Function() onTap,
  //     required PaymentModel model,
  //     required double size,
  //     required bool selected}) {
  //   return Padding(
  //     padding: const EdgeInsets.all(12.0),
  //     child: InkWell(
  //       onTap: onTap,
  //       child: Container(
  //         decoration: BoxDecoration(
  //             color:
  //                 selected ? AppThemes.primaryRegular : AppThemes.bgSecundary,
  //             borderRadius: BorderRadius.circular(9),
  //             border: Border.all(color: AppThemes.white)),
  //         child: Padding(
  //           padding: const EdgeInsets.all(12.0),
  //           child: Row(
  //             children: [
  //               Icon(
  //                 model.icon,
  //                 color: selected
  //                     ? AppThemes.white
  //                     : AppThemes.bgRaspadinha,
  //                 size: size,
  //               ),
  //               AppSpacer.spacerWidth(width: 21),
  //               AppText.title(text: model.title, fontSize: 17)
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  static Widget creditCard({
    required FlipCardController flipController,
    required String number,
    required String name,
    required String validity,
    required String cvv,
  }) {
    return FlipCard(
      direction: FlipDirection.VERTICAL,
      controller: flipController,
      front: Container(
        height: 177,
        width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xffD00444),
                  Color(0xffD00444),
                  Color(0xff810C1F),
                ])),
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.title(
                      text: number, fontWeight: FontWeight.w400, fontSize: 23),
                  AppSpacer.spacerHeight(),
                  AppText.title(
                      text: name, fontWeight: FontWeight.w400, fontSize: 19),
                  AppSpacer.spacerHeight(height: 21),
                  Column(
                    children: [
                      AppText.title(
                          text: 'VALIDADE',
                          fontWeight: FontWeight.w400,
                          fontSize: 10),
                      AppText.title(
                          text: validity,
                          fontWeight: FontWeight.w400,
                          fontSize: 19),
                    ],
                  ),
                ],
              ),
              Align(
                alignment: Alignment.bottomRight,
                child: SizedBox(
                  child:
                      Opacity(opacity: 0.3, child: AppLogo.logoAppHeart()),
                ),
              )
            ],
          ),
        ),
      ),
      back: Container(
        height: 177,
        width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xffD00444),
                  Color(0xffD00444),
                  Color(0xff810C1F),
                ])),
        child: Stack(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AppSpacer.spacerWidth(width: 72),
                Container(
                  width: 4,
                  height: 177,
                  color: AppThemes.bgCard,
                ),
                const Spacer(),
                SizedBox(
                  height: 177,
                  child: Padding(
                    padding: const EdgeInsets.all(21.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        AppText.title(
                            text: 'CVV',
                            fontWeight: FontWeight.w400,
                            fontSize: 13),
                        AppText.title(
                            text: cvv,
                            fontWeight: FontWeight.w400,
                            fontSize: 22),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget categories({
    required CategoriesModel model,
    required Function() onTap,
    required bool selected,
    required bool userPremium,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(
              border: Border.all(
                  color: selected ? AppThemes.primaryRegular : AppThemes.bgCard,
                  width: 2),
              borderRadius: BorderRadius.circular(9),
              color: AppThemes.bgCard),
          child: Opacity(
            opacity: 1,
            child: Stack(
              children: [
                Align(
                    alignment: Alignment.bottomRight,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        selected
                            ? Padding(
                                padding: const EdgeInsets.all(3.0),
                                child: Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                      color: Colors.amber,
                                      borderRadius: BorderRadius.circular(160)),
                                  child: const Center(
                                      child: Icon(
                                    Icons.check,
                                    size: 15,
                                    color: AppThemes.white,
                                  )),
                                ),
                              )
                            : Padding(
                                padding: const EdgeInsets.all(3.0),
                                child: Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                      color: Colors.grey,
                                      borderRadius: BorderRadius.circular(160)),
                                ),
                              )
                      ],
                    )),
                Align(
                  alignment: Alignment.topRight,
                  child: Visibility(
                    visible: model.premium == true && userPremium == false,
                    child: Container(
                      decoration: const BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.only(
                              topRight: Radius.circular(9),
                              bottomLeft: Radius.circular(9))),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 8, right: 8, top: 3, bottom: 3),
                        child: AppText.title(
                            text: 'vip', color: AppThemes.bgSecundary),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Flexible(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Visibility(
                              visible: model.status != 'Disponível',
                              child: AppSpacer.spacerHeight(height: 21)),
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 12, right: 12, top: 12),
                            child: AppText.title(
                              text: model.nome,
                              fontSize: 18,
                            ),
                          ),
                          AppSpacer.spacerHeight(height: 9),
                          Padding(
                            padding: const EdgeInsets.only(left: 12, right: 12),
                            child: AppText.description(
                              text: model.descricao,
                            ),
                          ),
                          AppSpacer.spacerHeight(height: 9),
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 12, right: 12, bottom: 12),
                            child: AppText.title(
                              text: "Quantidade: ${model.quantidade}",
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Visibility(
                  visible: model.status != 'Disponível',
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Container(
                      height: 28,
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(9),
                              bottomRight: Radius.circular(9)),
                          color: AppThemes.primaryRegular),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 8, right: 8, top: 3, bottom: 3),
                        child: AppText.title(
                          text: model.status,
                        ),
                      ),
                    ),
                  ),
                ),
                // Align(
                //     child: SizedBox(
                //   height: 51,
                //   width: 51,
                //   child: Image.network(
                //       model.categoriaIcone!.contains('/no-photo-jogos.jpg')
                //           ? ''
                //           : model.categoriaIcone!.replaceAll(
                //               'https://suite14.app.br/',
                //               'https://suite.app.br/api/')),
                // ))
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget cardHateRaspadinha() {
    PartidaController controller = Get.find<PartidaController>();
    return Container(
      color: AppThemes.bgCard,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          shrinkWrap: true,
          children: [
            ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: controller.listSelectedSentencas.length,
                itemBuilder: (c, i) {
                  SentencasModel model = controller.listSelectedSentencas[i];
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Center(
                          child: AppText.title(
                              text: AppConversor.convertTipoGameToString(
                                  value: model.tipo),
                              fontSize: 21),
                        ),
                        AppSpacer.spacerHeight(height: 3),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9),
                            color: Colors.blue,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(21.0),
                            child: Center(
                                child: AppText.title(
                                    text: model.descricao!)),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
            AppSpacer.spacerHeight(),
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: AppText.title(
                  text: 'Quantos foguinhos\nessa rodada merece?', fontSize: 12),
            ),
            SizedBox(
              height: 50,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 5,
                  itemBuilder: (c, i) {
                    return Obx(
                      () => IconButton(
                        onPressed: () {
                          controller.setHate(i + 1);
                        },
                        icon: Icon(
                          FontAwesomeIcons.fire,
                          color: controller.hate >= i + 1
                              ? AppThemes.primaryDark
                              : AppThemes.greyRegular,
                        ),
                      ),
                    );
                  }),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppButtons.suiteButton(
                  context: Get.overlayContext,
                  title: 'Próximo jogador',
                  onTap: () {
                    //controller.finishRaspadinha();
                    controller.nextPlayer();
                    Get.close(0);
                  }),
            )
          ],
        ),
      ),
    );
  }

  static Widget cardHateRoleta(index) {
    PartidaController controller = Get.find<PartidaController>();

    if (controller.interacao[index].sentenca!.complementos!.isNotEmpty) {
    } else {}

    return Container(
      color: AppThemes.bgCard,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ///PRIMEIRA MENSAGEM
                  AppText.title(
                      text: AppConversor.convertTipoGameToString(
                          value: controller.interacao[index].sentenca!.tipo),
                      fontSize: 21),
                  AppSpacer.spacerHeight(height: 3),
                  AppText.description(
                      text: controller.interacao[index].sentenca!.descricao!,
                      fontSize: 18),
                  const Padding(
                    padding: EdgeInsets.only(top: 8, bottom: 8),
                    child: Divider(
                      thickness: 1.2,
                      color: AppThemes.greyRegular,
                    ),
                  ),

                  ///MENSAGEM CASO TENHA RECEPTOR
                  Visibility(
                      visible: controller.interacao[index].sentenca!.tipo ==
                              "INTERACAO" ||
                          controller.interacao[index].sentenca!.tipo ==
                              "INTERACAO_DESAFIO",
                      child: AppSpacer.spacerHeight(height: 3)),
                  Visibility(
                    visible: controller.interacao[index].sentenca!.tipo ==
                            "INTERACAO" ||
                        controller.interacao[index].sentenca!.tipo ==
                            "INTERACAO_DESAFIO",
                    child: AppText.title(text: 'Quem?', fontSize: 19),
                  ),
                  Visibility(
                    visible: controller.interacao[index].sentenca!.tipo ==
                            "INTERACAO" ||
                        controller.interacao[index].sentenca!.tipo ==
                            "INTERACAO_DESAFIO",
                    child: AppText.description(
                        textAlign: TextAlign.end,
                        fontWeight: FontWeight.w400,
                        text: controller.interacao[index].receptor!,
                        fontSize: 18),
                  ),

                  const Divider(
                    thickness: 1.2,
                    color: AppThemes.greyRegular,
                  ),
                  Visibility(
                      visible: controller
                          .interacao[index].sentenca!.complementos!.isNotEmpty,
                      child: AppSpacer.spacerHeight(height: 3)),
                  Visibility(
                    visible: controller
                        .interacao[index].sentenca!.complementos!.isNotEmpty,
                    child: AppText.description(
                        fontSize: 18,
                        text: AppConversor.convertTipoGameToString(
                            value: controller.interacao[index].sentenca!
                                    .complementos!.isNotEmpty
                                ? controller.interacao[index].sentenca!
                                    .complementos![0].descricao!
                                : "vazio")),
                  )
                ],
              ),
            ),
            AppSpacer.spacerHeight(),
            Padding(
              padding: const EdgeInsets.only(left: 12),
              child: AppText.title(
                  text: 'Quantos foguinhos\nessa rodada merece?', fontSize: 12),
            ),
            SizedBox(
              height: 50,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 5,
                  itemBuilder: (c, i) {
                    return Obx(
                      () => IconButton(
                        onPressed: () {
                          controller.setHate(i + 1);
                        },
                        icon: Icon(
                          FontAwesomeIcons.fire,
                          color: controller.hate >= i + 1
                              ? AppThemes.primaryDark
                              : AppThemes.greyRegular,
                        ),
                      ),
                    );
                  }),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppButtons.suiteButton(
                  context: Get.overlayContext,
                  title: 'Próximo jogador',
                  onTap: () {
                    controller.finishAny();
                    Get.close(0);
                  }),
            )
          ],
        ),
      ),
    );
  }
}
