import 'package:cargo_hub/widgets/refresh_widget.dart';
import 'package:cargo_hub/widgets/small_order_box.dart';
import 'package:cargo_hub/src/templates.dart';
import 'package:cargo_hub/src/theme/constants.dart';

import 'package:flutter/material.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class CurrentOrdersPage extends StatefulWidget {
  const CurrentOrdersPage({super.key});

  @override
  State<CurrentOrdersPage> createState() => _CurrentOrdersPageState();
}

class _CurrentOrdersPageState extends State<CurrentOrdersPage> {
  ItemScrollController listViewScrollController = ItemScrollController();
  final keyRefresh = GlobalKey<RefreshIndicatorState>();

  @override
  Widget build(BuildContext context) {
    return buildList();
  }

  Future ControllerListUpdate() async {
    setState(() {});
  }

  Future updateDate() async {
    keyRefresh.currentState?.show();
    setState(() {});
  }

  Widget buildList() => MyTemplates.ordersInfo.isEmpty
      ? const Center(
          child: CircularProgressIndicator(),
        )
      : Scaffold(
          appBar: AppBar(
            toolbarHeight: appBarHeight,
            title: const Text('Текущие заказы'),
          ),
          body: RefreshWidget(
            keyRefresh: keyRefresh,
            onRefresh: updateDate,
            child: ScrollablePositionedList.builder(
              itemScrollController: listViewScrollController,
              shrinkWrap: true,
              physics: const BouncingScrollPhysics(),
              itemCount: MyTemplates.ordersInfo.length,
              itemBuilder: (BuildContext context, int index) {
                return SmallOrderBox(
                  info: MyTemplates.ordersInfo[index],
                  isCurrentOrder: true,
                );
              },
            ),
          ),
        );
}
