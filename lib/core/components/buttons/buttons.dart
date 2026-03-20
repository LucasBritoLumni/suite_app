import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/themes/suite_themes.dart';

class AppButtons {
  static Widget suiteButton({
    required context,
    required String title,
    required Function() onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 45,
        width: MediaQuery.of(context).size.width / 1.3,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppThemes.primaryRegular,
                  AppThemes.primaryDark,
                ])),
        child: Center(
            child: AppText.title(text: title, color: Colors.white)),
      ),
    );
  }

  static Widget buttonWithDisable(
      {required context,
      required String title,
      required Function() onTap,
      required bool enable}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 45,
        width: MediaQuery.of(context).size.width / 1.3,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: enable
                    ? [
                        AppThemes.primaryRegular,
                        AppThemes.primaryDark,
                      ]
                    : [AppThemes.greyLight, AppThemes.greyLight])),
        child: Center(
            child: AppText.title(
                text: title,
                color: enable ? Colors.white : AppThemes.greyDarker)),
      ),
    );
  }

  static Widget suiteButtonWithLoading(
      {required context, required title, required onTap, required isLoading}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 45,
        width: MediaQuery.of(context).size.width / 1.5,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            gradient: const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppThemes.primaryRegular,
                  AppThemes.primaryDark,
                ])),
        child: isLoading == true
            ? Center(
                child: SizedBox(
                  width: 30,
                  child: LoadingAnimationWidget.staggeredDotsWave(
                    color: Colors.white,
                    size: 33,
                  ),
                ),
              )
            : Center(
                child: AppText.title(text: title, color: Colors.white)),
      ),
    );
  }

  static Widget suiteButtonWithLoadingAndDisable(
      {required context, required bool enable, required title, required onTap, required isLoading}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 45,
        width: MediaQuery.of(context).size.width / 1.5,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            gradient:  LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: enable ? [
                  AppThemes.primaryRegular,
                  AppThemes.primaryDark,
                ]: [AppThemes.greyLight, AppThemes.greyLight])),
        child: isLoading == true
            ? Center(
                child: SizedBox(
                  width: 30,
                  child: LoadingAnimationWidget.staggeredDotsWave(
                    color:  enable ? Colors.white : AppThemes.bgCard,
                    size: 33,
                  ),
                ),
              )
            : Center(
                child: AppText.title(text: title, color: enable ? Colors.white : AppThemes.bgCard)),
      ),
    );
  }
}
