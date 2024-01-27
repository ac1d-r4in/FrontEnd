import 'package:cargo_hub/home.dart';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:cargo_hub/src/theme/theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    screenHeight = MediaQuery.of(context).size.height;
    screenWidth = MediaQuery.of(context).size.width;
    navigationBarHeight = screenHeight * 0.09;
    appBarHeight = screenHeight * 0.05;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme(),
      home: const HomePage(),
    );
  }
}
