import 'package:flutter/material.dart';

class MyTemplates {
  static double screenWidth(BuildContext context) {
    return MediaQuery.of(context).size.width;
  }

  static double screenHeight(BuildContext context) {
    return MediaQuery.of(context).size.height;
  }

  static const Padding defaultPadding = Padding(padding: EdgeInsets.all(10));

  static const TextStyle defaultTextStyle = TextStyle(
    fontFamily: 'Arial',
    fontSize: 18,
    color: Colors.white,
  );

  static BoxDecoration defaultBoxDecoration = BoxDecoration(
    color: const Color.fromRGBO(53, 51, 76, 100),
    border: Border.all(
      color: Colors.white,
    ),
    borderRadius: const BorderRadius.all(Radius.circular(20)),
  );
}

//класс содержащий данные пользователя (для отладки)
class OrderInfo {
  DateTime date;
  String title, addrFrom, addrTo, description, clientName;

  OrderInfo({
    required this.date,
    required this.title,
    required this.addrFrom,
    required this.addrTo,
    required this.description,
    required this.clientName,
  });
}

class OrderData {
  String orderId;
  String orderTitle;
  DateTime orderDate;
  String addresFrom;
  String addresTo;
  String discription;
  int requiredNumbersOfMovers;
  bool rigging;
  bool toolsForDisassembly;
  double latitude;
  double longitude;
  OrderData(
      {required this.orderId,
      required this.orderTitle,
      required this.orderDate,
      required this.addresFrom,
      required this.addresTo,
      required this.discription,
      required this.requiredNumbersOfMovers,
      required this.rigging,
      required this.toolsForDisassembly,
      required this.latitude,
      required this.longitude});
}
