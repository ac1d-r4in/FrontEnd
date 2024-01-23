import 'dart:ffi';

import 'package:cargo_hub/templates.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ExtendedStatisticsWidget extends StatefulWidget {
  const ExtendedStatisticsWidget({super.key});

  @override
  State<ExtendedStatisticsWidget> createState() =>
      _ExtendedStatisticsWidgetState();
}

bool physics = false;

class _ExtendedStatisticsWidgetState extends State<ExtendedStatisticsWidget> {
  ListView? updateOrders() {
    ListView ordersList = ListView();
    List<Widget> orders = [];
    List<OrderInfo> ordersInfo = [
      OrderInfo(
          date: DateTime.now(),
          title: "Вынос квартиры 5500 3 человека (незаконно)",
          addrFrom: "Улица Пушкина 1",
          addrTo: "Дом Колотушкина 2",
          description:
              "Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.",
          clientName: "Фикалис А.П."),
      OrderInfo(
          date: DateTime.now(),
          title:
              "Заказ 1488р перевозка скибиди туалет это просто полный пиздец",
          addrFrom: "Улица Яхтенная дом 9 корпу 1",
          addrTo: "Улица яхтенная дом 9 корпус 2",
          description:
              "Перевезти туалет достаточно необычный нужны люди с крепкой психикой!!Перевезти туалет достаточно необычный нужны люди с крепкой психикой!!Перевезти туалет достаточно необычный нужны люди с крепкой психикой!!Перевезти туалет достаточно необычный нужны люди с крепкой психикой!!Перевезти туалет достаточно необычный нужны люди с крепкой психикой!!Перевезти туалет достаточно необычный нужны люди с крепкой психикой!!Перевезти туалет достаточно необычный нужны люди",
          clientName: "Камера М.Н."),
      OrderInfo(
          date: DateTime.now(),
          title: "Новый заказ перевезти холодильник 6000р",
          addrFrom: "Валдайская резиденция бункер 1",
          addrTo: "Мавзолей Ленина Красная Площадь",
          description: "внутрь холодильника не заглядывать",
          clientName: "Удмурт В.В.")
    ];
    for (int i = 0; i < ordersInfo.length; i++) {
      AnimatedContainer(
        duration: const Duration(milliseconds: 500),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              DateFormat('Дата: dd.MM.yyyy   Время: hh:mm')
                  .format(ordersInfo[i].date),
              style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
              textAlign: TextAlign.left,
            ),
            Text(
              ordersInfo[i].title,
              style: MyTemplates.defaultTextStyle
                  .copyWith(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.left,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            Center(
              child: ElevatedButton(
                onPressed: () {},
                child: Text('Expend'),
              ),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    print('object');
    return ListView(
      physics: physics
          ? const AlwaysScrollableScrollPhysics()
          : const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('Дата: dd.MM.yyyy   Время: hh:mm')
                    .format(DateTime.now()),
                style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
                textAlign: TextAlign.left,
              ),
              Text(
                'Jopa',
                style: MyTemplates.defaultTextStyle
                    .copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    print('here');
                    setState(() {
                      physics = !physics;
                    });
                  },
                  child: const Text('Expend'),
                ),
              )
            ],
          ),
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('Дата: dd.MM.yyyy   Время: hh:mm')
                    .format(DateTime.now()),
                style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
                textAlign: TextAlign.left,
              ),
              Text(
                'Jopa',
                style: MyTemplates.defaultTextStyle
                    .copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    print('here');
                    setState(() {
                      physics = !physics;
                    });
                  },
                  child: const Text('Expend'),
                ),
              )
            ],
          ),
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('Дата: dd.MM.yyyy   Время: hh:mm')
                    .format(DateTime.now()),
                style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
                textAlign: TextAlign.left,
              ),
              Text(
                'Jopa',
                style: MyTemplates.defaultTextStyle
                    .copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    print('here');
                    setState(() {
                      physics = !physics;
                    });
                  },
                  child: const Text('Expend'),
                ),
              )
            ],
          ),
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('Дата: dd.MM.yyyy   Время: hh:mm')
                    .format(DateTime.now()),
                style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
                textAlign: TextAlign.left,
              ),
              Text(
                'Jopa',
                style: MyTemplates.defaultTextStyle
                    .copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    print('here');
                    setState(() {
                      physics = !physics;
                    });
                  },
                  child: const Text('Expend'),
                ),
              )
            ],
          ),
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('Дата: dd.MM.yyyy   Время: hh:mm')
                    .format(DateTime.now()),
                style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
                textAlign: TextAlign.left,
              ),
              Text(
                'Jopa',
                style: MyTemplates.defaultTextStyle
                    .copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    print('here');
                    setState(() {
                      physics = !physics;
                    });
                  },
                  child: const Text('Expend'),
                ),
              )
            ],
          ),
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('Дата: dd.MM.yyyy   Время: hh:mm')
                    .format(DateTime.now()),
                style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
                textAlign: TextAlign.left,
              ),
              Text(
                'Jopa',
                style: MyTemplates.defaultTextStyle
                    .copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    print('here');
                    setState(() {
                      physics = !physics;
                    });
                  },
                  child: const Text('Expend'),
                ),
              )
            ],
          ),
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('Дата: dd.MM.yyyy   Время: hh:mm')
                    .format(DateTime.now()),
                style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
                textAlign: TextAlign.left,
              ),
              Text(
                'Jopa',
                style: MyTemplates.defaultTextStyle
                    .copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    print('here');
                    setState(() {
                      physics = !physics;
                    });
                  },
                  child: const Text('Expend'),
                ),
              )
            ],
          ),
        ),
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('Дата: dd.MM.yyyy   Время: hh:mm')
                    .format(DateTime.now()),
                style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
                textAlign: TextAlign.left,
              ),
              Text(
                'Jopa',
                style: MyTemplates.defaultTextStyle
                    .copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.left,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    print('here');
                    setState(() {
                      physics = !physics;
                    });
                  },
                  child: const Text('Expend'),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
