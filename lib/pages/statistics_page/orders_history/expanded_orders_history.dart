import 'package:cargo_hub/widgets/refresh_widget.dart';
import 'package:cargo_hub/widgets/small_order_box.dart';
import 'package:cargo_hub/templates.dart';

import 'package:flutter/material.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

class ExpandedStatisticsWidget extends StatefulWidget {
  const ExpandedStatisticsWidget({super.key});

  @override
  State<ExpandedStatisticsWidget> createState() =>
      _ExpandedStatisticsWidgetState();
}

class _ExpandedStatisticsWidgetState extends State<ExpandedStatisticsWidget> {
  ItemScrollController listViewScrollController =
      ItemScrollController();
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
      : RefreshWidget(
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
                isCurrentOrder: false,
              );
            },
          ),
        );
}
