import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:suite14/l10n/intl_localizations.dart';

class TranslationController extends GetxController {
  static TranslationController get to => Get.find();
  
  final _currentLanguage = 'pt'.obs;
  final _supportedLanguages = ['pt', 'en'];
  
  String get currentLanguage => _currentLanguage.value;
  List<String> get supportedLanguages => _supportedLanguages;
  
  /// Obtém as localizações oficiais do Flutter
  AppLocalizations? getLocalizations(BuildContext context) {
    try {
      return AppLocalizations.of(context);
    } catch (e) {
      return null;
    }
  }
  
  /// Obtém uma tradução usando o sistema oficial
  String tr(BuildContext context, String key, {List<String>? args}) {
    final l10n = getLocalizations(context);
    if (l10n == null) return key;
    
    // Aqui você pode implementar um sistema de mapeamento mais sofisticado
    // Por enquanto, retornamos a chave para indicar que precisa ser implementado
    return key;
  }
  
  @override
  void onInit() {
    super.onInit();
    _loadSavedLanguage();
  }
  
  /// Carrega o idioma salvo
  Future<void> _loadSavedLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedLanguage = prefs.getString('language') ?? 'pt';
      setLanguage(savedLanguage);
    } catch (e) {
      // Em caso de erro, usa português como padrão
      setLanguage('pt');
    }
  }
  
  /// Define o idioma
  Future<void> setLanguage(String languageCode) async {
    if (!_supportedLanguages.contains(languageCode)) {
      languageCode = 'pt';
    }
    
    _currentLanguage.value = languageCode;
    
    // Atualiza o locale do GetX
    Locale locale;
    switch (languageCode) {
      case 'en':
        locale = const Locale('en', '');
        break;
      case 'pt':
      default:
        locale = const Locale('pt', 'BR');
        break;
    }
    
    Get.updateLocale(locale);
    
    // Salva a preferência
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('language', languageCode);
    } catch (e) {
      // Ignora erro ao salvar
    }
  }
  
  /// Obtém o nome do idioma
  String getLanguageName(String languageCode) {
    switch (languageCode) {
      case 'pt':
        return 'Português';
      case 'en':
        return 'English';
      default:
        return 'Português';
    }
  }
  
  /// Verifica se é português
  bool get isPortuguese => currentLanguage == 'pt';
  
  /// Verifica se é inglês
  bool get isEnglish => currentLanguage == 'en';
} 