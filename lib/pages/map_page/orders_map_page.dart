import 'dart:async';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_marker_cluster/flutter_map_marker_cluster.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';
import 'package:url_launcher/url_launcher.dart';

class OrderData {
  String orderId;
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

class MapDataController {
  bool isDataUpdated = false;
  VoidCallback updateMap = () {};
  void setFunction(VoidCallback func) {
    updateMap = func;
  }

  int requiredNumbersOfMovers = 0;
  bool rigging = false;
  bool toolsForDisassembly = false;

  Widget orderMarker = Stack(
    children: <Widget>[
      Positioned.fill(
        child: Container(
          margin: const EdgeInsets.only(
              left: 6,
              right: 0,
              bottom: 0,
              top: 6), // Modify this till it fills the color properly
          color: Colors.cyan[200],
        ),
      ),
      const Icon(
        Icons.unarchive_outlined,
        size: 36,
        color: Color(0xFF0B1413),
        fill: 1,
      )
    ],
  );

  List<Marker> ordersMarkers = [];
  List<OrderData> ordersData = [];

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
    print(ordersData.length);
    print('Data updated ${DateTime.now()}');
  }

  void orderDataByMarker(Marker toFind) {
    int orderIndex = -1;
    orderIndex = ordersMarkers.indexOf(toFind);
    if (orderIndex == -1) {
      print('Order doesn\'t found');
      return;
    }
    print(
        'Orders data: ID of order is ${ordersData.elementAt(orderIndex).orderId}');
  }
}

class OrdersMapPage extends StatelessWidget {
  const OrdersMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    final MapDataController dataController = MapDataController();
    return Scaffold(
        appBar: AppBar(
          toolbarHeight: appBarHeight,
          title: const Text('Карта заказов'),
        ),
        body: Stack(
          children: [
            Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white,
                    ),
                  ),
                  child: MapWidget(
                    dataController: dataController,
                  ),
                )),
            Align(
              alignment: Alignment.topRight,
              child: MapFilterWidget(
                dataController: dataController,
              ),
            )
          ],
        ));
  }
}

class MapWidget extends StatefulWidget {
  final MapDataController dataController;
  const MapWidget({super.key, required this.dataController});

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  //Опции карты
  MapOptions mapWidgetOptions = const MapOptions(
      minZoom: 8,
      maxZoom: 18,
      initialCenter: LatLng(59.9386, 30.3141),
      initialZoom: 9.2,
      interactionOptions: InteractionOptions(
        flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
      ));

  //Контроллер карты
  MapController mapController = MapController();

  //Маркер пользователя
  Marker userMarker = const Marker(
      point: LatLng(0, 0),
      child: Icon(
        Icons.local_shipping_outlined,
        size: 48,
        color: Color(0xFF6BB1AD),
      ));

  //Поток изменения позиции пользователя
  late StreamSubscription<LocationData> positionStream;

  //Геолоктор
  Location location = Location();

  late List<Marker> orders = [];

  Widget orderMarker = Stack(
    children: <Widget>[
      Positioned.fill(
        child: Container(
          margin: const EdgeInsets.only(
              left: 6,
              right: 0,
              bottom: 0,
              top: 6), // Modify this till it fills the color properly
          color: Colors.cyan[200],
        ),
      ),
      const Icon(
        Icons.unarchive_outlined,
        size: 36,
        color: Color(0xFF0B1413),
        fill: 1,
      )
    ],
  );

  // DataController dataController = DataController();
  //Инициализация виджета карты
  @override
  void initState() {
    widget.dataController.setFunction(() {
      setState(() {});
    });

    //Запрашиваем разрешение если надо
    getLocationPermission();

    //Запрашиваем включение местоположения если выключено
    getLocationEnabled();

    //Слушаем изменение позиции, если позиция изменилась, то изменяем координаты маркера пользователя
    positionStream =
        location.onLocationChanged.listen((LocationData currentLocation) {
      //Для отображения маркера с новыми данными вызываем setstate
      setState(() {
        userMarker = Marker(
            point:
                LatLng(currentLocation.latitude!, currentLocation.longitude!),
            child: Stack(
              children: <Widget>[
                Positioned.fill(
                  child: Container(
                    padding: const EdgeInsets.only(
                        left: 0, right: 0, bottom: 2, top: 0),
                    margin: const EdgeInsets.only(
                        left: 4.5,
                        right: 5,
                        bottom: 6,
                        top: 6), // Modify this till it fills the color properly
                    color: Colors.cyan[300],
                    child: const Text(
                      'SL',
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                          fontFamily: 'Magnolia', color: Colors.black),
                    ), // Color
                  ),
                ),
                const Icon(
                  Icons.local_shipping_outlined,
                  size: 36,
                  color: Color(0xFF0B1413),
                  fill: 1,
                )
              ],
            ));
      });
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      mapController: mapController,
      options: mapWidgetOptions,
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.app',
        ),
        MarkerClusterLayerWidget(
          options: MarkerClusterLayerOptions(
            onMarkerTap: (marker) {
              widget.dataController.orderDataByMarker(marker);
            },
            maxClusterRadius: 60,
            size: const Size(48, 48),
            markers: widget.dataController.ordersMarkers,
            builder: (context, markers) {
              return Stack(
                children: <Widget>[
                  Positioned(
                    left: 31,
                    bottom: 24,
                    child: Text(
                      markers.length.toString(),
                      style: const TextStyle(
                          color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      alignment: Alignment.topRight,
                      margin: const EdgeInsets.only(
                          left: 6, right: 18, bottom: 18, top: 6),
                      color: Colors.cyan[200],
                      // Color
                    ),
                  ),
                  const Icon(
                    Icons.unarchive_outlined,
                    size: 36,
                    color: Color(0xFF0B1413),
                    fill: 1,
                  )
                ],
              );
            },
          ),
        ),
        MarkerLayer(markers: [userMarker]),
        RichAttributionWidget(
          alignment: AttributionAlignment.bottomLeft,
          attributions: [
            TextSourceAttribution(
              'OpenStreetMap contributors',
              onTap: () =>
                  launchUrl(Uri.parse('https://openstreetmap.org/copyright')),
            ),
          ],
        ),
        Align(
            alignment: Alignment.bottomRight,
            child: FittedBox(
                fit: BoxFit.cover,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: BackgroundColor,
                  ),
                  margin: const EdgeInsets.all(20),
                  child: IconButton(
                    onPressed: () async {
                      await goToUserLocation();
                    },
                    icon: const Icon(Icons.near_me_outlined),
                    iconSize: 30,
                  ),
                )))
      ],
    );
  }

  Future<void> goToUserLocation() async {
    await location.getLocation().then((userLocation) {
      mapController.move(
          LatLng(userLocation.latitude!, userLocation.longitude!), 16);
    });
  }

  Future<void> getLocationEnabled() async {
    await location.serviceEnabled();
  }

  Future<void> getLocationPermission() async {
    PermissionStatus currentPermission = await location.hasPermission();
    if (currentPermission == PermissionStatus.denied) {
      while (currentPermission != PermissionStatus.granted ||
          currentPermission != PermissionStatus.grantedLimited) {
        currentPermission = await location.requestPermission();
      }
    }
  }
}

class MapFilterWidget extends StatefulWidget {
  final MapDataController dataController;
  const MapFilterWidget({super.key, required this.dataController});

  @override
  State<MapFilterWidget> createState() => _MapFilterWidgetState();
}

class _MapFilterWidgetState extends State<MapFilterWidget> {
  bool isExpanded = false;
  bool isVisible = false;

  int howManyMovers = 0;
  bool toolsForDisassembly = false;
  bool rigging = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.all(20),
      height: isExpanded ? 300 : 50,
      width: isExpanded ? screenWidth : 50,
      decoration: BoxDecoration(
        color: PrimaryColor,
        border: Border.all(
          color: Colors.white,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Stack(
        children: [
          Align(
              alignment: Alignment.topRight,
              child: SizedBox(
                  height: 50,
                  width: 50,
                  child: IconButton(
                    icon: isExpanded
                        ? Icon(
                            Icons.check_outlined,
                            size: 30,
                            color: BackgroundColor,
                          )
                        : Icon(
                            Icons.tune_outlined,
                            size: 30,
                            color: BackgroundColor,
                          ),
                    onPressed: () {
                      setState(() {
                        isExpanded = !isExpanded;
                        if (!isExpanded) {
                          widget.dataController.update();
                          widget.dataController.updateMap();
                        }
                      });
                    },
                  ))),
          if (isExpanded)
            Visibility(
                visible: isVisible,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(
                              top: 50, left: 10, bottom: 20),
                          child: const Text(
                            'Количество грузчиков',
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(
                              top: 50, right: 10, bottom: 20),
                          child: DropdownButton(
                            value: howManyMovers,
                            dropdownColor: Colors.white,
                            items: const [
                              DropdownMenuItem(
                                  value: 0,
                                  child: Text(
                                    'Без грузчиков',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 15),
                                  )),
                              DropdownMenuItem(
                                  value: 1,
                                  child: Text(
                                    '1 грузчик',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 15),
                                  )),
                              DropdownMenuItem(
                                  value: 2,
                                  child: Text(
                                    '2 грузчика',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 15),
                                  ))
                            ],
                            onChanged: (value) {
                              setState(() {
                                howManyMovers = value!;
                                widget.dataController.requiredNumbersOfMovers =
                                    howManyMovers;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(
                              top: 20, left: 10, bottom: 20),
                          child: const Text(
                            'Разборка',
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(
                              top: 20, right: 10, bottom: 20),
                          child: DropdownButton(
                            value: toolsForDisassembly,
                            dropdownColor: Colors.white,
                            items: const [
                              DropdownMenuItem(
                                  value: true,
                                  child: Text(
                                    'Есть',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 15),
                                  )),
                              DropdownMenuItem(
                                  value: false,
                                  child: Text(
                                    'Нет',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 15),
                                  ))
                            ],
                            onChanged: (value) {
                              setState(() {
                                toolsForDisassembly = value!;
                                widget.dataController.toolsForDisassembly =
                                    toolsForDisassembly;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(
                              top: 20, left: 10, bottom: 20),
                          child: const Text(
                            'Такелаж',
                            style: TextStyle(
                                color: Colors.black,
                                fontSize: 15,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(
                              top: 20, right: 10, bottom: 20),
                          child: DropdownButton(
                            value: rigging,
                            dropdownColor: Colors.white,
                            items: const [
                              DropdownMenuItem(
                                value: true,
                                child: Text(
                                  'Да',
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 15),
                                ),
                              ),
                              DropdownMenuItem(
                                  value: false,
                                  child: Text(
                                    'Нет',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 15),
                                  ))
                            ],
                            onChanged: (value) {
                              setState(() {
                                rigging = value!;
                                widget.dataController.rigging = rigging;
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ))
        ],
      ),
      onEnd: () {
        setState(() {
          isVisible = !isVisible;
        });
      },
    );
  }
}
