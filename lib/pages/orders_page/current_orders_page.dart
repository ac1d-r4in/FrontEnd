import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';

//член бомжа

class CurrentOrdersPage extends StatelessWidget {
  const CurrentOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: appBarHeight,
        title: Text('Текущие заказы'),
      ),
      body: Container(),
    );
  }
}
