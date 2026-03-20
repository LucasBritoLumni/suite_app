import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:suite14/contexts/profile/controller/profile_controller.dart';
import 'package:suite14/core/components/appbar/appbar.dart';
import 'package:suite14/core/components/banners/banners.dart';
import 'package:suite14/core/components/loading/loading.dart';
import 'package:suite14/core/components/spacer/suite_spacer.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/controller/main_controller.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/routes/app_pages.dart';
import 'package:url_launcher/url_launcher_string.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileController>(
      init: ProfileController(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: AppThemes.bgPrimary,
          appBar: AppAppBar.appBarBack(
            onTap: () {
              Get.back();
            },
          ),
          body: controller.isLoading
              ? AppLoading.widgetWithLoading()
              : Center(
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 10,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          if (Get.find<MainController>().user.plan == "FREE")
                            Padding(
                              padding: const EdgeInsets.only(bottom: 21),
                              child: AppBannerPayment.premium(),
                            ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12,),
                            child: Row(
                              children: [
                                const Icon(
                                  FontAwesomeIcons.user,
                                  size: 24,
                                  color: AppThemes.white,
                                ),
                                AppSpacer.spacerWidth(),
                                AppText.title(text: controller.user!.name!),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12, top: 21),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.email,
                                  size: 24,
                                  color: AppThemes.white,
                                ),
                                AppSpacer.spacerWidth(),
                                AppText.title(text: controller.user!.email!),
                              ],
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              Get.toNamed(AppRoutes.plans);
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 12, top: 21),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.attach_money_rounded,
                                    size: 24,
                                    color: AppThemes.white,
                                  ),
                                  AppSpacer.spacerWidth(),
                                  AppText.title(
                                    text: controller.userPremium
                                        ? 'VOCÊ É VIP'
                                        : 'Ver Planos',
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (Get.find<MainController>().user.plan == "FREE")
                            InkWell(
                              onTap: () {
                                // Get.toNamed(AppRoutes.plans);
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 12,
                                  top: 21,
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.favorite,
                                      size: 24,
                                      color: AppThemes.white,
                                    ),
                                    AppSpacer.spacerWidth(),
                                    AppText.title(text: 'Recuperar Assinatura'),
                                  ],
                                ),
                              ),
                            ),
                      
                          const Spacer(),
                          InkWell(
                            onTap: () {
                              Get.find<MainController>().signout();
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 12, top: 21),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.exit_to_app,
                                    size: 24,
                                    color: AppThemes.white,
                                  ),
                                  AppSpacer.spacerWidth(),
                                  AppText.title(text: 'SAIR DA CONTA'),
                                ],
                              ),
                            ),
                          ),
                          Visibility(
                            visible: false,
                            child: InkWell(
                              onTap: () {
                                Get.toNamed(AppRoutes.players);
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  bottom: 12,
                                  top: 21,
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      FontAwesomeIcons.gamepad,
                                      size: 24,
                                      color: AppThemes.white,
                                    ),
                                    AppSpacer.spacerWidth(),
                                    AppText.title(
                                      text: 'Editar lista de jogadores',
                                      fontSize: 16,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          AppText.textButtonUnderline(
                            text: 'política de privacidade'.toUpperCase(),
                            // onPressed: ()=>Modular.to.pushNamed(AppRoutes.termsPrivacyPolicy),
                            onPressed: () async {
                              await launchUrlString(
                                'https://suite14-site.vercel.app/politicas',
                              );
                            },
                          ),
                          AppText.title(text: 'e', fontSize: 14),
                          AppText.textButtonUnderline(
                            text: 'termos de uso'.toUpperCase(),
                            // onPressed: ()=>Modular.to.pushNamed(AppRoutes.termsOfUse),
                            onPressed: () async {
                              await launchUrlString(
                                'https://suite14-site.vercel.app/termos',
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
        );
      },
    );
  }
}
