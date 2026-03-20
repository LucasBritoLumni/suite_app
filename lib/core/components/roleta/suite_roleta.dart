import 'dart:math';

import 'package:flutter/material.dart';
import 'package:suite14/core/components/alerts/alerts.dart';
import 'package:suite14/core/components/cards/suite_cards.dart';
import 'package:suite14/core/components/roleta/roleta_widget.dart';
import 'package:suite14/core/themes/suite_themes.dart';

class AppRoleta {
  static Widget roleta(context) {
    return SizedBox(
      child: Column(
        children: [
          SpinningWheel(
            image: Image.asset('assets/images/suite_roleta.png'),
            width: 350,
            height: 350,
            initialSpinAngle: Random().nextDouble() * pi * 2,
            spinResistance: 0.5,
            dividers: 6,
            onUpdate: (v) {},
            onEnd: (e) {
      
              AppAlertsDialog.alertOutWidget(
                  context: context,
                  widget: AppCards.cardHateRoleta(e == 6 ? 0 : e));
            },
            secondaryImage: RotationTransition(
                turns: const AlwaysStoppedAnimation(21 / 360),
                child: Image.asset('assets/images/suite_pin.png')),
            secondaryImageHeight: 110,
            secondaryImageWidth: 110,
            canInteractWhileSpinning: false,
          ),
        ],
      ),
    );
  }

  // static Widget roleta() {
  //   PartidaController controller = Get.find<PartidaController>();
  //   return Stack(
  //     alignment: Alignment.topCenter,
  //     children: [
  //       InkWell(
  //         onTap: () {
  //           controller.rouletteController!
  //               .rollTo(3, offset: controller.random.nextDouble());
  //         },
  //         child: SizedBox(
  //           width: 260,
  //           height: 260,
  //           child: Padding(
  //             padding: const EdgeInsets.only(top: 30),
  //             child: Roulette(
  //               // Provide controller to update its state
  //               controller: controller.rouletteController!,
  //               // Configure roulette's appearance
  //               style: const RouletteStyle(
  //                 dividerThickness: 4,
  //                 textLayoutBias: .8,
  //                 centerStickerColor: Color(0xFF45A3FA),
  //               ),
  //             ),
  //           ),
  //         ),
  //       ),
  //       const Icon(FontAwesomeIcons.beerMugEmpty),
  //     ],
  //   );
  // }
}

class RouletteScore extends StatelessWidget {
  final int selected;

  final Map<int, String> labels = {
    1: '1000\$',
    2: '400\$',
    3: '800\$',
    4: '7000\$',
    5: '5000\$',
    6: '300\$',
    7: '2000\$',
    8: '100\$',
  };

  RouletteScore(this.selected, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text('${labels[selected]}',
        style: const TextStyle(
            fontStyle: FontStyle.italic,
            fontSize: 24.0,
            color: AppThemes.white));
  }
}
