import 'dart:async';
import 'package:cargo_hub/pages/map_page/order_discription_page.dart';
import 'package:cargo_hub/pages/widgets/user_marker_widget.dart';
import 'package:cargo_hub/src/controllers/map_data_controller.dart';
import 'package:cargo_hub/src/templates.dart';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_marker_cluster/flutter_map_marker_cluster.dart';
import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';
import 'package:url_launcher/url_launcher.dart';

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

  //Контроллер самой карты из либы карты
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

  //Инициализация виджета карты
  @override
  void initState() {
    //Добавляем в наш контроллер коллбэк функцию с методом задания состояния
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
            child: const UserMarkerWidget());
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
              OrderData? selectedOrder =
                  widget.dataController.orderDataByMarker(marker);
              if (selectedOrder != null) {
                Navigator.push(
                    context,
                    PageRouteBuilder(
                        pageBuilder: (_, __, ___) =>
                            OrderDiscriptionPage(selectedOrder: selectedOrder),
                        transitionDuration: const Duration(milliseconds: 500),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                          const begin = Offset(0.0, 1.0);
                          const end = Offset.zero;
                          const curve = Curves.easeInOutCubic;

                          final tween = Tween(begin: begin, end: end);
                          final curvedAnimation = CurvedAnimation(
                            parent: animation,
                            curve: curve,
                          );

                          return SlideTransition(
                            position: tween.animate(curvedAnimation),
                            child: child,
                          );
                        }));
              }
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
