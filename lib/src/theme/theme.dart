import 'package:flutter/material.dart';

import './constants.dart';

ThemeData appTheme() => ThemeData(
    brightness: Brightness.dark,
    primaryColor: PrimaryColor,
    appBarTheme: AppBarTheme(
        elevation: 0,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10),
                bottomRight: Radius.circular(10))),
        centerTitle: true,
        backgroundColor: PrimaryColor,
        titleTextStyle: const TextStyle(
          color: Colors.black,
          fontSize: 20.0,
        )),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
        showSelectedLabels: true,
        showUnselectedLabels: false,
        unselectedItemColor: BackgroundColor,
        selectedItemColor: BackgroundColor,
        backgroundColor: PrimaryColor,
        type: BottomNavigationBarType.fixed),
    scaffoldBackgroundColor: BackgroundColor,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
          side: BorderSide(color: PrimaryColor, width: 2.0),
        ),
          backgroundColor: PrimaryColor,
    )),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5.0),
          side: BorderSide(color: PrimaryColor, width: 2.0),
        ),
        backgroundColor: PrimaryColor,
      )
    )
);
