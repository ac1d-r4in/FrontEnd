import 'package:cargo_hub/home.dart';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Color.fromARGB(255, 246, 233, 208),
        appBarTheme: AppBarTheme(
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
            showSelectedLabels: false,
            showUnselectedLabels: false,
            unselectedItemColor: BackgroundColor,
            selectedItemColor: BackgroundColor,
            backgroundColor: Color.fromARGB(255, 246, 233, 208),
            type: BottomNavigationBarType.fixed),
        scaffoldBackgroundColor: BackgroundColor,
      ),
      home: const HomePage(),
    );
  }
}
