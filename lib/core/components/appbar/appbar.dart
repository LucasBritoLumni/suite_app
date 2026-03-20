import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:suite14/core/components/logo/logo.dart';
import 'package:suite14/core/components/text/text.dart';
import 'package:suite14/core/themes/suite_themes.dart';
import 'package:suite14/routes/app_pages.dart';

class AppAppBar {
  static appBarBack(
      {double? elevation = 0,
      required void Function()? onTap,
      Color? color ,
      List<Widget>? actions,
      String? title,
      bool? needLogo = true}) {
    return AppBar(
      elevation: elevation,
      backgroundColor: AppThemes.bgPrimary,
      centerTitle: true,
      title: title != null
          ? AppText.title(text: title)
          : needLogo!
              ? AppLogo.suiteGameApp(height: 45, width: 45)
              : Container(),
      iconTheme: const IconThemeData(color: AppThemes.white),
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: const Icon(FontAwesomeIcons.arrowLeft),
        onPressed: onTap,
      ),
      actions: actions,
    );
  }

  static appBarBackPartida(
      {double? elevation = 3,
      required void Function()? onTap,
      required void Function()? onTapQuestion,
      Color? color,
      bool? needLogo = true}) {
    return AppBar(
      elevation: elevation,
      backgroundColor: color ??  AppThemes.bgPrimary,
      centerTitle: true,
      title: needLogo!
          ? AppLogo.suiteGameApp(height: 45, width: 45)
          : Container(),
      iconTheme: const IconThemeData(color: AppThemes.white),
      automaticallyImplyLeading: false,
      
      leading: IconButton(
        icon: const Icon(FontAwesomeIcons.arrowLeft),
        onPressed: onTap,
      ),
      actions: [
        IconButton(
            onPressed: onTapQuestion,
            icon: const Icon(FontAwesomeIcons.circleQuestion))
      ],
    );
  }

  static appBarWithAccount({
    double? elevation = 3,
    required onTap,
  }) {
    return AppBar(
      title: AppLogo.suiteGameApp(height: 35, width: 35),
      elevation: elevation,
      automaticallyImplyLeading: false,
      centerTitle: false,
      backgroundColor: AppThemes.bgCard,
      iconTheme: const IconThemeData(color: AppThemes.white),
      actions: [
        InkWell(
          onTap: () {
            Get.toNamed(AppRoutes.profile);
          },
          child: const Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(
              Icons.person,
              color: Colors.white,
              size: 35,
            ),
          ),
        )
      ],
    );
  }

  static appBarBackWithAccount({
    double? elevation = 0,
    required onTap,
  }) {
    return AppBar(
      // title: AppLogo.suiteGameApp(height: 35, width: 35),
      elevation: elevation,
      automaticallyImplyLeading: false,
      centerTitle: true,
      backgroundColor: AppThemes.bgPrimary,
      iconTheme: const IconThemeData(color: AppThemes.white),
      leading: IconButton(
        icon: const Icon(FontAwesomeIcons.arrowLeft),
        onPressed: onTap,
      ),
      actions: [
        InkWell(
          onTap: () {
            Get.toNamed(AppRoutes.profile);
          },
          child: const Padding(
            padding: EdgeInsets.only(right: 15),
            child: Icon(
              Icons.person,
              color: Colors.white,
              size: 35,
            ),
          ),
        )
      ],
    );
  }
}
