import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/themes/suite_themes.dart';

class AppLoading {
  static Widget suiteLoadingScaffold({required String title}) {
    return Scaffold(
        backgroundColor: AppThemes.bgPrimary,
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: SizedBox(
                  height: 100,
                  width: 100,
                  child: Center(
                    child: SizedBox(
                      width: 50,
                      child: LoadingAnimationWidget.staggeredDotsWave(
                        color: AppThemes.primaryRegular,
                        size: 50,
                      ),
                    ),
                  ),
                ),
              ),
              AppText.title(text: title),
            ],
          ),
        ));
  }

  static Widget loadingGames() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: LoadingAnimationWidget.threeArchedCircle(
            color: AppThemes.primaryDark,
            size: 50,
          ),
        ),
        AppText.title(text: 'Carregando...')
      ],
    );
  }

  static Widget widgetWithLoading() {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: SizedBox(
              height: 100,
              width: 100,
              child: Center(
                child: SizedBox(
                  width: 50,
                  child: LoadingAnimationWidget.staggeredDotsWave(
                    color: AppThemes.primaryRegular,
                    size: 50,
                  ),
                ),
              ),
            ),
          ),
          AppText.title(text: 'Carregando...'),
        ],
      ),
    );
  }

    static Widget loading({Color? color = AppThemes.primaryRegular, double? size = 15}) {
    return LoadingAnimationWidget.fourRotatingDots(color: color!, size: size!);
  }
}
