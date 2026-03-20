import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suite14/contexts/partida/controller/partida_controller.dart';
import 'package:suite14/contexts/partida/model/sentencas_model.dart';
import 'package:suite14/core/components/alerts/alerts.dart';
import 'package:suite14/core/components/buttons/buttons.dart';
import 'package:suite14/core/components/logo/logo.dart';
import 'package:suite14/core/components/spacer/suite_spacer.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/controller/main_controller.dart';
import 'package:suite14/core/helpers/conversor/suite_conversor.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:tcard/tcard.dart';

class AppBaralhos {
  static Widget baralhos(context) {
    PartidaController controller = Get.find<PartidaController>();
    return controller.finish
        ? Container()
        : Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TCard(
                  controller: controller.tCardController,
                  lockYAxis: true,
                  onEnd: () {
                    controller.finishAny();
                    controller.updateCardOpen();
                  },
                  size: const Size(350, 450),
                  onForward: (e, a) {
                    //adicionar aqui a avaliação da carta
                    //  print(a.cardIndex);
                    // print(e);
                    // print(controller.tCardController.index);
                  },
                  cards: controller.interacao.map((e) {
                    // print(controller.tCardController.index);
                    if (e.sentenca!.id == 100000) {
                      return cardsFirstBaralho(e.sentenca!.descricao!);
                    } else { 
                      return cardsBaralho(
                          model: e.sentenca!,
                          executor: controller.executor,
                          receptor: controller.receptor,
                          context: context,
                          durationCard:
                              controller.interacao[0].sentenca!.duracao!,
                          onTapDuration: () {
                            AppAlertsDialog.alertTime(
                                context: context,
                                duration:
                                    controller.interacao[0].sentenca!.duracao!,
                                controller: controller.countDownController);
                          });
                    }
                  }).toList(),
                ),

                //   AppText.title(text: 'AVALIE ESSA CARTA', fontSize: 12),
                //   SizedBox(
                //     height: 50,
                //     child: ListView.builder(
                //         scrollDirection: Axis.horizontal,
                //         physics: const NeverScrollableScrollPhysics(),
                //         shrinkWrap: true,
                //         itemCount: 5,
                //         itemBuilder: (c, i) {
                //           return Obx(
                //             () => IconButton(
                //               onPressed: () {
                //                 controller.setHate(i + 1);
                //               },
                //               icon: Icon(
                //                 FontAwesomeIcons.fire,
                //                 color: controller.hate >= i + 1
                //                     ? AppThemes.primaryDark
                //                     : AppThemes.greyRegular,
                //               ),
                //             ),
                //           );
                //         }),
                //   ),
              ],
            ),
          );
  }

  static Widget cardsFirstBaralho(String tutorial) {
    return Container(
      decoration: BoxDecoration(
        color: AppThemes.bgCard,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(width: 6, color: AppThemes.white),
      ),
      child: Padding(
        padding: const EdgeInsets.all(21.0),
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),
              AppLogo.logoSuiteGameAppCard(
                  suiteGame: Get.find<MainController>().suiteGame),
              AppText.title(
                  textAlign: TextAlign.center,
                  text: 'Aprenda a Jogar',
                  fontSize: 15),
              AppText.title(
                  textAlign: TextAlign.center, text: tutorial, fontSize: 15),
              AppSpacer.spacerHeight(),
                  const Spacer(),
            ]),
      ),
    );
  }

  static Widget cardsBaralho(
      {required SentencasModel model,
      required String executor,
      required String receptor,
      required int durationCard,
      required VoidCallback onTapDuration,
      required BuildContext context,
      int? teste = 0}) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          color: Color(
              int.parse('0xff${model.categoriaCor!.replaceAll('#', '')}'))),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Container(
          decoration: BoxDecoration(
            color: AppThemes.white,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(),
                  SizedBox(
                      height: 55,
                      width: 155,
                    child: Image.network(
                        model.categoriaIcone!.contains('/no-photo-jogos.jpg')
                            ? ''
                            : model.categoriaIcone!.replaceAll(
                                'https://suite14.app.br/',
                                'https://suite.app.br/api/')),
                  ),
                  const Spacer(),
                  AppText.title(
                      text: model.descricao!,
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      color: AppThemes.bgCard,
                      textAlign: TextAlign.center),
                  const Spacer(),
                  Visibility(
                    visible: model.tipo == "INTERACAO" ||
                        model.tipo == "INTERACAO_DESAFIO",
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText.title(text: '...Quem?', fontSize: 19),
                        Container(
                          constraints: const BoxConstraints(maxWidth: 310),
                          child: AppText.title(
                              textAlign: TextAlign.end,
                              fontWeight: FontWeight.w400,
                              text: receptor,
                              fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Visibility(
                    visible: model.complementos!.isNotEmpty,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText.title(
                            text: AppConversor.convertTipoGameToString(
                                value: model.complementos!.isNotEmpty
                                    ? model.complementos![0].tipo
                                    : "vazio"),
                            fontSize: 19),
                        Container(
                          constraints: const BoxConstraints(maxWidth: 310),
                          child: AppText.title(
                              textAlign: TextAlign.end,
                              fontWeight: FontWeight.w400,
                              text: model.complementos!.isNotEmpty
                                  ? '...${model.complementos![0].descricao!}'
                                  : "",
                              fontSize: 18),
                        ),
                      ],
                    ),
                  ),
                  durationCard > 0
                      ? AppButtons.suiteButton(
                          context: context,
                          title: 'Iniciar o tempo',
                          onTap: onTapDuration)
                      : Container(),
                ]),
          ),
        ),
      ),
    );
  }

  static Widget cardsBaralho2(
      {required SentencasModel model,
      required String executor,
      required String receptor,
      int? teste = 0}) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          color: teste == 0
              ? AppThemes.white
              : teste == 1
                  ? AppThemes.gradient1
                  : teste == 2
                      ? AppThemes.primaryDark
                      : AppThemes.white),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Container(
          decoration: BoxDecoration(
            color: AppThemes.white,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(),
                  AppLogo.logoDrinking(),
                  const Spacer(),
                  AppText.title(
                      text: 'CONTE SUA MELHOR HISTÓRIA DE BEBADO...',
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      color: AppThemes.bgCard,
                      textAlign: TextAlign.center),
                  const Spacer(),
                  AppText.title(
                      text: '...OU BEBA UM SHOT',
                      fontSize: 21,
                      fontWeight: FontWeight.w600,
                      color: AppThemes.primaryDark,
                      textAlign: TextAlign.center),
                  const Spacer(),
                ]),
          ),
        ),
      ),
    );
  }

  static Widget cardsBaralho3(
      {required SentencasModel model,
      required String executor,
      required String receptor,
      int? teste = 0}) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          color: teste == 0
              ? AppThemes.white
              : teste == 1
                  ? AppThemes.gradientBlue3
                  : teste == 2
                      ? AppThemes.primaryDark
                      : AppThemes.white),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Container(
          decoration: BoxDecoration(
            color: AppThemes.white,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(),
                  AppLogo.logoDrinking(),
                  const Spacer(),
                  AppText.title(
                      text:
                          'AJEITADINHA, DEIXE A PESSOA INDICADA AJEITAR SEU PÊNIS...',
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      color: AppThemes.bgCard,
                      textAlign: TextAlign.center),
                  const Spacer(),
                  AppText.title(
                      text: '...GLEICE',
                      fontSize: 21,
                      fontWeight: FontWeight.w600,
                      color: AppThemes.gradientBlue3,
                      textAlign: TextAlign.center),
                  const Spacer(),
                ]),
          ),
        ),
      ),
    );
  }

  static Widget cardsBaralho4(
      {required SentencasModel model,
      required String executor,
      required String receptor,
      int? teste = 0}) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          color: teste == 0
              ? AppThemes.white
              : teste == 1
                  ? AppThemes.gradientFire
                  : teste == 2
                      ? AppThemes.primaryDark
                      : AppThemes.white),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Container(
          decoration: BoxDecoration(
            color: AppThemes.white,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(),
                  AppLogo.logoDrinking(),
                  const Spacer(),
                  AppText.title(
                      text: 'DE UMA CHUPADA NA PESSOA INDICADA...',
                      fontSize: 21,
                      fontWeight: FontWeight.w800,
                      color: AppThemes.bgCard,
                      textAlign: TextAlign.center),
                  const Spacer(),
                  AppText.title(
                      text: '...EM QUEM? GLEICE',
                      fontSize: 21,
                      fontWeight: FontWeight.w600,
                      color: AppThemes.gradientFire,
                      textAlign: TextAlign.center),
                  const Spacer(),
                  AppText.title(
                      text: '...ONDE? NO SOFÁ',
                      fontSize: 21,
                      fontWeight: FontWeight.w600,
                      color: AppThemes.bgCard,
                      textAlign: TextAlign.center),
                  const Spacer(),
                ]),
          ),
        ),
      ),
    );
  }

  static Widget cardsBaralho5(
      {required SentencasModel model,
      required String executor,
      required String receptor,
      int? teste = 0}) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          color: teste == 0
              ? AppThemes.white
              : teste == 1
                  ? AppThemes.successRegular
                  : teste == 2
                      ? AppThemes.primaryDark
                      : AppThemes.white),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Container(
          decoration: BoxDecoration(
            color: AppThemes.white,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(),
                  AppLogo.logoDrinking(),
                  const Spacer(),
                  AppText.title(
                      text:
                          'DE UMA CHUPADA NA PESSOA INDICADA DURANTE O TEMPO...',
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppThemes.bgCard,
                      textAlign: TextAlign.center),
                  const Spacer(),
                  AppText.title(
                      text: '...EM QUEM? GLEICE',
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppThemes.successRegular,
                      textAlign: TextAlign.center),
                  const Spacer(),
                  AppButtons.suiteButton(
                      context: Get.context,
                      title: 'INICIAR O TEMPO',
                      onTap: () {}),
                ]),
          ),
        ),
      ),
    );
  }

  static Widget cardsBaralho6(
      {required SentencasModel model,
      required String executor,
      required String receptor,
      int? teste = 0}) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9),
          color: teste == 0
              ? AppThemes.white
              : teste == 1
                  ? AppThemes.gradientPurple2
                  : teste == 2
                      ? AppThemes.primaryDark
                      : AppThemes.white),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Container(
          decoration: BoxDecoration(
            color: AppThemes.white,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(),
                  Image.asset(
                      '/Users/lucasbrito/apps/suite14/suite14/suite14_ofc/suite_app/suite_app/assets/images/p5.png'),
                  const Spacer(),
                  AppText.title(
                      text: 'BACK ENRRABANDO O FRONT',
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppThemes.bgCard,
                      textAlign: TextAlign.center),
                ]),
          ),
        ),
      ),
    );
  }

  // static Widget cardsBaralho(
  //     {required SentencasModel model,
  //     required String executor,
  //     required String receptor}) {
  //   return Container(
  //     decoration: BoxDecoration(
  //         borderRadius: BorderRadius.circular(9),
  //         border: Border.all(width: 6, color: AppThemes.white),
  //         gradient: LinearGradient(
  //             begin: Alignment.topCenter,
  //             end: Alignment.bottomCenter,
  //             colors: model.tipo == "ACAO"
  //                 ? [
  //                     AppThemes.bgPrimary,
  //                     AppThemes.bgPrimary,
  //                   ]
  //                 : model.tipo == "DESAFIO"
  //                     ? [
  //                         AppThemes.gradientFire1,
  //                         AppThemes.gradientFire,
  //                       ]
  //                     : model.tipo == "PRENDA"
  //                         ? [
  //                             AppThemes.primaryDark,
  //                             AppThemes.primaryDark,
  //                           ]
  //                         : [AppThemes.bgSecundary, AppThemes.bgCard])),
  //     child: Padding(
  //       padding: const EdgeInsets.all(12.0),
  //       child: Column(
  //           mainAxisAlignment: MainAxisAlignment.start,
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             const Spacer(),
  //             AppText.title(
  //                 text:
  //                     AppConversor.convertTipoGameToString(value: model.tipo),
  //                 fontSize: 19),
  //             AppBaralhoType.convertCategoryToWidget(
  //                 category: model.categoria!, descricao: model.descricao!),
  //             const Spacer(),
  //             Visibility(
  //               visible: model.tipo == "INTERACAO" ||
  //                   model.tipo == "INTERACAO_DESAFIO",
  //               child: Column(
  //                 mainAxisAlignment: MainAxisAlignment.start,
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   AppText.title(text: 'Quem?', fontSize: 19),
  //                   Container(
  //                     constraints: const BoxConstraints(maxWidth: 310),
  //                     child: AppText.title(
  //                         textAlign: TextAlign.end,
  //                         fontWeight: FontWeight.w400,
  //                         text: receptor,
  //                         fontSize: 18),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //             const Spacer(),
  //             Visibility(
  //               visible: model.complementos!.isNotEmpty,
  //               child: Column(
  //                 mainAxisAlignment: MainAxisAlignment.start,
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   AppText.title(
  //                       text: AppConversor.convertTipoGameToString(
  //                           value: model.complementos!.isNotEmpty
  //                               ? model.complementos![0].tipo
  //                               : "vazio"),
  //                       fontSize: 19),
  //                   Container(
  //                     constraints: const BoxConstraints(maxWidth: 310),
  //                     child: AppText.title(
  //                         textAlign: TextAlign.end,
  //                         fontWeight: FontWeight.w400,
  //                         text: model.complementos!.isNotEmpty
  //                             ? model.complementos![0].descricao!
  //                             : "",
  //                         fontSize: 18),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           ]),
  //     ),
  //   );
  // }
}
