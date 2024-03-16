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

  static List<OrderInfo> ordersInfo = <OrderInfo>[
    OrderInfo(
      date: DateTime.now(),
      title: "Перевозка шкафов 5500 3 человека",
      addrFrom: "Улица Пушкина 1 корпус 2",
      addrTo: "Дом Колотушкина 2",
      description:
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Risus ultricies tristique nulla aliquet enim tortor at auctor urna. Massa eget egestas purus viverra accumsan in. Iaculis nunc sed augue lacus viverra vitae congue eu consequat. At imperdiet dui accumsan sit amet nulla. Cursus sit amet dictum sit. Tempor nec feugiat nisl pretium fusce. Urna molestie at elementum eu facilisis sed odio morbi. Arcu non sodales neque sodales ut. Justo nec ultrices dui sapien eget mi proin. Pellentesque sit amet porttitor eget dolor morbi non arcu risus. Vestibulum lorem sed risus ultricies tristique nulla aliquet. Enim ut tellus elementum sagittis vitae et leo. Quis blandit turpis cursus in. Molestie nunc non blandit massa enim nec dui.",
      clientName: "Фикалис А.П.",
      clientNumber: "+79991488228",
      images: [
        // Image.network('https://opennov.ru/sites/default/files/images/news/burglar-gd3853f138_1920.jpg'),
        // Image.network('https://i.imgur.com/gHDeTIA.jpeg'),
      ],
    ),
    OrderInfo(
      date: DateTime.now(),
      title: "Заказ 1500р перевозка 7 парт",
      addrFrom: "Улица Яхтенная дом 9 корпу 1",
      addrTo: "Улица Яхтенная дом 9 корпус 2",
      description:
          "Позвонил постоянный клиент. Грустный. Сказал, что парты его сыну больше не понадобятся. Зачем ему 7 парт?",
      clientName: "Грустный-Мужик З.Д.",
      clientNumber: "+79991488228",
      images: [
        // Image.network('https://www.funnyart.club/uploads/posts/2023-04/1682882828_funnyart-club-p-zimnii-rassvet-foto-21.jpg')
      ],
    ),
    OrderInfo(
      date: DateTime.now(),
      title: "Новый заказ перевезти холодильник 6000р",
      addrFrom: "Валдайская резиденция бункер 1",
      addrTo: "Мавзолей Ленина Красная Площадь",
      description: "Срочный заказ на перевоз холодильлника",
      clientName: "Удмурт В.В.",
      clientNumber: "+79991488228",
      images: [
        // Image.network('http://stalkers.info/wp-content/uploads/2018/04/bunker-2018-04-10-01.jpg'),
        // Image.network('https://img2.festima.ru/1/1kKFMNC5xuM21xEry'),
      ],
    ),
  ];

  static UserInfo user1 = UserInfo(
      birthDate: DateTime.utc(1988, 4, 1),
      name: "Валерий Жмышенко",
      number: "+7 (981) 228-14-88",
      email: "jmih@aboba.ru",
      cards: <CardInfo>[
        CardInfo(
          number: "2202202403031488",
          cvc: 228,
          expireDate: DateTime.now(),
          holder: "SASHA SHLYAPIK",
        ),
        CardInfo(
          number: "2202202403031337",
          cvc: 228,
          expireDate: DateTime.now(),
          holder: "VALERY ZHMYSHENKO",
        ),
      ]);

  static const String smsCode = "1488";
  static const String letterCode = "P1ZD4";
}

//класс содержащий данные заказа (для отладки)
class OrderInfo {
  DateTime date;
  String title, addrFrom, addrTo, description, clientName, clientNumber;
  List<Image> images;

  OrderInfo({
    required this.date,
    required this.title,
    required this.addrFrom,
    required this.addrTo,
    required this.description,
    required this.clientName,
    required this.clientNumber,
    required this.images,
  });
}

//класс содержащий данные пользователя (для отладки)
class UserInfo {
  int selectedCard = 0;
  DateTime birthDate;
  String name, number, email;
  List<CardInfo> cards;

  UserInfo({
    required this.birthDate,
    required this.name,
    required this.number,
    required this.email,
    required this.cards,
  });

  void changeSelectedCard(int id) {
    if (cards.any((element) => element.getID() == id)) {
      selectedCard = id;
    }
  }
}

//класс содержащий данные карты (для отладки)
class CardInfo {
  late int _id;

  int cvc;
  DateTime expireDate;
  String number, holder;

  CardInfo({
    required this.number,
    required this.cvc,
    required this.expireDate,
    required this.holder,
  }) {
    _last += 1;
    _id = _last;
  }

  static int _last = -1;

  String getLast4Digits() {
    return "**** **** **** ${number.substring(number.length - 4)}";
  }

  int getID() => _id;
  static int getLastID() => _last;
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

class StatisticsData {
  DateTime date;
  double reward;
  int ordersDone;
  StatisticsData(
      {required this.date, required this.ordersDone, required this.reward});
}

List<StatisticsData> basicStatisticTestData = [
  StatisticsData(date: DateTime(2024, 3, 13), ordersDone: 3, reward: 7328.32),
  StatisticsData(date: DateTime(2024, 3, 14), ordersDone: 5, reward: 932.54),
  StatisticsData(date: DateTime(2024, 3, 15), ordersDone: 7, reward: 3248.24),
  StatisticsData(date: DateTime(2024, 3, 16), ordersDone: 2, reward: 2934.32),
  StatisticsData(date: DateTime(2024, 3, 17), ordersDone: 4, reward: 9235.21),
  StatisticsData(date: DateTime(2024, 3, 18), ordersDone: 6, reward: 834.98),
  StatisticsData(date: DateTime(2024, 3, 19), ordersDone: 1, reward: 7983.69),
  StatisticsData(date: DateTime(2024, 3, 20), ordersDone: 7, reward: 7987.59)
];

List<OrderData> ordersData = [
  OrderData(
      orderId: '1',
      orderTitle: '1st order title',
      orderDate: DateTime.now(),
      addresFrom: 'Невский проспект, 55',
      addresTo: 'улица Черняховского, 6/10',
      discription: '1 order description',
      requiredNumbersOfMovers: 0,
      rigging: true,
      toolsForDisassembly: false,
      latitude: 59.9356,
      longitude: 30.3227),
  OrderData(
      orderId: '2',
      orderTitle: '1nd order title',
      orderDate: DateTime.now(),
      addresFrom: 'Фонтанка, 26',
      addresTo: 'Разъезжая улица, 4',
      discription: '2 order description',
      requiredNumbersOfMovers: 1,
      rigging: false,
      toolsForDisassembly: true,
      latitude: 59.9317,
      longitude: 30.3534),
  OrderData(
      orderId: '3',
      orderTitle: '3rd order title',
      orderDate: DateTime.now(),
      addresFrom: 'проспект Обуховской обороны, 105',
      addresTo: 'Невский проспект, 132',
      discription: '3 order description',
      requiredNumbersOfMovers: 2,
      rigging: true,
      toolsForDisassembly: true,
      latitude: 59.8663,
      longitude: 30.5030),
  OrderData(
      orderId: '4',
      orderTitle: '4th order title',
      orderDate: DateTime.now(),
      addresFrom: 'проспект Лиговский, 50',
      addresTo: 'Сапёрный переулок, 14',
      discription: '4 order description',
      requiredNumbersOfMovers: 0,
      rigging: false,
      toolsForDisassembly: false,
      latitude: 59.9303,
      longitude: 30.3639),
  OrderData(
      orderId: '5',
      orderTitle: '5th order title',
      orderDate: DateTime.now(),
      addresFrom: 'улица Садовая, 52',
      addresTo: 'Инженерная улица, 2-4Г',
      discription: '5 order description',
      requiredNumbersOfMovers: 1,
      rigging: true,
      toolsForDisassembly: true,
      latitude: 59.9328,
      longitude: 30.3348),
  OrderData(
      orderId: '6',
      orderTitle: '6th order title',
      orderDate: DateTime.now(),
      addresFrom: 'Дальневосточный проспект, 1к3',
      addresTo: 'Зверинская улица, 36',
      discription: '6 order description',
      requiredNumbersOfMovers: 2,
      rigging: false,
      toolsForDisassembly: false,
      latitude: 59.915909,
      longitude: 30.421128),
  OrderData(
      orderId: '7',
      orderTitle: '7th order title',
      orderDate: DateTime.now(),
      addresFrom: 'Большая Монетная улица, 16к45Ю',
      addresTo: 'Большая Монетная улица, 16к30',
      discription: '7 order description',
      requiredNumbersOfMovers: 0,
      rigging: true,
      toolsForDisassembly: false,
      latitude: 59.963033,
      longitude: 30.317807),
  OrderData(
      orderId: '8',
      orderTitle: '8th order title',
      orderDate: DateTime.now(),
      addresFrom: 'улица Чапыгина, 6',
      addresTo: 'Выборгская улица, 10к1',
      discription: '8 order description',
      requiredNumbersOfMovers: 1,
      rigging: false,
      toolsForDisassembly: false,
      latitude: 59.973744,
      longitude: 30.308591),
  OrderData(
      orderId: '9',
      orderTitle: '9th order title',
      orderDate: DateTime.now(),
      addresFrom: 'жилой комплекс Кантемировская 11',
      addresTo: 'улица Комсомола, 1-3АЦ',
      discription: '9 order description',
      requiredNumbersOfMovers: 2,
      rigging: true,
      toolsForDisassembly: true,
      latitude: 59.981060,
      longitude: 30.338940),
  OrderData(
      orderId: '10',
      orderTitle: '10th order title',
      orderDate: DateTime.now(),
      addresFrom: 'Торжковская улица, 15',
      addresTo: 'улица Красного Текстильщика, 9-11',
      discription: '10 order description',
      requiredNumbersOfMovers: 0,
      rigging: false,
      toolsForDisassembly: true,
      latitude: 59.991115,
      longitude: 30.318752)
];
