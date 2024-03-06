import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';

class OrdersMapPage extends StatelessWidget {
  const OrdersMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: appBarHeight,
        title: Text('Карта заказов'),
      ),
      body: Container(),
    );
  }
}
