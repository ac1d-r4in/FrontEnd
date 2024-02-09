import 'dart:async';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_marker_cluster/flutter_map_marker_cluster.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';
import 'package:url_launcher/url_launcher.dart';

class Data {}

// class MapWidgetController {
//   MapController mapController = MapController();
//   double kilometer = 0.015625;
//   bool isRegionChanged = false;
//   bool isDataUpdated = false;
//   Location location = Location();

//   MapOptions mapWidgetOptions = const MapOptions(
//       minZoom: 8,
//       maxZoom: 18,
//       initialCenter: LatLng(59.9386, 30.3141),
//       initialZoom: 9.2,
//       interactionOptions: InteractionOptions(
//         flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
//       ));

//   LatLngBounds previuosBoundingArea = LatLngBounds(LatLng(0, 0), LatLng(0, 0));
//   LatLngBounds currentBoundingArea = LatLngBounds(LatLng(0, 0), LatLng(0, 0));

//   Stream<MapEvent> mapEventStream = const Stream.empty();
//   late StreamSubscription<LocationData> positionStream;

//   Marker userMarker = Marker(
//       point: LatLng(59.9386, 30.3141),
//       child: Icon(
//         Icons.verified_user,
//         size: 20,
//       ));

//   MarkerLayer markerLayer = MarkerLayer(markers: []);

//   MapWidgetController() {
//     mapEventStream = mapController.mapEventStream;

//     mapEventStream.listen(
//       (mapEvent) {
//         if (mapEvent is MapEventMoveEnd) {
//           checkBoundingArea();
//         }
//       },
//     );

//     markerLayer = MarkerLayer(markers: [userMarker]);

//     getLocationEnabled();
//     getLocationPermission();

//     positionStream =
//         location.onLocationChanged.listen((LocationData currentLocation) {
//       // Use current location
//       print('geolocation changed');
//       userMarker = Marker(
//           point: LatLng(currentLocation.latitude!, currentLocation.longitude!),
//           child: const Icon(
//             Icons.verified_user,
//             size: 20,
//           ));
//     });
//   }

//   Future<void> getLocationEnabled() async {
//     bool serviceEnabled;
//     serviceEnabled = await location.serviceEnabled();
//     if (!serviceEnabled) {
//       serviceEnabled = await location.requestService();
//       if (!serviceEnabled) {
//         return;
//       }
//     }
//   }

//   Future<void> getLocationPermission() async {
//     PermissionStatus permissionGranted = await location.hasPermission();
//     if (permissionGranted == PermissionStatus.denied) {
//       permissionGranted = await location.requestPermission();
//       if (permissionGranted != PermissionStatus.granted) {
//         return;
//       }
//     }
//   }

//   void checkBoundingArea() {
//     currentBoundingArea = mapController.camera.visibleBounds;
//     if (currentBoundingArea.north <= previuosBoundingArea.north &&
//         currentBoundingArea.south >= previuosBoundingArea.south &&
//         currentBoundingArea.west >= previuosBoundingArea.west &&
//         currentBoundingArea.east <= previuosBoundingArea.east) {
//       print('Still in area ${DateTime.now()}');
//     } else {
//       setBoundingArea();
//     }
//     print('hello');
//   }

//   void update() {
//     if (!isDataUpdated) {
//       print('Data updated ${DateTime.now()}');
//       isDataUpdated = true;
//     }
//   }

//   void updateTimer() {
//     // Timer.periodic(Duration(minutes: 1), (timer) {
//     //   update();
//     //   isDataUpdated = false;
//     // });
//   }

//   void setBoundingArea() async {
//     print('setting bound');

//     previuosBoundingArea = LatLngBounds(
//         LatLng(currentBoundingArea.north + kilometer,
//             currentBoundingArea.west - kilometer),
//         LatLng(currentBoundingArea.south - kilometer,
//             currentBoundingArea.east + kilometer));
//   }

//   void printer() {
//     // Timer(const Duration(seconds: 5), () async {
//     //   print('Hello from 5 seconds past');
//     //   BoundingBox bounds = await mapController.bounds;
//     //   if (bounds.north <= previuosBoundingArea.north &&
//     //       bounds.south >= previuosBoundingArea.south &&
//     //       bounds.west >= previuosBoundingArea.west &&
//     //       bounds.east <= previuosBoundingArea.east) {
//     //   } else {
//     //     update();
//     //     setBoundingArea();
//     //   }
//     //   isRegionChanged = false;
//     // });
//   }

//   void mapPositionChanged() {
//     // if (mapController.listenerRegionIsChanging.value != null) {
//     //   if (!isRegionChanged) {
//     //     isRegionChanged = true;
//     //     printer();
//     //   }
//     // }
//   }
// }

class OrdersMapPage extends StatelessWidget {
  const OrdersMapPage({super.key});

  //static final MapWidgetController mapWidgetController = MapWidgetController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          toolbarHeight: appBarHeight,
          title: Text('Карта заказов'),
        ),
        body: Stack(
          children: [
            Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  margin: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white,
                    ),
                  ),
                  child: MapWidget(
                      //mapWidgetController: mapWidgetController,
                      ),
                )),
            Align(
              alignment: Alignment.topRight,
              child: MapFilterWidget(),
            )
          ],
        ));
  }
}

class MapWidget extends StatefulWidget {
  //final MapWidgetController mapWidgetController;
  const MapWidget({super.key});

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

  late List<Marker> orders;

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

  //Инициализация виджета карты
  @override
  void initState() {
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

    orders = [
      Marker(point: LatLng(59.933719, 30.276317), child: orderMarker),
      Marker(point: LatLng(59.939955, 30.299503), child: orderMarker),
      Marker(point: LatLng(59.924623, 30.341334), child: orderMarker),
      Marker(point: LatLng(59.955273, 30.386893), child: orderMarker),
      Marker(point: LatLng(59.981666, 30.315554), child: orderMarker),
      Marker(point: LatLng(60.006383, 30.273972), child: orderMarker),
      Marker(point: LatLng(59.979681, 30.208539), child: orderMarker),
    ];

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
            onMarkerTap: (p0) {
              print('marker taped');
            },
            maxClusterRadius: 60,
            size: const Size(40, 40),
            markers: orders,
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
                      // padding: const EdgeInsets.only(
                      //     left: 26, right: 0, bottom: 0, top: 0),
                      margin: const EdgeInsets.only(
                          left: 6, right: 10, bottom: 10, top: 6),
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
  const MapFilterWidget({super.key});

  @override
  State<MapFilterWidget> createState() => _MapFilterWidgetState();
}

class _MapFilterWidgetState extends State<MapFilterWidget> {
  bool isExpanded = false;
  bool isVisible = false;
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
                          margin:
                              EdgeInsets.only(top: 50, left: 10, bottom: 20),
                          child: Text(
                            'Количество грузчиков',
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                        ),
                        Container(
                          margin:
                              EdgeInsets.only(top: 50, right: 10, bottom: 20),
                          child: DropdownButton(
                            dropdownColor: Colors.white,
                            items: const [
                              DropdownMenuItem(
                                  child: Text(
                                    'Без грузчиков',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 15),
                                  ),
                                  value: 0),
                              DropdownMenuItem(
                                  child: Text(
                                    '1 грузчик',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 15),
                                  ),
                                  value: 1),
                              DropdownMenuItem(
                                  child: Text(
                                    '2 грузчика',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 15),
                                  ),
                                  value: 2)
                            ],
                            onChanged: (_) {},
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          margin:
                              EdgeInsets.only(top: 20, left: 10, bottom: 20),
                          child: Text(
                            'Разборка',
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                        ),
                        Container(
                          margin:
                              EdgeInsets.only(top: 20, right: 10, bottom: 20),
                          child: DropdownButton(
                            dropdownColor: Colors.white,
                            items: const [
                              DropdownMenuItem(
                                  child: Text(
                                    'Есть',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 15),
                                  ),
                                  value: true),
                              DropdownMenuItem(
                                  child: Text(
                                    'Нет',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 15),
                                  ),
                                  value: false)
                            ],
                            onChanged: (_) {},
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          margin:
                              EdgeInsets.only(top: 20, left: 10, bottom: 20),
                          child: Text(
                            'Такелаж',
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                        ),
                        Container(
                          margin:
                              EdgeInsets.only(top: 20, right: 10, bottom: 20),
                          child: DropdownButton(
                            dropdownColor: Colors.white,
                            items: const [
                              DropdownMenuItem(
                                child: Text(
                                  'Да',
                                  style: TextStyle(
                                      color: Colors.black, fontSize: 15),
                                ),
                                value: true,
                              ),
                              DropdownMenuItem(
                                  child: Text(
                                    'Не да',
                                    style: TextStyle(
                                        color: Colors.black, fontSize: 15),
                                  ),
                                  value: false)
                            ],
                            onChanged: (_) {},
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
