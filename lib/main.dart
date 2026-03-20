import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suite14/core/binding/binding.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/core/themes/theme_controller.dart';
import 'package:suite14/core/controllers/translation_controller.dart';
import 'package:suite14/routes/app_pages.dart';
import 'package:suite14/l10n/intl_localizations.dart';
import 'dart:io';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa os controladores principais
  Get.put(ThemeController());
  Get.put(TranslationController());
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<TranslationController>(
      builder: (translationController) => GetMaterialApp(
        initialBinding: AppBinding(),
        initialRoute: AppRoutes.splash,
        
        // Configuração de localização integrada com GetX
        locale: translationController.currentLanguage == 'en'
            ? const Locale('en', '')
            : const Locale('pt', 'BR'),
            
        fallbackLocale: const Locale('pt', 'BR'),
        
        // Locales suportados pelo sistema oficial
        supportedLocales: AppLocalizations.supportedLocales,
        
        // Delegates de localização - incluindo o AppLocalizations oficial
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        
        getPages: AppPages.pages,
        scrollBehavior: MyScrollBehavior(),
        debugShowCheckedModeBanner: false,
        theme: AppThemes.lightTheme,
        darkTheme: AppThemes.lightTheme,
        themeMode: ThemeMode.dark,
        title: 'Suite - Jogos de Cartas',
      ),
    );
  }
}

class MyScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
      };
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
