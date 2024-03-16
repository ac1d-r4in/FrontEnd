import 'package:cargo_hub/pages/statistics_page/main_statistics_page.dart';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:cargo_hub/src/templates.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BasicStatistic extends StatefulWidget {
  const BasicStatistic({super.key, required this.pagecontroller});
  final StatisticsPageController pagecontroller;

  @override
  State<BasicStatistic> createState() => _BasicStatisticState();
}

class _BasicStatisticState extends State<BasicStatistic> {
  double totalSum = 0.0;

  @override
  void initState() {
    for (var data in basicStatisticTestData) {
      totalSum += data.reward;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color.fromARGB(100, 53, 51, 76),
        border: Border.all(
          color: Colors.white,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Дата: ${DateFormat('dd.MM.yyyy').format(DateTime.now())}',
              textAlign: TextAlign.left,
              style: MyTemplates.defaultTextStyle,
            ),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Text(
              'Выручка за этот месяц: $totalSum ₽',
              textAlign: TextAlign.left,
              style: MyTemplates.defaultTextStyle,
            ),
          ),
          const Align(
              alignment: Alignment.topLeft,
              child: Text(
                'Краткая сводка:',
                textAlign: TextAlign.left,
                style: MyTemplates.defaultTextStyle,
              )),
          Expanded(
              child: ListView.builder(
                  itemCount: basicStatisticTestData.length,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      margin: const EdgeInsets.all(10),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(100, 53, 51, 76),
                        border: Border.all(
                          color: Colors.white,
                        ),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(10)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  'Дата: ${DateFormat('dd.MM.yyyy').format(basicStatisticTestData[index].date)}',
                                  style: const TextStyle(
                                      fontSize: 16, color: Colors.white)),
                              Text(
                                  'Заказов сделано: ${basicStatisticTestData[index].ordersDone}',
                                  style: const TextStyle(
                                      fontSize: 16, color: Colors.white)),
                            ],
                          ),
                          Text(
                              'Сумма: ${basicStatisticTestData[index].reward} ₽',
                              style: const TextStyle(
                                  fontSize: 16, color: Colors.white)),
                        ],
                      ),
                    );
                  })),
          Align(
            alignment: Alignment.bottomCenter,
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                    side: BorderSide(color: PrimaryColor, width: 2.0),
                  ),
                  backgroundColor: PrimaryColor,
                ),
                onPressed: widget.pagecontroller.changeWidget,
                child: const Text(
                  'Полная история заказов',
                  style: TextStyle(fontSize: 18, color: Colors.black),
                )),
          ),
        ],
      ),
    );
  }
}
