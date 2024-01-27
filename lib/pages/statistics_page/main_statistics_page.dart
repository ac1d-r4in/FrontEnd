import 'package:cargo_hub/pages/statistics_page/basic_statistics/basic_statistics_widget.dart';
import 'package:cargo_hub/pages/statistics_page/orders_history/expanded_orders_history.dart';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';

class UserStatisticsPage extends StatelessWidget {
  const UserStatisticsPage({super.key});

  static final StatisticsPageController controller = StatisticsPageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: appBarHeight,
        title: Text('Статистика'),
      ),
      body: StatisticsWidget(statisticsPageController: controller),
    );
  }

  void back() {
    if (index != 0) {
      controller.changeWidget();
    }
  }
}

int index = 0;

class StatisticsPageController {
  VoidCallback changeWidget = () {};
  void setFunction(VoidCallback func) {
    changeWidget = func;
  }
}

class StatisticsWidget extends StatefulWidget {
  final StatisticsPageController statisticsPageController;
  StatisticsWidget({super.key, required this.statisticsPageController});

  late final List<Widget> statisticWidget;

  @override
  State<StatisticsWidget> createState() => _StatisticsWidget();
}

class _StatisticsWidget extends State<StatisticsWidget> {
  @override
  void initState() {
    super.initState();
    widget.statisticsPageController.changeWidget = changeMod;
    widget.statisticWidget = [
      BasicStatistic(
        pagecontroller: widget.statisticsPageController,
      ),
      ExpandedStatisticsWidget()
    ];
  }

  void changeMod() {
    setState(() {
      index >= 1 ? index = 0 : index++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return widget.statisticWidget[index];
  }
}
