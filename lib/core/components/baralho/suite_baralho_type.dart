import 'package:flutter/material.dart';
import 'package:suite14/core/components/spacer/suite_spacer.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/themes/suite_themes.dart';

class AppBaralhoType {
  static Widget convertCategoryToWidget(
      {required String category, required String descricao}) {
    if (category.toUpperCase().contains('EU NUNCA')) {
      return euNunca(descricao);
    } else {
      return patern(descricao);
    }
  }

  static Widget euNunca(String descricao) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AppText.title(
              textAlign: TextAlign.center,
              text: 'euNunca',
              fontWeight: FontWeight.w600,
              fontSize: 21,
              color: AppThemes.bgCard),
          AppSpacer.spacerHeight(height: 6),
          AppText.title(
              textAlign: TextAlign.center,
              text: descricao.replaceAll('Eu nunca', ''),
              fontWeight: FontWeight.w400,
              color: AppThemes.bgCard,
              fontSize: 27),
        ],
      ),
    );
  }

  static Widget patern(descricao) {
    return AppText.title(
        textAlign: TextAlign.start,
        text: descricao,
        fontWeight: FontWeight.w400,
        color: AppThemes.bgCard,
        fontSize: 18);
  }
}
