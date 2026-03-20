import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suite14/core/controllers/translation_controller.dart';
import 'package:suite14/core/components/text/text.dart';

class LanguageSelector extends StatelessWidget {
  const LanguageSelector({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TranslationController>(
      builder: (controller) {
        return PopupMenuButton<String>(
          icon: const Icon(Icons.language),
          onSelected: (String languageCode) {
            controller.setLanguage(languageCode);
          },
          itemBuilder: (BuildContext context) {
            return controller.supportedLanguages.map((String languageCode) {
              return PopupMenuItem<String>(
                value: languageCode,
                child: Row(
                  children: [
                    Radio<String>(
                      value: languageCode,
                      groupValue: controller.currentLanguage,
                      onChanged: (String? value) {
                        if (value != null) {
                          controller.setLanguage(value);
                        }
                      },
                    ),
                    AppText.subTitle(
                      text: controller.getLanguageName(languageCode),
                    ),
                  ],
                ),
              );
            }).toList();
          },
        );
      },
    );
  }
} 