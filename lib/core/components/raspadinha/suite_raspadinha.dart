import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:scratcher/widgets.dart';
import 'package:suite14/contexts/partida/controller/partida_controller.dart';
import 'package:suite14/contexts/partida/model/sentencas_model.dart';
import 'package:suite14/core/components/loading/loading.dart';
import 'package:suite14/core/components/spacer/suite_spacer.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/themes/suite_themes.dart';

class AppRapadinha {
  static Widget raspadinha({required context}) {
    PartidaController controller = Get.find<PartidaController>();
    return SizedBox(
      child: Column(
        children: [
          ///SENTENÇAS JÁ RASPADAS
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
                      AppSpacer.spacerHeight(height: 3),
                      Center(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9),
                            color: AppThemes.primaryRegular,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(21.0),
                            child: Center(
                                child: AppText.title(
                                    text: model.descricao!,
                                    textAlign: TextAlign.center)),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
          AppSpacer.spacerHeight(),

          ///NOME DA RASPADINHA
          AppText.title(
              text: controller.rodadaModel!.jogoNome, fontSize: 18),
          AppSpacer.spacerHeight(),
          controller.isLoadingSentenca
              ? AppLoading.widgetWithLoading()
              : controller.complementoRaspadinhaStatus == false
                  ? Center(
                      child: GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: controller.interacao.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                  childAspectRatio:
                                      controller.interacao.length > 1 ? 2 : 3,
                                  crossAxisCount:
                                      controller.interacao.length > 1 ? 2 : 1),
                          itemBuilder: (c, i) {
                            SentencasModel model =
                                controller.interacao[i].sentenca!;

                            if (controller.idsRaspados.contains(model.id)) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Center(
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(9),
                                      color: AppThemes.primaryDark,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Center(
                                          child: AppText.title(
                                              text: model.descricao!,
                                              textAlign: TextAlign.center)),
                                    ),
                                  ),
                                ),
                              );
                            } else {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Scratcher(
                                  enabled: true,
                                  brushSize: 90,
                                  threshold: 90,
                                  color: AppThemes.bgRaspadinha,
                                  onChange: (value) {
                                    print(value);
                                    if (value > 79.0) {
                                      controller.setAny(
                                          index: i,
                                          sentencasModel: model,
                                          context: context, 
                                          complementos: false);
                                    }
                                  },
                                  onThreshold: () => {},
                                  child: Container(
                                    width: double.infinity,
                                    constraints: const BoxConstraints(
                                        maxHeight: 250, minHeight: 100),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(9),
                                      color: Colors.blue,
                                    ),
                                    child: Center(
                                        child: AppText.title(
                                            text: model.descricao!,
                                            textAlign: TextAlign.center)),
                                  ),
                                ),
                              );
                            }
                          }),
                    )
                  : Center(
                      child: GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: controller.complementosRaspadinha.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                  childAspectRatio:
                                      controller.complementosRaspadinha.length >
                                              1
                                          ? 2
                                          : 3,
                                  crossAxisCount:
                                      controller.complementosRaspadinha.length >
                                              1
                                          ? 2
                                          : 1),
                          itemBuilder: (c, i) {
                            SentencasModel model =
                                controller.complementosRaspadinha[i];

                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Scratcher(
                                brushSize: 30,
                                threshold: 80,
                                color: AppThemes.bgRaspadinha,
                                onChange: (value) {
                                  if (value > 79.0) {
                                    controller.setAny(
                                        index: i,
                                        sentencasModel: model,
                                        context: context, 
                                        complementos: true);
                                  }
                                },
                                onThreshold: () => {},
                                child: Container(
                                  width: double.infinity,
                                  constraints: const BoxConstraints(
                                      maxHeight: 250, minHeight: 100),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(9),
                                    color: Colors.blue,
                                  ),
                                  child: Center(
                                      child: AppText.title(
                                          text: model.descricao!,
                                          textAlign: TextAlign.center)),
                                ),
                              ),
                            );
                          }),
                    ),
        ],
      ),
    );
  }

  static raspadinhaSimples(
      {required List<SentencasModel> sentencas, required List<int> ids}) {}
}
