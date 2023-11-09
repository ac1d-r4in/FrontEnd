import 'package:flutter/material.dart';
import 'package:my_proj/templates.dart';
import 'package:intl/intl.dart';

class StatisticsPage extends StatefulWidget {
  const StatisticsPage({Key? key}) : super(key: key);

  @override
  State<StatisticsPage> createState() => _StatisticsPageState();
}

class _StatisticsPageState extends State<StatisticsPage> {

  late double _sum; //заработанная сумма (для отладки)
  List<OrderInfo> orders = []; //список заказов (для отладки)

  int _expanded = -1;
  List<Widget> boxes = [];

  @override
  void initState() {
    //симуляция данных пользователя для отладки
    _sum = 22814.88;
    orders.add(OrderInfo(date: DateTime.now(), title: "Вынос квартиры 5500 3 человека (незаконно)", addrFrom: "Улица Пушкина 1", addrTo: "Дом Колотушкина 2", description: "Надо забрать холодильник теливизор все прочие ценные вещи быстро и нужен + 1 человек что бы настреме стоял.", clientName: "Фикалис А.П."));
    orders.add(OrderInfo(date: DateTime.now(), title: "Заказ 1488р перевозка скибиди туалет это просто полный пиздец", addrFrom: "Улица Яхтенная дом 9 корпу 1", addrTo: "Улица яхтенная дом 9 корпус 2", description: "Перевезти туалет достаточно необычный нужны люди с крепкой психикой!!Перевезти туалет достаточно необычный нужны люди с крепкой психикой!!Перевезти туалет достаточно необычный нужны люди с крепкой психикой!!Перевезти туалет достаточно необычный нужны люди с крепкой психикой!!Перевезти туалет достаточно необычный нужны люди с крепкой психикой!!Перевезти туалет достаточно необычный нужны люди с крепкой психикой!!Перевезти туалет достаточно необычный нужны люди", clientName: "Камера М.Н."));
    orders.add(OrderInfo(date: DateTime.now(), title: "Новый заказ перевезти холодильник 6000р", addrFrom: "Валдайская резиденция бункер 1", addrTo: "Мавзолей Ленина Красная Площадь", description: "внутрь холодильника не заглядывать", clientName: "Удмурт В.В."));

    super.initState();
  }
  bool showOrderHistoryList = false;

  // Высота и ширина экрана

  Widget statMainPageBox(BuildContext context, double sum){
    double boxHeight = MyTemplates.screenHeight(context) * 0.8,
      boxWidth = MyTemplates.screenWidth(context) * 0.9;
    return Container(
      alignment: Alignment.center,
      width: boxWidth,
      height: boxHeight,
      padding: const EdgeInsets.all(10),
      decoration: MyTemplates.defaultBoxDecoration,
      child: Stack(
        alignment: Alignment.topLeft,
        children: [
          Positioned(
            top: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Дата: ${DateFormat('dd.MM.yyyy').format(DateTime.now())}',
                  style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
                  textAlign: TextAlign.left,
                ),

                MyTemplates.defaultPadding,

                Text(
                  'Выручка за этот месяц:',
                  style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.left,
                ),
                Row(
                  children: [
                    Text(
                      '$sum', //вставить сумму
                      style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.left,
                    ),
                    Text(
                      '₽',
                      style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.left,
                    )
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 10,
            left: boxWidth * 0.1 / 2 - 10,
            child: SizedBox(
              height: MyTemplates.screenHeight(context) / 16,
              width: boxWidth * 0.9,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13.0),
                    side: const BorderSide(color: Color.fromRGBO(186, 186, 186, 100), width: 2.0),
                  ),
                  backgroundColor: const Color.fromRGBO(246, 233, 208, 100),
                ),
                onPressed: () {
                  setState(() {
                    showOrderHistoryList = true;
                  });
                },
                child: Text('Полная история заказов', style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18, color: Colors.black)),
              ),
            )
          ),
        ],
      )
    );
  }

  Widget statOrderHistListPageBox(BuildContext context, OrderInfo info, int id){
    double boxWidth = MyTemplates.screenWidth(context) * 0.9,
      boxHeight = (id == _expanded) ? MyTemplates.screenHeight(context) * 0.9 : MyTemplates.screenHeight(context) * 0.4;
    String buttonText = (id == _expanded) ? "Свернуть" : "Подробности заказа";
    return AnimatedContainer(
      width: boxWidth,
      height: boxHeight,
      duration: const Duration(milliseconds: 500),
      padding: const EdgeInsets.all(10),
      decoration: MyTemplates.defaultBoxDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            DateFormat('Дата: dd.MM.yyyy   Время: hh:mm').format(info.date),
            style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
            textAlign: TextAlign.left,
          ),
          MyTemplates.defaultPadding,
          Text(
            info.title,
            style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.left,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          MyTemplates.defaultPadding,
          AnimatedContainer(
            height: (id == _expanded) ? MyTemplates.screenHeight(context) * 0.63 : boxHeight * 0.34,
            width: boxWidth * 0.9,
            duration: const Duration(milliseconds: 500),
            child: Text(
              "Погрузка: ${info.addrFrom}\n\nРазгрузка: ${info.addrTo}\n\n"
              "Описание: ${info.description}\n\nЗаказчик: ${info.clientName}",
              style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18),
              textAlign: TextAlign.left,
              maxLines: (id == _expanded) ? 25 : 5,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
            ),
          ),
          MyTemplates.defaultPadding,
          Center(
            child: SizedBox(
              height: MyTemplates.screenHeight(context) / 16,
              width: boxWidth * 0.9,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13.0),
                    side: const BorderSide(color: Color.fromRGBO(186, 186, 186, 100), width: 2.0),
                  ),
                  backgroundColor: const Color.fromRGBO(246, 233, 208, 100),
                ),
                onPressed: () {
                  setState(() {
                    if(_expanded == id){
                      _expanded = -1;
                    }
                    else{
                      _expanded = id;
                    }
                  });
                },
                child: Text(buttonText, style: MyTemplates.defaultTextStyle.copyWith(fontSize: 18, color: Colors.black)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content = Container();
    if(showOrderHistoryList){
      boxes.clear();
      for (int i = 0; i < orders.length; i++) {
        boxes.add(statOrderHistListPageBox(context, orders[i], i));
        boxes.add(MyTemplates.defaultPadding);
      }
      content = Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: MyTemplates.screenHeight(context) * 0.1,
            child: SizedBox(
              height: MyTemplates.screenHeight(context) * 0.8,
              width: MyTemplates.screenWidth(context) * 0.9,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: boxes,
                ),
              ),
            ),
          ),
        ],
      );
    }
    else{
      content = Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: MyTemplates.screenHeight(context) * 0.1,
            child: statMainPageBox(context, _sum),
          ),
        ],
      );
    }

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: content,
    );
  }
}
