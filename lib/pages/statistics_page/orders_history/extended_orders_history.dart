import 'dart:ffi';

import 'package:cargo_hub/templates.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:gap/gap.dart';

class ExtendedStatisticsWidget extends StatefulWidget {
  const ExtendedStatisticsWidget({super.key});

  @override
  State<ExtendedStatisticsWidget> createState() =>
      _ExtendedStatisticsWidgetState();
}

bool physics = true;

List<OrderInfo> ordersInfo = <OrderInfo>[
      OrderInfo(
          date: DateTime.now(),
          title: "Вынос квартиры 5500 3 человека (незаконно)",
          addrFrom: "Улица Пушкина 1 корпус блять 2 нахуй",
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
class _ExtendedStatisticsWidgetState extends State<ExtendedStatisticsWidget> {
  Widget _makeContentOfOrder(BuildContext context, OrderInfo info){
    return AnimatedContainer(
      duration: const Duration(days: 7),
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
          DateFormat('Дата: dd.MM.yyyy   Время: hh:mm').format(info.date),
          style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
          textAlign: TextAlign.left,
        ),
        Gap(10),
        Text(
          info.title,
          style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
          textAlign: TextAlign.left,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        Gap(10),
        Text(
          "Погрузка: ${info.addrFrom}",
          style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
          textAlign: TextAlign.left,
          maxLines: physics ? 1 : 10,
          overflow: TextOverflow.ellipsis,
          softWrap: true,
        ),
        Gap(10),
        Text(
          "Разгрузка: ${info.addrTo}",
          style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
          textAlign: TextAlign.left,
          maxLines: physics ? 1 : 10,
          overflow: TextOverflow.ellipsis,
          softWrap: true,
        ),
        Gap(10),
        Text(
          "Описание: ${info.description}\n\nЗаказчик: ${info.clientName}",
          style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
          textAlign: TextAlign.left,
          maxLines: physics ? 1 : 10,
          overflow: TextOverflow.ellipsis,
          softWrap: true,
        ),
        Gap(10),
        Center(
          child: ElevatedButton(
            onPressed: () {
              print('here');
              setState(() {
                physics = !physics;
              });
            },
            child: const Text('Expand'),
          ),
        ),
      ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      // physics: physics
      //     ? const AlwaysScrollableScrollPhysics()
      //     : const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      itemCount: ordersInfo.length,
      itemBuilder: (BuildContext context, int index) {
        return _makeContentOfOrder(context, ordersInfo[index]);
      },
      );
  }
}
