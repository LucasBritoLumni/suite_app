import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:suite14/core/themes/theme_controller.dart';

class AppThemes {
  AppThemes._();

  static final ThemeController _themeController = Get.find<ThemeController>();

  static const Color primaryDarkerest = Color.fromARGB(255, 114, 4, 39);
  static const Color primaryDarker = Color(0xFFA10536);
  static const Color primaryDark = Color(0xFFc40340);
  static const Color primaryRegular = Color(0xFFF60938);
  static const Color primaryLight = Color(0xFFF945B7);
  static const Color primaryLightest = Color(0xFFDF2399);
  static const Color primaryLightestBgCard = Color(0xFFFFBBE6);

  //Neutral Colors
  static const Color greyDarkest2 = Color.fromARGB(255, 39, 39, 39);
  static const Color greyDarkest = Color(0xFF363636);
  static const Color greyDarker = Color(0xFF666666);
  static const Color greyDark = Color(0xFFABABAB);
  static const Color greyRegular = Color(0xFFC7C7C7);
  static const Color greyLight = Color(0xFFE6E6E6);
  static const Color greyLightest = Color(0xFFF2F2F2);
  static const Color greyLightestMore = Color.fromARGB(255, 247, 247, 247);
  static const Color white = Color(0xFFFFFFFF);
  static const Color dark = Color(0xFF1a1a1a);
  static Color white75 = const Color(0xFFFFFFFF).withOpacity(0.75);
  static Color white50 = const Color(0xFFFFFFFF).withOpacity(0.50);
  static Color white25 = const Color(0xFFFFFFFF).withOpacity(0.25);

  //Return Colors
  static const Color successDark = Color(0xFF458723);
  static const Color successRegular = Color(0xFF63C132);
  static Color successLightest = const Color(0xFF63C132).withOpacity(0.30);
  static Color successLight = const Color(0xFF63C132).withOpacity(0.60);
  static const Color errorDark = Color(0xFF630515);
  static const Color errorRegular = Color(0xFFF50D35);
  static Color errorLight = const Color(0xFFF50D35).withOpacity(0.60);
  static Color errorLightest = const Color(0xFFF50D35).withOpacity(0.30);
  static const Color warningDark = Color(0xFFCC8645);
  static const Color warningRegular = Color(0xFFFFA756);
  static Color warningLight = const Color(0xFFFFA756).withOpacity(0.60);
  static Color warningLightest = const Color(0xFFFFA756).withOpacity(0.30);

  static const Color bgRaspadinha = greyDarker;

  //GRADIENT COLORS
  static const Color gradient1 = Color(0xFFF76F94);
  static const Color gradient2 = Color(0xFFF33C60);
  static const Color gradient3 = Color(0xFFF3B046);

  static const Color gradientBlue1 = Color(0xFF6a91ed);
  static const Color gradientBlue2 = Color(0xFF70b5eb);
  static const Color gradientBlue3 = Color(0xFF6faeec);

  static const Color gradientOrange1 = Color(0xFFefa058);
  static const Color gradientOrange2 = Color(0xFFe88d4f);
  static const Color gradientOrange3 = Color(0xFFef9b59);

  static const Color gradientPink1 = Color(0xFFe5557f);
  static const Color gradientPink2 = Color(0xFFe24861);
  static const Color gradientPink3 = Color(0xFFe1546f);

  static const Color gradientRed1 = Color(0xFF9b020b);
  static const Color gradientRed2 = Color(0xFF3f0605);

  static const Color gradientPurple1 = Color(0xFFbe69eb);
  static const Color gradientPurple2 = Color(0xFF876eed);
  static const Color gradientPurple3 = Color(0xFFac6bee);

  static const Color gradientCyan1 = Color(0xFF5ce0c3);
  static const Color gradientCyan2 = Color(0xFF5ad9ac);
  static const Color gradientCyan3 = Color(0xFF5de3cb);

  static const Color gradientFire = Color(0xFFFC6F21);
  static const Color gradientFire1 = Color(0xFFFF0E0E);

  //Text Colors
  static Color get title => _themeController.isDarkMode.value ? white : dark;
  static Color get textPrimary =>
      _themeController.isDarkMode.value ? white : greyDarkest2;
  static Color get textSecundary =>
      _themeController.isDarkMode.value ? white : greyDarker;

  //Icons
  static const Color iconInteractionPrimary = primaryRegular;
  // static const Color iconInteractionSecundary = secundaryRegular;
  static Color get iconPrimary =>
      _themeController.isDarkMode.value ? greyLightest : dark;
  static Color get iconCategory =>
      _themeController.isDarkMode.value ? greyLightest : greyDarkest2;
  static const Color iconSecunday = greyLightestMore;

  //Bgs
  // static const Color darkBg=> _themeController.isDarkMode.value ? Color.fromARGB(255, 12, 15, 17) : Color(0xFFf8f8f8);
  // static const Color darkBgPrimary=> _themeController.isDarkMode.value ? Color(0xFF161C21) : white;
  // static const Color darkBgSecundary=> _themeController.isDarkMode.value ? Color(0xFF2E3841) : Color(0xFFf7f7f7);

  static Color get bgPrimary => _themeController.isDarkMode.value
      ? const Color(0xFF000000)
      : const Color(0xFFf5f6f8);
  static Color get bgSecundary =>
      _themeController.isDarkMode.value ? const Color(0xFF1c1c1c) : white;
  static Color get bgTerciary => _themeController.isDarkMode.value
      ? const Color(0xFF3E3E3F)
      : const Color(0xFFf7f7f7);
  static Color get bgCard =>
      _themeController.isDarkMode.value ? const Color(0xFF1c1c1c) : white;

  // static const Color darkBgPrimary = Color(0xFF222B34);

  static const Color darkBgSecunday = Color(0xFF2E3841);
  static Color lightBgPrimary = const Color(0xFFFFFFFF).withOpacity(0.60);
  static Color lightBgSecunday = const Color(0xFFF2F2F2).withOpacity(0.30);

  // static const Color darkIconPrimary = greyLightest;
  // static const Color darkIconSecunday = greyLightestMore;
  // static const Color lightIconPrimary = dark;
  // static const Color lightIconSecunday = greyRegular;

  ///btn
  static const Color buttonEnablePrimary = primaryRegular;
  static const Color buttonDisable = greyLight;

  static String font1 = "Baloo2";
  static String font2 = "Dongle";

  static final ThemeData lightTheme = ThemeData(
    primaryColor: white,
    scaffoldBackgroundColor: bgPrimary,
    brightness: Brightness.dark,
    appBarTheme: AppBarTheme(backgroundColor: bgSecundary),
    iconTheme: const IconThemeData(color: dark),
    cardColor: bgSecundary,
    cardTheme: CardThemeData(color: bgSecundary),
    fontFamily: font1,
    floatingActionButtonTheme:
        FloatingActionButtonThemeData(backgroundColor: bgCard),
    buttonTheme: const ButtonThemeData(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(16),
                topRight: Radius.circular(4),
                topLeft: Radius.circular(4),
                bottomLeft: Radius.circular(4)))),
  );

/*  //the dark theme
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,

    textTheme: const TextTheme(
      bodyText1: TextStyle(),
      bodyText2: TextStyle(),
    ).apply(
      bodyColor: whiteDcpRegular,
      displayColor: Colors.blue,
    ),

    fontFamily: font1,
    scaffoldBackgroundColor: _darkBackgroundColor,
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: _darkPrimaryColor,
    ),
    appBarTheme: AppBarTheme(
        color: _darkBackgroundAppBarColor,
        iconTheme: IconThemeData(color: _lightAppBarIconColor),
        //textTheme: _lightTextTheme,
        centerTitle: true,
        titleTextStyle: TextStyle(fontSize: 18)
    ),
    colorScheme: ColorScheme.dark(
      primary: _darkPrimaryColor,
      primaryVariant: _darkBackgroundColor,

      // secondary: _darkSecondaryColor,
    ),
    snackBarTheme: SnackBarThemeData(
        contentTextStyle: TextStyle(color: Colors.white),
        backgroundColor: _darkBackgroundAlertColor,
        actionTextColor: _darkBackgroundActionTextColor),
    iconTheme: IconThemeData(
      color: _darkIconColor, //_darkIconColor,
    ),
    popupMenuTheme: PopupMenuThemeData(color: _darkBackgroundAppBarColor),
    // textTheme: _darkTextTheme,
    buttonTheme: ButtonThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        buttonColor: _darkPrimaryColor,
        textTheme: ButtonTextTheme.primary),
    unselectedWidgetColor: _darkPrimaryColor,
    inputDecorationTheme: InputDecorationTheme(
      prefixStyle: TextStyle(color: _darkIconColor),
      //labelStyle: TextStyle(color: nevada),
      border: OutlineInputBorder(
          borderSide: BorderSide(width: 1.0),
          borderRadius: BorderRadius.all(
            Radius.circular(8.0),
          )),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _darkBorderColor, width: 1.0),
        borderRadius: BorderRadius.all(Radius.circular(8.0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _darkBorderActiveColor),
        borderRadius: BorderRadius.all(Radius.circular(8.0)),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _darkBorderErrorColor),
        borderRadius: BorderRadius.all(Radius.circular(8.0)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: _darkBorderErrorColor),
        borderRadius: BorderRadius.all(Radius.circular(8.0)),
      ),
      fillColor: _darkInputFillColor,
      //focusColor: _darkBorderActiveColor,
    ),
  );*/
}



/* inputDecorationTheme: const InputDecorationTheme(


      contentPadding: EdgeInsets.only(left: 24,right: 24),
      counterStyle: TextStyle(
        color: primaryDarK
      ),
      hintStyle: TextStyle(
        color: primaryText
      ),
      suffixStyle: TextStyle(
          color: primaryText
      ),
      prefixStyle: TextStyle(color: primaryDarK),
      border:  OutlineInputBorder(
          borderSide: BorderSide(color: whiteDcpRegular),
          borderRadius: BorderRadius.only(bottomRight: Radius.circular(8),
          topRight: Radius.circular(2),
          topLeft:  Radius.circular(2), bottomLeft:  Radius.circular(2)
         )
      ),
      enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: whiteDcpRegular),

          borderRadius: BorderRadius.only(bottomRight: Radius.circular(8),
              topRight: Radius.circular(2),
              topLeft:  Radius.circular(2), bottomLeft:  Radius.circular(2)
          )
      ),

      focusedBorder: UnderlineInputBorder(

          borderSide: BorderSide(color: primaryDarK),
          borderRadius: BorderRadius.only(bottomRight: Radius.circular(8),
              topRight: Radius.circular(2),
              topLeft:  Radius.circular(2), bottomLeft:  Radius.circular(2)
          )
      ),
      disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: whiteDcpRegular),
          borderRadius: BorderRadius.only(bottomRight: Radius.circular(8),
              topRight: Radius.circular(2),
              topLeft:  Radius.circular(2), bottomLeft:  Radius.circular(2)
          )
      ),
      errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: error),
          borderRadius: BorderRadius.only(bottomRight: Radius.circular(8),
              topRight: Radius.circular(2),
              topLeft:  Radius.circular(2), bottomLeft:  Radius.circular(2)
          )
      ),
      focusedErrorBorder: OutlineInputBorder(

          borderRadius: BorderRadius.only(bottomRight: Radius.circular(8),
              topRight: Radius.circular(2),
              topLeft:  Radius.circular(2), bottomLeft:  Radius.circular(2)
          )
      ),
      fillColor: whiteDcpRegular
    ),*/