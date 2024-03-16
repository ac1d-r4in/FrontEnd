import 'dart:async';
import 'package:cargo_hub/pages/map_page/order_discription_page.dart';
import 'package:cargo_hub/widgets/order_marker_widget.dart';
import 'package:cargo_hub/widgets/user_marker_widget.dart';
import 'package:cargo_hub/src/controllers/map_data_controller.dart';
import 'package:cargo_hub/src/templates.dart';
import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_marker_cluster/flutter_map_marker_cluster.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:geolocator/geolocator.dart';

class MapWidget extends StatefulWidget {
  final MapDataController dataController;
  const MapWidget({super.key, required this.dataController});

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class UserLocationController {
  late Timer periodicUpdater;
  void Function(Position) mapCallbackUpdate;

  UserLocationController({required this.mapCallbackUpdate}) {
    checkLocationPermission();

    Geolocator.getServiceStatusStream().listen((ServiceStatus event) {
      if (event == ServiceStatus.enabled) {
        setTimer();
      } else {
        periodicUpdater.cancel();
      }
    });
    asyncInit();
  }

  Future<void> asyncInit() async {
    if (await Geolocator.isLocationServiceEnabled() == true) {
      setTimer();
    }
  }

  Future<void> checkLocationPermission() async {
    LocationPermission currentPermission = await Geolocator.checkPermission();
    if (currentPermission == LocationPermission.denied) {
      while (currentPermission != LocationPermission.whileInUse ||
          currentPermission != LocationPermission.always) {
        currentPermission = await Geolocator.requestPermission();
      }
    }
  }

  Future<void> getUserPosition() async {
    Position userPosition = await Geolocator.getCurrentPosition();
    mapCallbackUpdate(userPosition);
  }

  void setTimer() {
    periodicUpdater = Timer.periodic(const Duration(seconds: 2), (timer) {
      getUserPosition();
    });
  }
}

class _MapWidgetState extends State<MapWidget> {
  MapOptions mapWidgetOptions = const MapOptions(
      minZoom: 8,
      maxZoom: 18,
      initialCenter: LatLng(59.9386, 30.3141),
      initialZoom: 9.2,
      interactionOptions: InteractionOptions(
        flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
      ));

  MapController mapController = MapController();

  Marker userMarker = const Marker(
      point: LatLng(0, 0),
      child: Icon(
        Icons.local_shipping_outlined,
        size: 48,
        color: Color(0xFF6BB1AD),
      ));

  late UserLocationController userLocationController;

  @override
  void initState() {
    widget.dataController.setFunction(() {
      setState(() {});
    });

    userLocationController =
        UserLocationController(mapCallbackUpdate: updateUserMarker);

    super.initState();
  }

  void updateUserMarker(Position currentPosition) {
    setState(() {
      userMarker = Marker(
          point: LatLng(currentPosition.latitude, currentPosition.longitude),
          child: const UserMarkerWidget());
    });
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
                          pageBuilder: (_, __, ___) => OrderDiscriptionPage(
                              selectedOrder: selectedOrder),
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
                return OrderMarkerWidget(markers: markers);
              }),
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
    await Geolocator.getCurrentPosition().then((userLocation) {
      mapController.move(
          LatLng(userLocation.latitude, userLocation.longitude), 16);
    });
  }
}
