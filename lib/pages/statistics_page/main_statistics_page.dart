import 'package:cargo_hub/pages/statistics_page/basic_statistics/basic_statistics_widget.dart';
import 'package:cargo_hub/pages/statistics_page/orders_history/extended_orders_history.dart';
import 'package:flutter/material.dart';

class UserStatisticsPage extends StatelessWidget {
  const UserStatisticsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Статистика'),
      ),
      body: StatisticsWidget(),
    );
  }
}

class StatisticsPageController {
  VoidCallback changeWidget = () {};
  void setFunction(VoidCallback func) {
    changeWidget = func;
  }
}

class StatisticsWidget extends StatefulWidget {
  StatisticsWidget({super.key});
  final StatisticsPageController controller = StatisticsPageController();
  late final List<Widget> statisticWidget;

  @override
  State<StatisticsWidget> createState() => _StatisticsWidget();
}

class _StatisticsWidget extends State<StatisticsWidget> {
  @override
  void initState() {
    super.initState();
    widget.controller.changeWidget = changeMod;
    widget.statisticWidget = [
      BasicStatistic(
        pagecontroller: widget.controller,
      ),
      ExtendedStatisticsWidget()
    ];
  }

  int index = 0;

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
