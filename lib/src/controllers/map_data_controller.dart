import 'dart:async';
import 'dart:ui';
import 'package:cargo_hub/widgets/order_marker_widget.dart';
import 'package:cargo_hub/src/templates.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

//Временный класс бурно имитирующий работу с сервером и позвояляющий отображать данные о заказах
class MapDataController {
  bool isDataUpdated = false;
  VoidCallback updateMap = () {};

  int requiredNumbersOfMovers = 0;
  bool rigging = false;
  bool toolsForDisassembly = false;

  OrderMarkerWidget orderMarker = const OrderMarkerWidget(markers: []);

  List<Marker> ordersMarkers = [];
  List<OrderData> ordersData = [];

  void setFunction(VoidCallback func) {
    updateMap = func;
  }

  MapDataController() {
    update();
  }

  void updateTimer() {
    Timer.periodic(const Duration(minutes: 1), (timer) {
      update();
      updateMap;
    });
  }

  void update() {
    ordersMarkers = [];
    ordersData = [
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

    ordersData = ordersData
        .where((element) =>
            element.requiredNumbersOfMovers <= requiredNumbersOfMovers &&
            (toolsForDisassembly
                ? true
                : toolsForDisassembly == element.toolsForDisassembly) &&
            (rigging ? true : rigging == element.rigging))
        .toList();
    for (var orderData in ordersData) {
      ordersMarkers.add(Marker(
          point: LatLng(orderData.latitude, orderData.longitude),
          child: orderMarker));
    }
  }

  OrderData? orderDataByMarker(Marker toFind) {
    int orderIndex = -1;
    orderIndex = ordersMarkers.indexOf(toFind);
    if (orderIndex == -1) {
      return null;
    }
    return ordersData[orderIndex];
  }
}
