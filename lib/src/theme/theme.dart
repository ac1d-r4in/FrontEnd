import 'package:flutter/material.dart';

import './constants.dart';

ThemeData appTheme() => ThemeData(
      brightness: Brightness.dark,
      primaryColor: PrimaryColor,
      appBarTheme: AppBarTheme(
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10))),
          centerTitle: true,
          backgroundColor: PrimaryColor,
          titleTextStyle: const TextStyle(
            color: Color.fromARGB(255, 37, 33, 32),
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
    );
