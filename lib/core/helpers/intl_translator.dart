import 'package:flutter/material.dart';
import 'package:suite14/l10n/intl_localizations.dart';

class IntlTranslator {
  /// Traduz automaticamente uma string usando o sistema intl
  /// Se a string não for uma chave de tradução, retorna a string original
  static String translate(BuildContext context, String text) {
    final l10n = AppLocalizations.of(context);
    
    // Se não conseguir obter as localizações, retorna o texto original
    // Nota: Este helper está deprecated, use LocalizationHelper instead
    
    // Mapeia as chaves para as traduções do intl
    switch (text) {
      case 'appName':
        return l10n.appName;
      case 'confirm':
        return l10n.confirm;
      case 'cancel':
        return l10n.cancel;
      case 'save':
        return l10n.save;
      case 'edit':
        return l10n.edit;
      case 'delete':
        return l10n.delete;
      case 'loading':
        return l10n.loading;
      case 'error':
        return l10n.error;
      case 'success':
        return l10n.success;
      case 'addAllInformation':
        return l10n.addAllInformation;
      case 'euNunca':
        return l10n.euNunca;
      case 'app14':
        return l10n.app14;
      case 'app69':
        return l10n.app69;
      case 'app51':
        return l10n.app51;
      case 'suiteGames':
        return l10n.suiteGames;
      case 'onboardingWelcomeTitle':
        return l10n.onboardingWelcomeTitle;
      case 'onboardingWelcomeDescription':
        return l10n.onboardingWelcomeDescription;
      case 'onboardingSecondTitle':
        return l10n.onboardingSecondTitle;
      case 'onboardingSecondDescription':
        return l10n.onboardingSecondDescription;
      case 'onboardingThirdTitle':
        return l10n.onboardingThirdTitle;
      case 'onboardingThirdDescription':
        return l10n.onboardingThirdDescription;
      case 'onboardingFourthTitle':
        return l10n.onboardingFourthTitle;
      case 'onboardingFourthDescription':
        return l10n.onboardingFourthDescription;
      case 'onboardingFifthTitle':
        return l10n.onboardingFifthTitle;
      case 'onboardingFifthDescription':
        return l10n.onboardingFifthDescription;
      default:
        // Se não for uma chave de tradução, retorna o texto original
        return text;
    }
  }
  
  /// Verifica se uma string é uma chave de tradução
  static bool isTranslationKey(String text) {
    final translationKeys = [
      'appName', 'confirm', 'cancel', 'save', 'edit', 'delete',
      'loading', 'error', 'success', 'addAllInformation', 'euNunca',
      'app14', 'app69', 'app51', 'suiteGames', 'onboardingWelcomeTitle',
      'onboardingWelcomeDescription', 'onboardingSecondTitle',
      'onboardingSecondDescription', 'onboardingThirdTitle',
      'onboardingThirdDescription', 'onboardingFourthTitle',
      'onboardingFourthDescription', 'onboardingFifthTitle',
      'onboardingFifthDescription'
    ];
    
    return translationKeys.contains(text);
  }
} 