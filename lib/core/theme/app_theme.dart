import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.system);

class AppTheme {
  AppTheme._();
  static const Color whiteColor = Color(0xFFEDEDED);
  static const Color greyColor = Color(0xFF706F6F);
  static const Color blueColor = Color(0xFF005B88);
  static const Color redColor = Color(0xFFC61946);
  static const Color blackColor = Color.fromARGB(221, 37, 31, 31);

  static final ThemeData lightTheme = ThemeData(
      useMaterial3: false,
      primaryColor: blueColor,
      primaryColorDark: blueColor,
      primaryColorLight: blueColor,
      scaffoldBackgroundColor: whiteColor,
      brightness: Brightness.light,
      appBarTheme: _appBarTheme,
      tabBarTheme: _tabBarTheme,
      elevatedButtonTheme: _elevatedButtonTheme,
      textButtonTheme: _textButtonTheme,
      iconTheme: _iconThemeData,
      textTheme: lightTextTheme,
      inputDecorationTheme: _inputDecorationTheme,
      cardTheme: cardTheme,
      listTileTheme: listTileThemeData,
      snackBarTheme: _snackBarThemeData,
      floatingActionButtonTheme: floatingActionButtonTheme,
      colorScheme: ColorScheme.fromSwatch().copyWith(secondary: blueColor));

  static const SnackBarThemeData _snackBarThemeData = SnackBarThemeData(
      backgroundColor: redColor,
      contentTextStyle:
          TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      elevation: 20);

  static const AppBarTheme _appBarTheme = AppBarTheme(
      backgroundColor: blueColor,
      iconTheme: IconThemeData(color: whiteColor),
      titleTextStyle: TextStyle(fontSize: 20.0, color: whiteColor));

  static const TabBarThemeData _tabBarTheme = TabBarThemeData(
      unselectedLabelColor: whiteColor,
      indicatorSize: TabBarIndicatorSize.label,
      labelColor: whiteColor,
      labelStyle: TextStyle(color: whiteColor));

  static final ElevatedButtonThemeData _elevatedButtonTheme =
      ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
              backgroundColor: blueColor,
              shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10.0)))));

  static final TextButtonThemeData _textButtonTheme = TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: redColor));
  static FloatingActionButtonThemeData floatingActionButtonTheme =
      const FloatingActionButtonThemeData(
    backgroundColor: blueColor,
  );

  static const IconThemeData _iconThemeData = IconThemeData(
    color: redColor,
  );

  static const InputDecorationTheme _inputDecorationTheme =
      InputDecorationTheme(
    enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: redColor, width: 2),
        borderRadius: BorderRadius.all(Radius.circular(10.0))),
    focusedBorder:
        UnderlineInputBorder(borderSide: BorderSide(color: redColor, width: 2)),
    border: OutlineInputBorder(
        borderSide: BorderSide(color: redColor, width: 2),
        borderRadius: BorderRadius.all(Radius.circular(10.0))),
    focusColor: redColor,
    iconColor: redColor,
    labelStyle: TextStyle(color: redColor),
    hintStyle: TextStyle(color: blackColor),
    floatingLabelStyle: TextStyle(color: redColor),
  );

  static CardThemeData cardTheme = const CardThemeData(
      color: blueColor,
      elevation: 5.0,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10.0))));
  static ListTileThemeData listTileThemeData = const ListTileThemeData(
    iconColor: redColor,
    textColor: blackColor,
  );

  static const TextTheme lightTextTheme = TextTheme(
    bodyLarge: _titleLight,
    bodyMedium: _subTitleLight,
    labelLarge: _buttonLight,
  );

  static const TextStyle _titleLight = TextStyle(
    color: blackColor,
    fontSize: 15.0,
  );

  static const TextStyle _subTitleLight = TextStyle(
    color: blackColor,
    fontSize: 15.0,
  );
  static const TextStyle _buttonLight = TextStyle(
    color: whiteColor,
    fontSize: 15.0,
  );
}
