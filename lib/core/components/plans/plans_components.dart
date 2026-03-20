import 'package:flutter/material.dart';
import 'package:suite14/core/components/spacer/suite_spacer.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/themes/suite_themes.dart';

class AppPlansComponents {
  static textBenefit(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.star,
            color: AppThemes.white,
            size: 15,
          ),
          AppSpacer.spacerWidth(width: 9),
          Container(
            constraints: const BoxConstraints(maxWidth: 300),
            child: AppText.title(
                text: text,
                fontSize: 18,
                fontFamily: AppThemes.font1),
          ),
        ],
      ),
    );
  }
}
