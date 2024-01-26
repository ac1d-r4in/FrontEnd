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

class ExpandingBox extends StatefulWidget{
  final OrderInfo info;
  const ExpandingBox({super.key, required this.info});      //???

  @override
  State<ExpandingBox> createState() =>
    _ExpandingBoxState();
}

class _ExpandingBoxState extends State<ExpandingBox> {
  bool big = false;

  @override
  Widget build(BuildContext context){
    DateTime date = widget.info.date;
    String
      title = widget.info.title,
      addrFrom = widget.info.addrFrom,
      addrTo = widget.info.addrTo,
      description = widget.info.description,
      clientName = widget.info.clientName;
    
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      height: big ? 500 : 250,                      //!!!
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Flexible(
            child: RichText(
              text: TextSpan(
                text: "${DateFormat('Дата: dd.MM.yyyy   Время: hh:mm').format(date)}\n\n",
                style: MyTemplates.defaultTextStyle,
                children: <TextSpan>[
                  TextSpan(text: "$title\n\n", style: MyTemplates.defaultTextStyle.copyWith(fontWeight: FontWeight.bold)),
                  
                  TextSpan(text: "Погрузка: ", style: MyTemplates.defaultTextStyle.copyWith(fontWeight: FontWeight.bold)),
                  TextSpan(text: "$addrFrom\n\n"),

                  TextSpan(text: "Разгрузка: ", style: MyTemplates.defaultTextStyle.copyWith(fontWeight: FontWeight.bold)),
                  TextSpan(text: "$addrTo\n\n"),

                  TextSpan(text: "Описание: ", style: MyTemplates.defaultTextStyle.copyWith(fontWeight: FontWeight.bold)),
                  TextSpan(text: "$description\n\n"),

                  TextSpan(text: "Заказчик: ", style: MyTemplates.defaultTextStyle.copyWith(fontWeight: FontWeight.bold)),
                  TextSpan(text: clientName),
                ]
              ),
            ),
          ),
          const Gap(10),
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                fixedSize: const Size(300, 50),         //???
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13.0),      //???
                  side: const BorderSide(color: Color.fromRGBO(186, 186, 186, 100), width: 2.0),
                ),
                backgroundColor: const Color.fromRGBO(246, 233, 208, 100),
              ),
              onPressed: () {
                setState(() {
                  big = !big;
                });
              },
              child: Text(big ? "Свернуть" : "Открыть полностью", style: MyTemplates.defaultTextStyle.copyWith(color: Colors.black)),
            ),
          ),
        ]),
    );
  }
}

class _ExtendedStatisticsWidgetState extends State<ExtendedStatisticsWidget> {

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      // physics: physics
      //     ? const AlwaysScrollableScrollPhysics()
      //     : const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(10),
      itemCount: ordersInfo.length,
      itemBuilder: (BuildContext context, int index) {
        return ExpandingBox(info: ordersInfo[index]);
      },
      );
  }
}
