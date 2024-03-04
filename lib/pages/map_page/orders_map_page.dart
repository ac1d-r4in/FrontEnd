import 'package:cargo_hub/pages/widgets/map_filter_widget.dart';
import 'package:cargo_hub/pages/widgets/map_widget.dart';
import 'package:cargo_hub/src/controllers/map_data_controller.dart';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';

class OrdersMapPage extends StatelessWidget {
  const OrdersMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    final MapDataController dataController = MapDataController();

    return Scaffold(
        appBar: AppBar(
          toolbarHeight: appBarHeight,
          title: const Text('Карта заказов'),
        ),
        body: Stack(
          children: [
            Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white,
                    ),
                  ),
                  child: MapWidget(
                    dataController: dataController,
                  ),
                )),
            Align(
              alignment: Alignment.topRight,
              child: MapFilterWidget(
                dataController: dataController,
              ),
            )
          ],
        ));
  }
}
