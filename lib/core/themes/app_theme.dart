import 'package:flutter/material.dart';

class AppTheme {


  static const iconColor = Color.fromRGBO(17, 49, 117, 1);
  static const accentColor = Color.fromRGBO(255, 255, 255, 1);
  static const splashColor = Color.fromRGBO(0, 0, 0, .3);
  static const black = Color.fromRGBO(0, 0, 0, 1);
  static const buttonColor = Color.fromRGBO(236, 34, 48, 1.0);
  static const wvBlue = Color.fromRGBO(36, 54, 113, 1);
  static const primaryColor = Color.fromRGBO(39, 43, 91,1);
  static const wvWhite = Color(0xfff7f6fc);
  static const wvGradientRed = Color.fromRGBO(232, 52, 66, 1.0);

  static const primarySwatch = MaterialColor(_primaryHexValue, _primarySwatchMap);
  static const headingColors = Color.fromRGBO(0, 0, 0, 1);
  static const textColors = Color.fromRGBO(17, 49, 117, 1);
  static const unselectedWidgetColor = Color.fromRGBO(196, 196, 196, 1);
  static const darkBackgroundColor = Color.fromRGBO(72, 72, 72, 1);
  static const lightBackgroundColor = Color.fromRGBO(241, 241, 241, 1);
  static const scaffoldBackgroundColor = Color.fromRGBO(249, 249, 249, 1);
  static const warningColor = Color.fromRGBO(255, 182, 29, 1);
  static const successColor = Color.fromRGBO(3, 172, 50, 1);
  static const activeColor = Color.fromRGBO(19, 168, 158, 1);
  static const errorColor = Colors.red;
  static final containerShadow = BoxShadow(
    color: Colors.black.withOpacity(0.5),
    spreadRadius: .5,
    blurRadius: .5,
    offset: const Offset(0, 1), // changes position of shadow
  );
  static const int _primaryHexValue = 0xCE3234;

  static const Map<int, Color> _primarySwatchMap = {
    50: Color.fromRGBO(0, 0, 0, .1),
    100: Color.fromRGBO(0, 0, 0, .2),
    200: Color.fromRGBO(0, 0, 0, .3),
    300: Color.fromRGBO(0, 0, 0, .4),
    400: Color.fromRGBO(0, 0, 0, .5),
    500: Color.fromRGBO(0, 0, 0, .6),
    600: Color.fromRGBO(0, 0, 0, .7),
    700: Color.fromRGBO(0, 0, 0, .8),
    800: Color.fromRGBO(0, 0, 0, .9),
    900: Color.fromRGBO(0, 0, 0, 1)
  };

  static ThemeData themeData(BuildContext context) {
    return ThemeData(
        fontFamily: 'Inter',
        useMaterial3: false,
        primaryColor: primaryColor,
        scaffoldBackgroundColor: scaffoldBackgroundColor,
        textTheme: const TextTheme(
          displayLarge:
              TextStyle(color: headingColors, fontWeight: FontWeight.bold),
          displayMedium:
              TextStyle(color: headingColors, fontWeight: FontWeight.bold),
          displaySmall:
              TextStyle(color: headingColors, fontWeight: FontWeight.bold),
          headlineMedium:
              TextStyle(color: headingColors, fontWeight: FontWeight.bold),
          headlineSmall:
              TextStyle(color: headingColors, fontWeight: FontWeight.bold),
          titleLarge:
              TextStyle(color: headingColors, fontWeight: FontWeight.bold),
          bodySmall: TextStyle(color: textColors),
          bodyLarge: TextStyle(color: textColors),
          bodyMedium: TextStyle(color: textColors),
        ),
        visualDensity: VisualDensity.adaptivePlatformDensity,
        cardColor: accentColor,
        canvasColor: accentColor,
        focusColor: black,
        disabledColor: lightBackgroundColor,
        unselectedWidgetColor: unselectedWidgetColor,
        splashColor: splashColor,
        checkboxTheme: CheckboxThemeData(
          fillColor: MaterialStateProperty.resolveWith<Color?>(
              (Set<MaterialState> states) {
            if (states.contains(MaterialState.disabled)) {
              return unselectedWidgetColor;
            }
            if (states.contains(MaterialState.selected)) {
              return primaryColor;
            }
            return null;
          }),
        ),
        radioTheme: RadioThemeData(
          fillColor: MaterialStateProperty.resolveWith<Color?>(
              (Set<MaterialState> states) {
            if (states.contains(MaterialState.disabled)) {
              return null;
            }
            if (states.contains(MaterialState.selected)) {
              return primaryColor;
            }
            return null;
          }),
        ),
        switchTheme: SwitchThemeData(
          thumbColor: MaterialStateProperty.resolveWith<Color?>(
              (Set<MaterialState> states) {
            if (states.contains(MaterialState.disabled)) {
              return null;
            }
            if (states.contains(MaterialState.selected)) {
              return primaryColor;
            }
            return null;
          }),
          trackColor: MaterialStateProperty.resolveWith<Color?>(
              (Set<MaterialState> states) {
            if (states.contains(MaterialState.disabled)) {
              return null;
            }
            if (states.contains(MaterialState.selected)) {
              return primaryColor;
            }
            return null;
          }),
        ),
        colorScheme: ColorScheme.fromSwatch(
                backgroundColor: lightBackgroundColor,
                cardColor: accentColor,
                primarySwatch: primarySwatch,
                accentColor: accentColor)
            .copyWith(background: darkBackgroundColor)
            .copyWith(error: Colors.red));
  }
}
