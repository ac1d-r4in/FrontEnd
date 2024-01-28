import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: appBarHeight,
        title: Text('Профиль'),
      ),
      body: Container(
        color: Colors.red,
        height: screenHeight - appBarHeight - navigationBarHeight,
      ),
    );
  }
}
