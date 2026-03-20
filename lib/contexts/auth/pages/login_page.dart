import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:suite14/contexts/auth/controller/auth_controller.dart';
import 'package:suite14/contexts/auth/pages/recovary_pass_page.dart';
import 'package:suite14/core/components/alerts/alerts.dart';
import 'package:suite14/core/components/buttons/buttons.dart';
import 'package:suite14/core/components/inputs/input_with_icon.dart';
import 'package:suite14/core/components/logo/logo.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/routes/app_pages.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final FocusScopeNode node = FocusScope.of(context);

    return GetBuilder<AuthController>(
      init: AuthController(),
      builder: (controller) {
        return Scaffold(
          body: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Padding(
                padding: const EdgeInsets.all(21.0),
                child: Form(
                  key: controller.signInFormKey,
                  child: Center(
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            AppLogo.suiteGameApp(),
                            const SizedBox(height: 15),
                            AppText.title(text: 'Entre', fontSize: 21),
                            const SizedBox(height: 9),
                            AppText.description(
                              text: 'Para começar a diversão!',
                            ),
                            const SizedBox(height: 33),
                            AppFormInputFieldWithIcon(
                              controller: controller.emailController,
                              iconPrefix: Icons.email,
                              maxLines: 1,
                              textInputAction: TextInputAction.next,
                              labelText: 'Email',
                              inputBorder: InputBorder.none,
                              keyboardType: TextInputType.emailAddress,
                              autofocus: false,
                              validator: (value) {
                                return null;

                                // return Validator.cpf(value);
                              },
                              onFieldSubmitted: (_) => node.nextFocus(),
                              onChanged: (_) => {},
                              onSaved: (_) => {},
                            ),
                            const SizedBox(height: 21),
                            AppFormInputFieldWithIcon(
                              labelText: 'Senha',
                              iconPrefix: Icons.lock,
                              minLines: 1,
                              controller: controller.passwordController,
                              validator: (_) => null,
                              onEditingComplete: () {
                                // controller.setLoginFunction(context);
                              },
                              obscureText: controller.obscureText,
                              newIcon: controller.obscureText
                                  ? FontAwesomeIcons.eyeSlash
                                  : FontAwesomeIcons.eye,
                              hasNewIcon: true,
                              maxLines: 1,
                              iconFunction: () {
                                controller.setObscureText();
                              },
                              onChanged: (_) {},
                              onSaved: (_) {},
                              onFieldSubmitted: (_) => node.unfocus(),
                              textInputAction: TextInputAction.done,
                            ),
                            const SizedBox(height: 15),
                            Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    controller.setRemember();
                                  },
                                  child: Container(
                                    width: 15,
                                    height: 15,
                                    decoration:  BoxDecoration(
                                      color: controller.isRemember
                                          ? AppThemes.primaryRegular
                                          : AppThemes.bgPrimary,
                                      border: Border.all(
                                        color: AppThemes.primaryRegular,
                                      ),
                                      borderRadius: BorderRadius.circular(3),
                                    ),
                                    child: controller.isRemember
                                        ? const Icon(
                                            Icons.check,
                                            color: AppThemes.white,
                                            size: 9,
                                          )
                                        : Container(),
                                  ),
                                ),
                                const SizedBox(width: 3),
                                InkWell(
                                  onTap: () {
                                    controller.setRemember();
                                  },
                                  child: AppText.title(
                                    text: ' Manter conectado ?',
                                  ),
                                ),
                                const Spacer(),
                                InkWell(
                                  onTap: () {
                                    AppAlertsDialog.alertOutWidget(
                                      context: context,
                                      widget: const RecovaryPasswordPage(),
                                    );
                                  },
                                  child: AppText.description(
                                    text: 'Esqueci minha ',
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    AppAlertsDialog.alertOutWidget(
                                      context: context,
                                      widget: const RecovaryPasswordPage(),
                                    );
                                  },
                                  child: AppText.title(
                                    text: 'senha!',
                                    color: AppThemes.primaryRegular,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 41),
                            Align(
                              alignment: Alignment.center,
                              child: AppButtons.suiteButtonWithLoading(
                                onTap: () {
                                  controller.login(context, false);
                                  // Get.offNamed(AppRoutes.gamesHome);
                                },
                                context: context,
                                isLoading: controller.isLoadingLogin,
                                title: 'ENTRAR',
                              ),
                            ),
                            const SizedBox(height: 15),
                            InkWell(
                              onTap: () {
                                Get.toNamed(AppRoutes.register);
                              },
                              child: Center(
                                child: AppText.description(
                                  text: 'Ainda não tem uma conta?',
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                Get.toNamed(AppRoutes.register);
                              },
                              child: Center(
                                child: AppText.title(
                                  text: 'Criar conta!',
                                  color: AppThemes.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 15),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
