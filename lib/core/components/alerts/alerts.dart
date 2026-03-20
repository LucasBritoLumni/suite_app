import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:suite14/core/components/buttons/buttons.dart';
import 'package:suite14/core/components/inputs/input_with_icon.dart';
import 'package:suite14/core/components/spacer/suite_spacer.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/themes/suite_themes.dart';

class AppAlertsDialog {
  static  alertOutWidget({required context, required Widget widget}) {
    return showGeneralDialog<void>(
      context: context,
      barrierDismissible: false,
      transitionDuration: const Duration(milliseconds: 200),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: animation,
            child: child,
          ),
        );
      },
      pageBuilder: (context, _, __) {
        return SafeArea(
          child: Align(
            child: Container(
              constraints: const BoxConstraints(maxHeight: 600, maxWidth: 350),
              child: Scaffold(
                backgroundColor: Colors.transparent,
                body: Center(
                  child: widget,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  static  addPlayer(
      {required context,
      required Function() onTap,
      required Function() onTap1,
      required Function() onTap2,
      required Function() onTapClose,
      required bool playerExist,
      required RxInt generSelected,
      required RxBool isLoading,
      required TextEditingController textEditingController}) {
    return AppAlertsDialog.alertOutWidget(
        context: context,
        widget: Obx(
          () => Container(
            constraints: const BoxConstraints(maxWidth: 500, maxHeight: 350),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(9),
                color: AppThemes.bgCard),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                          onPressed: onTapClose,
                          icon: const Icon(
                            Icons.close,
                            size: 33,
                            color: AppThemes.white,
                          ))
                    ],
                  ),
                  const Spacer(),
                 AppFormInputFieldWithIcon(
                      controller: textEditingController,
                      iconPrefix: FontAwesomeIcons.gamepad,
                      maxLines: 1,
                      textInputAction: TextInputAction.next,
                      labelText: 'Adicionar jogador',
                      inputBorder: InputBorder.none,
                      keyboardType: TextInputType.emailAddress,
                      autofocus: false,
                      validator: (value) {
                        return null;

                        // return Validator.cpf(value);
                      },
                      onFieldSubmitted: (_) => {},
                      onChanged: (v) {},
                      onSaved: (_) => {}),
                  AppSpacer.spacerHeight(height: 9),
                  AppText.title(text: 'Selecione um'),
                  SizedBox(
                    width: 100,
                    child: Row(
                      children: [
                        IconButton(
                            onPressed: onTap2,
                            icon: Icon(
                              FontAwesomeIcons.venus,
                              color: generSelected.value == 2
                                  ? AppThemes.gradientPurple1
                                  : AppThemes.white,
                              size: 33,
                            )),
                        IconButton(
                            onPressed: onTap1,
                            icon: Icon(
                              FontAwesomeIcons.mars,
                              color: generSelected.value == 1
                                  ? AppThemes.gradientOrange1
                                  : AppThemes.white,
                              size: 33,
                            ))
                      ],
                    ),
                  ),
                  AppSpacer.spacerHeight(height: 21),
                  AppButtons.suiteButtonWithLoading(
                      context: context,
                      title:
                          playerExist ? 'Editar jogador' : 'Adicionar jogador',
                      onTap: onTap, isLoading: isLoading.value),
                  AppSpacer.spacerHeight(),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ));
  }

  // static alertAddPlayer(
  //     {required context,
  //     required GamesController controller,
  //     required Widget widget}) {
  //   return showGeneralDialog<void>(
  //     context: context,
  //     transitionDuration: const Duration(milliseconds: 200),
  //     transitionBuilder: (context, animation, secondaryAnimation, child) {
  //       return FadeTransition(
  //         opacity: animation,
  //         child: ScaleTransition(
  //           scale: animation,
  //           child: child,
  //         ),
  //       );
  //     },
  //     pageBuilder: (context, _, __) {
  //       return SafeArea(
  //         child: Align(
  //           child: Container(
  //             constraints: const BoxConstraints(maxHeight: 600, maxWidth: 350),
  //             child: Scaffold(
  //               backgroundColor: AppThemes.bgPrimary2,
  //               body: Center(
  //                 child: Form(
  //                   key: controller.formKey,
  //                   child: Padding(
  //                     padding: const EdgeInsets.all(16.0),
  //                     child: Column(
  //                       children: [
  //                         Row(
  //                           children: [
  //                             const Spacer(),
  //                             IconButton(
  //                                 onPressed: () {
  //                                   Get.close(0);
  //                                   controller.textFildUserName.clear();
  //                                 },
  //                                 icon: const Icon(
  //                                   Icons.close,
  //                                   color: AppThemes.white,
  //                                   size: 33,
  //                                 )),
  //                           ],
  //                         ),
  //                         const SizedBox(
  //                           height: 9,
  //                         ),
  //                         Flexible(child: widget),
  //                         Obx(
  //                           () => AppButtons.suiteButton(
  //                               context: context,
  //                               title: controller.hasPlayers.value
  //                                   ? 'REMOVER TODOS OS JOGADORES'
  //                                   : 'Adicionar mais jogadores',
  //                               onTap: () {
  //                                 if (controller.hasPlayers.value) {
  //                                   controller.removePlayerString();
  //                                 } else {
  //                                   controller.setNewTextField(
  //                                       'Jogador ${controller.textFildUserName.length + 1}');
  //                                 }
  //                               }),
  //                         ),
  //                         const SizedBox(
  //                           height: 21,
  //                         ),
  //                        Obx(
  //                           () => AppButtons.suiteButtonWithLoading(
  //                             isLoading: controller.isLoadingPlayers,
  //                               context: context,
  //                               title: 'Salvar e começar o jogo',
  //                               onTap: () {
  //                                 controller.setPlayersInMemorie();
  //                               }),
  //                         )
  //                       ],
  //                     ),
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  static alertTime(
      {required BuildContext context,
      required int duration,
      required CountDownController controller}) {
    return AppAlertsDialog.alertOutWidget(
      context: context,
      widget: InkWell(
        onTap: () {
          Get.close(0);
        },
        child: Stack(
          children: [
            Center(
              child: CircularCountDownTimer(
                // Countdown duration in Seconds.
                duration: duration,

                // Countdown initial elapsed Duration in Seconds.
                initialDuration: 0,

                // Controls (i.e Start, Pause, Resume, Restart) the Countdown Timer.
                controller: controller,

                // Width of the Countdown Widget.
                width: MediaQuery.of(context).size.width / 2,

                // Height of the Countdown Widget.
                height: MediaQuery.of(context).size.height / 2,

                // Ring Color for Countdown Widget.
                ringColor: AppThemes.bgCard,

                // Ring Gradient for Countdown Widget.
                ringGradient: null,

                // Filling Color for Countdown Widget.
                fillColor: AppThemes.primaryRegular,

                // Filling Gradient for Countdown Widget.
                fillGradient: const LinearGradient(colors: [
                  AppThemes.gradientBlue1,
                  AppThemes.gradient1,
                  AppThemes.gradient2,
                  AppThemes.gradient3,
                ]),

                // Background Color for Countdown Widget.
                backgroundColor: AppThemes.bgPrimary,

                // Background Gradient for Countdown Widget.
                backgroundGradient: null,

                // Border Thickness of the Countdown Ring.
                strokeWidth: 20.0,

                // Begin and end contours with a flat edge and no extension.
                strokeCap: StrokeCap.round,

                // Text Style for Countdown Text.
                textStyle: const TextStyle(
                  fontSize: 33.0,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),

                // Format for the Countdown Text.
                textFormat: CountdownTextFormat.S,

                // Handles Countdown Timer (true for Reverse Countdown (max to 0), false for Forward Countdown (0 to max)).
                isReverse: true,

                // Handles Animation Direction (true for Reverse Animation, false for Forward Animation).
                isReverseAnimation: false,

                // Handles visibility of the Countdown Text.
                isTimerTextShown: true,

                // Handles the timer start.
                autoStart: true,

                // This Callback will execute when the Countdown Starts.
                onStart: () {
                 
                  controller.start();
                  // Here, do whatever you want
                  debugPrint('Countdown Started');
                },

                // This Callback will execute when the Countdown Ends.
                onComplete: () {
                  // Here, do whatever you want
                  debugPrint('Countdown Ended');
                },

                // This Callback will execute when the Countdown Changes.
                onChange: (String timeStamp) {
                  // Here, do whatever you want
                  debugPrint('Countdown Changed $timeStamp');
                },

                /* 
                  * Function to format the text.
                  * Allows you to format the current duration to any String.
                  * It also provides the default function in case you want to format specific moments
                    as in reverse when reaching '0' show 'GO', and for the rest of the instances follow 
                    the default behavior.
                */
                timeFormatterFunction: (defaultFormatterFunction, duration) {
                  if (duration.inSeconds == 0) {
                    // only format for '0'
                    return "0";
                  } else {
                    // other durations by it's default format
                    return Function.apply(defaultFormatterFunction, [duration]);
                  }
                },
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                    onPressed: () {
                      Get.close(0);
                    },
                    icon: const Icon(
                      Icons.close,
                      color: AppThemes.white,
                      size: 55,
                    )),
              ],
            )
          ],
        ),
      ),
    );
  }
}
