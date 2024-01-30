import 'package:cargo_hub/widgets/refresh_widget.dart';
import 'package:cargo_hub/widgets/expanding_box.dart';
import 'package:cargo_hub/widgets/scroll_controller.dart';
import 'package:cargo_hub/templates.dart';
import 'package:cargo_hub/src/theme/constants.dart';

import 'package:flutter/material.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class CurrentOrdersPage extends StatefulWidget {
  const CurrentOrdersPage({super.key});

  @override
  State<CurrentOrdersPage> createState() =>
      _CurrentOrdersPageState();
}

class _CurrentOrdersPageState extends State<CurrentOrdersPage> {
  ListViewScrollController listViewScrollController =
      ListViewScrollController();
  final keyRefresh = GlobalKey<RefreshIndicatorState>();

  @override
  void initState() {
    listViewScrollController.updateListState = ControllerListUpdate;
    super.initState();
  }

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
            itemScrollController: listViewScrollController.itemScrollController,
            shrinkWrap: true,
            physics: listViewScrollController.getScrollPhysics(),
            itemCount: MyTemplates.ordersInfo.length,
            itemBuilder: (BuildContext context, int index) {
              return ExpandingBox(
                index: index,
                info: MyTemplates.ordersInfo[index],
                scrollController: listViewScrollController,
              );
            },
          ),
        ),
      );
}
