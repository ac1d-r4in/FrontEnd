import 'package:cargo_hub/src/theme/constants.dart';
import 'package:cargo_hub/src/templates.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

class OrderDiscriptionPage extends StatelessWidget {
  final OrderData selectedOrder;
  const OrderDiscriptionPage({super.key, required this.selectedOrder});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Заказ ${selectedOrder.orderId}'),
          toolbarHeight: appBarHeight,
        ),
        body: Container(
          alignment: Alignment.center,
          height: screenHeight,
          width: screenWidth,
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
                Expanded(
                    child: ListView(
                        shrinkWrap: true,
                        primary: false,
                        physics: const BouncingScrollPhysics(),
                        children: [
                      RichText(
                        softWrap: true,
                        overflow: TextOverflow.fade,
                        text: TextSpan(
                            text:
                                "${DateFormat('Дата: dd.MM.yyyy   Время: hh:mm').format(selectedOrder.orderDate)}\n\n",
                            style: MyTemplates.defaultTextStyle,
                            children: <TextSpan>[
                              TextSpan(
                                  text: "${selectedOrder.orderTitle}\n\n",
                                  style: MyTemplates.defaultTextStyle
                                      .copyWith(fontWeight: FontWeight.bold)),
                              TextSpan(
                                  text: "Погрузка: ",
                                  style: MyTemplates.defaultTextStyle
                                      .copyWith(fontWeight: FontWeight.bold)),
                              TextSpan(text: "${selectedOrder.addresFrom}\n\n"),
                              TextSpan(
                                  text: "Разгрузка: ",
                                  style: MyTemplates.defaultTextStyle
                                      .copyWith(fontWeight: FontWeight.bold)),
                              TextSpan(text: "${selectedOrder.addresTo}\n\n"),
                              TextSpan(
                                  text: "Описание: ",
                                  style: MyTemplates.defaultTextStyle
                                      .copyWith(fontWeight: FontWeight.bold)),
                              TextSpan(
                                  text: "${selectedOrder.discription}\n\n"),
                              TextSpan(
                                  text: "Необходимое количество грузчиков: ",
                                  style: MyTemplates.defaultTextStyle
                                      .copyWith(fontWeight: FontWeight.bold)),
                              TextSpan(
                                  text:
                                      "${selectedOrder.requiredNumbersOfMovers}\n\n"),
                              TextSpan(
                                  text: "Необходима разборка: ",
                                  style: MyTemplates.defaultTextStyle
                                      .copyWith(fontWeight: FontWeight.bold)),
                              TextSpan(
                                  text:
                                      "${selectedOrder.toolsForDisassembly ? "Да" : "Нет"}\n\n"),
                              TextSpan(
                                  text: "Такелаж: ",
                                  style: MyTemplates.defaultTextStyle
                                      .copyWith(fontWeight: FontWeight.bold)),
                              TextSpan(
                                  text:
                                      "${selectedOrder.rigging ? "Да" : "Нет"}\n\n"),
                            ]),
                      ),
                    ])),
                const Gap(10),
                Center(
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.0),
                          side: BorderSide(color: PrimaryColor, width: 2.0),
                        ),
                        backgroundColor: PrimaryColor,
                      ),
                      onPressed: () {},
                      child: const Text(
                        'Взять заказ',
                        style: TextStyle(fontSize: 18, color: Colors.black),
                      )),
                )
              ]),
        ));
  }
}
