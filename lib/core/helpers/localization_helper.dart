import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suite14/l10n/intl_localizations.dart';
import 'package:suite14/core/controllers/translation_controller.dart';

/// Helper para facilitar o acesso às traduções
/// Integra o sistema oficial de localização do Flutter com GetX
class LocalizationHelper {
  
  /// Obtém as localizações do contexto atual
  static AppLocalizations? _getLocalizations(BuildContext context) {
    try {
      return AppLocalizations.of(context);
    } catch (e) {
      return null;
    }
  }
  
  /// Método principal para obter traduções
  /// Usar: LocalizationHelper.of(context).appName
  static AppLocalizations of(BuildContext context) {
    final localizations = _getLocalizations(context);
    if (localizations != null) {
      return localizations;
    }
    
    // Fallback em caso de erro - não deveria acontecer em produção
    throw FlutterError(
      'LocalizationHelper.of() called with a context that does not contain '
      'a AppLocalizations ancestor. This usually happens when the context '
      'used comes from a widget above the MaterialApp.'
    );
  }
  
  /// Método conveniente para acessar traduções via GetX
  /// Útil quando não há context disponível
  static String getTranslation(String key) {
    // Aqui você pode implementar um mapeamento direto para casos sem context
    // Por enquanto, retorna a chave como indicativo
    return key;
  }
  
  /// Verifica se uma locale é suportada
  static bool isLocaleSupported(Locale locale) {
    return AppLocalizations.supportedLocales.contains(locale);
  }
  
  /// Obtém a locale atual do sistema
  static Locale getCurrentLocale() {
    final translationController = Get.find<TranslationController>();
    return translationController.currentLanguage == 'en'
        ? const Locale('en', '')
        : const Locale('pt', 'BR');
  }
}

/// Extension para facilitar o acesso às traduções em qualquer BuildContext
extension LocalizationExtension on BuildContext {
  AppLocalizations get l10n => LocalizationHelper.of(this);
  
  /// Shortcut para traduções comuns
  String translate(String key) {
    return LocalizationHelper.getTranslation(key);
  }
}