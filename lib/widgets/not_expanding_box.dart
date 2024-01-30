import 'package:cargo_hub/templates.dart';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:gap/gap.dart';

class NotExpandingBox extends StatelessWidget{
  final OrderInfo info;
  const NotExpandingBox({
    super.key,
    required this.info,
  });

  @override
  Widget build(BuildContext context){
    DateTime date = info.date;
    String title = info.title,
        addrFrom = info.addrFrom,
        addrTo = info.addrTo;
    return Container(
      height: 250, //!!!
      alignment: Alignment.center,
      margin: const EdgeInsets.all(5),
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
        RichText(
          text: TextSpan(
            text:
              "${DateFormat('Дата: dd.MM.yyyy   Время: hh:mm').format(date)}\n\n",
              style: MyTemplates.defaultTextStyle,
              children: <TextSpan>[
                TextSpan(
                  text: "$title\n\n",
                  style: MyTemplates.defaultTextStyle
                      .copyWith(fontWeight: FontWeight.bold)),
                TextSpan(text: "$addrFrom → $addrTo"),
              ]
            ),
        ),
        const Gap(10),
        Center(
          child: ElevatedButton(
            onPressed: () {
              //передаем info
            },
            child: Text("Показать полностью",
                style: MyTemplates.defaultTextStyle
                    .copyWith(color: Colors.black)),
          ),
        ),
          ]),
    );
  }
}