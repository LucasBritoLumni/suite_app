import 'package:circular_reveal_animation/circular_reveal_animation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suite14/contexts/status_payment/controller/status_payment_controller.dart';
import 'package:suite14/core/components/buttons/buttons.dart';
import 'package:suite14/core/components/logo/logo.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/routes/app_pages.dart';

class SuccessPage extends StatelessWidget {
  const SuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StatusPaymentController>(
        init: StatusPaymentController(),
        builder: (controller) {
          return CircularRevealAnimation(
            animation: controller.animationController!,
            child: Scaffold(
              backgroundColor: AppThemes.bgPrimary,
              body: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: Container(
                      width: 300,
                      decoration: BoxDecoration(
                          color: AppThemes.bgCard,
                          borderRadius: BorderRadius.circular(9)),
                      child: Padding(
                        padding: const EdgeInsets.all(21.0),
                        child: Column(
                          children: [
                            AppLogo.suiteGameApp(),
                            AppText.title(
                                text: 'SUCESSO',
                                fontSize: 28,
                                color: AppThemes.successRegular),
                            const SizedBox(
                              height: 30,
                            ),
                            AppText.title(textAlign: TextAlign.center, text: 'Seu plano já está ativo. Você ira receber um email com o comprovante do pagamento.'),
                            const SizedBox(
                              height: 30,
                            ),
                            AppButtons.suiteButton(
                                context: context,
                                title: 'VOLTAR AO JOGOS',
                                onTap: () {
                                  Get.offAndToNamed(AppRoutes.home);
                                })
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          );
        });
  }
}


/*

   Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppText.description(text: 'Plano'),
                                AppText.title(text: 'Nome do plano'),
                              ],
                            ),
                            const SizedBox(
                              height: 6,
                            ),
                            const Divider(
                              color: AppThemes.greyLight,
                            ),
                            const SizedBox(
                              height: 6,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppText.description(
                                    text: 'Data da aquisição'),
                                AppText.title(
                                    text: DateTime.now().day.toString().length >
                                            1
                                        ? '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}'
                                        : '0${DateTime.now().day}/0${DateTime.now().month}/${DateTime.now().year}'),
                              ],
                            ),
                            const SizedBox(
                              height: 6,
                            ),
                            const Divider(
                              color: AppThemes.greyLight,
                            ),
                            const SizedBox(
                              height: 6,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppText.description(text: 'Valor do plano'),
                                AppText.title(text: r'R$ 59,90'),
                              ],
                            ),
                            const SizedBox(
                              height: 6,
                            ),
                            const Divider(
                              color: AppThemes.greyLight,
                            ),
                            const SizedBox(
                              height: 6,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppText.description(text: 'Deconto'),
                                AppText.title(text: r' - R$ 9,90'),
                              ],
                            ),
                            const SizedBox(
                              height: 6,
                            ),
                            const Divider(
                              color: AppThemes.greyLight,
                            ),
                            const SizedBox(
                              height: 6,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                AppText.description(text: 'Valor final'),
                                AppText.title(text: r'R$ 50,00'),
                              ],
                            ),
                              const SizedBox(
                              height: 30,
                            ),
 */