import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/core/utils/constants.dart';

import '../controller/onboarding_controller.dart';
import '../model/onboarding_item_model.dart';
import '../widget/onboarding_card.dart';
import '../widget/progress_indicator.dart';

/// Página principal do onboarding
class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
   
    return GetBuilder<OnboardingController>(
      init: OnboardingController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppThemes.dark,
          extendBody: true,
          extendBodyBehindAppBar: true,
          body: Stack(
            children: [
              // Conteúdo principal que ocupa toda a tela
              if (controller.currentPage == 0)
                OnboardingCard(item: OnboardingData.items[0], isActive: true),
              if (controller.currentPage == 1)
                OnboardingCard(item: OnboardingData.items[1], isActive: true),
              if (controller.currentPage == 2)
                OnboardingCard(item: OnboardingData.items[2], isActive: true),
              if (controller.currentPage == 3)
                OnboardingCard(item: OnboardingData.items[3], isActive: true),
         
        
              // Indicador de progresso sobreposto no topo
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black.withOpacity(0.1), Colors.transparent],
                      ),
                    ),
                    child: Obx(() {
                      return OnboardingProgressIndicator(
                        totalPages: OnboardingData.items.length,
                        currentPage: controller.currentPage,
                      );
                    }),
                  ),
                ),
              ),
        
              // Botões de navegação sobrepostos na parte inferior
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.3),
                        Colors.black.withOpacity(0.1),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: SafeArea(child: _buildNavigationButtons(controller)),
                ),
              ),
            ],
          ),
        );
      }
    );
  }

  

  /// Constrói os botões de navegação na parte inferior
  Widget _buildNavigationButtons(OnboardingController controller) {
    return Obx(() {
      return Container(
        padding: const EdgeInsets.all(AppConstants.largePadding),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Botão Voltar
            _buildBackButton(controller),

            // Botão Pular
            _buildSkipButton(controller),

            // Botão Próximo/Começar
            _buildNextButton(controller),
          ],
        ),
      );
    });
  }

  /// Constrói o botão voltar
  Widget _buildBackButton(OnboardingController controller) {
    return SizedBox(
      width: 80,
      child: controller.isFirstPage
          ? const SizedBox.shrink()
          : TextButton(
              onPressed: () {
                controller.pauseAutoPlay();
                controller.previousPage();
                // Retoma autoplay após 2 segundos
                Future.delayed(const Duration(milliseconds: 10), () {
                  controller.resumeAutoPlay();
                });
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  vertical: AppConstants.smallPadding,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.arrow_back_ios,
                    size: 16,
                    color: AppThemes.buttonEnablePrimary,
                  ),
                  const SizedBox(width: 4),
                  AppText.title(
                    text: 'Voltar',
                    color: AppThemes.buttonEnablePrimary,
                  ),
                ],
              ),
            ),
    );
  }

  /// Constrói o botão pular
  Widget _buildSkipButton(OnboardingController controller) {
    return controller.isLastPage
        ? const SizedBox(width: 80)
        : TextButton(
            onPressed: () {
              log('OnboardingPage: Pular onboarding');
              controller.skipOnboarding();
            },
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                vertical: AppConstants.smallPadding,
              ),
            ),
            child: AppText.title(
              text: 'Pular',
              color: AppThemes.buttonEnablePrimary,
            ),
          );
  }

  /// Constrói o botão próximo/começar
  Widget _buildNextButton(OnboardingController controller) {
    return SizedBox(
      width: 120,
      child: ElevatedButton(
        onPressed: () {
          log(
            'OnboardingPage: Botão próximo/começar pressionado ${controller.currentPage}',
          );
          if (controller.isLastPage) {
            controller.completeOnboarding();
          } else {
            controller.pauseAutoPlay();
            controller.nextPage();
            // Retoma autoplay após 2 segundos
            Future.delayed(const Duration(seconds: 2), () {
              controller.resumeAutoPlay();
            });
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppThemes.primaryRegular,
          foregroundColor: AppThemes.primaryRegular,
          padding: const EdgeInsets.symmetric(
            vertical: AppConstants.defaultPadding,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          elevation: 2,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            AppText.title(
              text: controller.isLastPage ? 'Começar' : 'Próximo',
              color: AppThemes.bgPrimary,
            ),
            if (!controller.isLastPage) ...[
              const SizedBox(width: 8),
               Icon(Icons.arrow_forward_ios, size: 16,  color: AppThemes.bgPrimary,),
            ],
          ],
        ),
      ),
    );
  }
}
