import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suite14/core/helpers/localization_helper.dart';
import 'package:suite14/core/controllers/translation_controller.dart';

/// Exemplos de como usar o novo sistema de localização
/// integrado entre Flutter oficial e GetX
class LocalizationExamples extends StatelessWidget {
  const LocalizationExamples({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.appName), // Usando extension
        actions: [
          // Botão para trocar idioma
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () => _showLanguageDialog(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Uso básico com extension
            _buildSection(
              title: '1. Uso Básico com Extension',
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('App Name: ${context.l10n.appName}'),
                  Text('Confirm: ${context.l10n.confirm}'),
                  Text('Cancel: ${context.l10n.cancel}'),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // 2. Uso com LocalizationHelper
            _buildSection(
              title: '2. Uso com LocalizationHelper',
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Loading: ${LocalizationHelper.of(context).loading}'),
                  Text('Success: ${LocalizationHelper.of(context).success}'),
                  Text('Error: ${LocalizationHelper.of(context).error}'),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // 3. Traduções com parâmetros
            _buildSection(
              title: '3. Traduções com Parâmetros',
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.l10n.greeting('Maria')),
                  Text(context.l10n.welcome('Suite Games')),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // 4. Pluralização
            _buildSection(
              title: '4. Pluralização',
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.l10n.itemCount(0)),
                  Text(context.l10n.itemCount(1)),
                  Text(context.l10n.itemCount(5)),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // 5. Uso com GetX controller
            _buildSection(
              title: '5. Integração com GetX',
              content: GetBuilder<TranslationController>(
                builder: (controller) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Idioma atual: ${controller.getLanguageName(controller.currentLanguage)}'),
                    Text('É português: ${controller.isPortuguese}'),
                    Text('É inglês: ${controller.isEnglish}'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildSection({required String title, required Widget content}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          content,
        ],
      ),
    );
  }
  
  void _showLanguageDialog(BuildContext context) {
    final translationController = Get.find<TranslationController>();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.confirm),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: translationController.supportedLanguages.map((lang) {
            return RadioListTile<String>(
              title: Text(translationController.getLanguageName(lang)),
              value: lang,
              groupValue: translationController.currentLanguage,
              onChanged: (value) {
                if (value != null) {
                  translationController.setLanguage(value);
                  Navigator.of(context).pop();
                }
              },
            );
          }).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(context.l10n.cancel),
          ),
        ],
      ),
    );
  }
}

/// Exemplo de como criar um widget que usa traduções
class TranslatedWidget extends StatelessWidget {
  const TranslatedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              context.l10n.onboardingWelcomeTitle,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(context.l10n.onboardingWelcomeDescription),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {},
                  child: Text(context.l10n.confirm),
                ),
                OutlinedButton(
                  onPressed: () {},
                  child: Text(context.l10n.cancel),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Exemplo de como usar GetX com traduções
class GetXTranslationExample extends GetView<TranslationController> {
  const GetXTranslationExample({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TranslationController>(
      builder: (controller) => Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(context.l10n.appName),
              Text(
                'Idioma: ${controller.getLanguageName(controller.currentLanguage)}',
                style: const TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                context.l10n.greeting('Usuário'),
                style: const TextStyle(fontSize: 24),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  final newLang = controller.currentLanguage == 'pt' ? 'en' : 'pt';
                  controller.setLanguage(newLang);
                },
                child: const Text('Trocar idioma'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}