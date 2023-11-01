import 'package:flutter/material.dart';

import './constants.dart';

ThemeData AppTheme() => ThemeData(
      colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: PrimaryColor,
          onPrimary: PrimaryColor,
          secondary: SecondaryColor,
          onSecondary: SecondaryColor,
          error: Colors.red,
          onError: Colors.red,
          background: BackgroundColor,
          onBackground: OnBackGroundColor,
          surface: SecondaryColor,
          onSurface: SecondaryColor),
      textTheme: TextTheme(),
    );
