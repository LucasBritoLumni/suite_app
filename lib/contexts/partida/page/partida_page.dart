import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:get/get.dart';
import 'package:suite14/contexts/partida/controller/partida_controller.dart';
import 'package:suite14/core/components/appbar/appbar.dart';
import 'package:suite14/core/components/buttons/buttons.dart';
import 'package:suite14/core/components/loading/loading.dart';
import 'package:suite14/core/components/spacer/suite_spacer.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/helpers/conversor/suite_conversor.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/core/utils/enuns.dart';

class PartidaPage extends StatefulWidget {
  const PartidaPage({super.key});

  @override
  State<PartidaPage> createState() => _PartidaPageState();
}

class _PartidaPageState extends State<PartidaPage> {

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartidaController>(
      init: PartidaController(),
      builder: (controller) {
        return PopScope(
          canPop: false,
          child: Scaffold(
            appBar: AppAppBar.appBarBackPartida(
              onTap: () {
                Get.back();
              },
              elevation: 0,
              color: Colors.transparent,
              onTapQuestion: () {},
            ),
            backgroundColor: AppThemes.bgPrimary,
            body: controller.isLoading
                ? AppLoading.widgetWithLoading()
                : Stack(
                    children: [
                      // Background artístico
                      //_buildArtisticBackground(),
                      
                      // Conteúdo principal
                      SafeArea(
                        child: Column(
                          children: [
                            Expanded(
                              child: Center(
                                child: Container(
                                  constraints: const BoxConstraints(maxWidth: 500),
                                  child: ListView(
                                    physics: controller.typeGame == TypeGame.baralho
                                        ? null
                                        : const NeverScrollableScrollPhysics(),
                                    children: [
                                      AppSpacer.spacerHeight(),
                                      Center(
                                        child: AppText.title(
                                          fontWeight: FontWeight.w400,
                                          text: 'É A SUA VEZ:',
                                          fontSize: 18,
                                        ),
                                      ),
                                      Center(
                                        child: AppText.title(
                                          text: controller.typeGame == TypeGame.raspadinha
                                              ? controller.playersList[controller.playerRapadinha]
                                              : controller.executor,
                                          fontSize: 21,
                                        ),
                                      ),
                                      AppConversor.gameRounded(
                                        typeGame: controller.typeGame!,
                                        context: context,
                                      ),
                                      Visibility(
                                        visible: controller.finish,
                                        child: AppSpacer.spacerHeight(height: 21),
                                      ),
                                      Visibility(
                                        visible: controller.finish,
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          children: [
                                            Center(
                                              child: AppText.title(
                                                text: 'RODADA FINALIZADA',
                                                fontSize: 21,
                                              ),
                                            ),
                                            AppSpacer.spacerWidth(),
                                            AppButtons.suiteButtonWithLoading(
                                              context: context,
                                              title: 'Ir para próxima',
                                              onTap: () {
                                                controller.finishAny();
                                              },
                                              isLoading: false,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }

  /// Constrói o background artístico com manchas coloridas borradas
  Widget _buildArtisticBackground() {
    return Stack(
      children: [
        // Base branca
        Container(
          width: double.infinity,
          height: double.infinity,
          color: AppThemes.bgPrimary,
        ),

        // Manchas de cor fixas
        Stack(
          children: _buildColorBlobs(),
        ),

        // BackdropFilter para criar o efeito blur
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 80.0, sigmaY: 80.0),
          child: Container(
            width: double.infinity,
            height: double.infinity,
            color: Colors.transparent,
          ),
        ),

        // Overlay sutil para suavizar ainda mais
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppThemes.bgPrimary.withValues(alpha: 0.2),
                AppThemes.bgPrimary.withValues(alpha: 0.1),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Cria as manchas de cor fixas
  List<Widget> _buildColorBlobs() {
    // Manchas fixas sem animação
    List<Widget> blobs = [
      // Mancha superior esquerda
      Positioned(
        top: -50,
        left: -80,
        child: Opacity(
          opacity: 0.7,
          child: Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              color: AppThemes.primaryDark.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),

      // Mancha superior direita
      Positioned(
        top: 80,
        right: -80,
        child: Opacity(
          opacity: 0.8,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: AppThemes.primaryDark.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),

      // Mancha inferior esquerda
      Positioned(
        bottom: 150,
        left: -70,
        child: Opacity(
          opacity: 0.8,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: AppThemes.primaryDark.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),

      // Mancha inferior direita
      Positioned(
        bottom: -20,
        right: -90,
        child: Opacity(
          opacity: 0.6,
          child: Container(
            width: 210,
            height: 210,
            decoration: BoxDecoration(
              color: AppThemes.primaryDark.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    ];

    return blobs;
  }
}
