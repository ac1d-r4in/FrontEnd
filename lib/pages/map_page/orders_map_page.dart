import 'dart:async';

import 'package:cargo_hub/src/theme/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import 'package:gap/gap.dart';

// MapController mapController = MapController.withPosition(
//     initPosition: GeoPoint(latitude: 59.9386, longitude: 30.3141));

class MapWidgetController {
  MapController mapController = MapController.withPosition(
      initPosition: GeoPoint(latitude: 59.9386, longitude: 30.3141));
  double kilometer = 3.544e-5;
  bool isRegionChanged = false;
  bool isDataUpdated = false;
  BoundingBox previuosBoundingArea =
      BoundingBox(north: 0, east: 0, south: 0, west: 0);
  double prevNorth = 0;
  double prevSouth = 0;
  double prevWest = 0;
  double prevEast = 0;

  MapWidgetController() {
    mapController.listenerRegionIsChanging.addListener(mapPositionChanged);
    setBoundingArea();
    updateTimer();
  }

  void update() {
    if (!isDataUpdated) {
      print('Data updated ${DateTime.now()}');
      isDataUpdated = true;
    }
  }

  void updateTimer() {
    Timer.periodic(Duration(minutes: 1), (timer) {
      update();
      isDataUpdated = false;
    });
  }

  void setBoundingArea() async {
    print('setting bound');

    prevNorth = (await mapController.bounds).north;
    prevSouth = (await mapController.bounds).south;
    prevWest = (await mapController.bounds).west;
    prevEast = (await mapController.bounds).east;
    previuosBoundingArea = BoundingBox(
        north: prevNorth + kilometer,
        east: prevEast + kilometer,
        south: prevSouth - kilometer,
        west: prevWest - kilometer);
  }

  void printer() {
    Timer(const Duration(seconds: 5), () async {
      print('Hello from 5 seconds past');
      BoundingBox bounds = await mapController.bounds;
      if (bounds.north <= previuosBoundingArea.north &&
          bounds.south >= previuosBoundingArea.south &&
          bounds.west >= previuosBoundingArea.west &&
          bounds.east <= previuosBoundingArea.east) {
      } else {
        update();
        setBoundingArea();
      }
      isRegionChanged = false;
    });
  }

  void mapPositionChanged() {
    if (mapController.listenerRegionIsChanging.value != null) {
      if (!isRegionChanged) {
        isRegionChanged = true;
        printer();
      }
    }
  }
}

class OrdersMapPage extends StatelessWidget {
  const OrdersMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    //MapWidgetController controller = MapWidgetController();
    MapController controller = MapController(
      initPosition: GeoPoint(latitude: 47.4358055, longitude: 8.4737324),
      areaLimit: BoundingBox(
        east: 10.4922941,
        north: 47.8084648,
        south: 45.817995,
        west: 5.9559113,
      ),
    );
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
              height: screenHeight * 0.72,
              decoration: BoxDecoration(
                color: const Color.fromARGB(100, 53, 51, 76),
                border: Border.all(
                  color: Colors.white,
                ),
              ),
              margin: const EdgeInsets.all(10),
              child: OSMFlutter(
                  onMapIsReady: (isReady) {
                    if (isReady) {
                      controller.enableTracking();
                      controller.currentLocation();
                    }
                  },
                  controller: controller,
                  osmOption: OSMOption(
                    userTrackingOption: UserTrackingOption(
                      enableTracking: true,
                    ),
                    userLocationMarker: UserLocationMaker(
                      personMarker: MarkerIcon(
                        iconWidget: SizedBox(
                          height: 20,
                          width: 20,
                          child: Container(
                            color: Colors.black,
                          ),
                        ),
                      ),
                      directionArrowMarker: MarkerIcon(
                        iconWidget: SizedBox(
                          height: 20,
                          width: 20,
                          child: Container(
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    enableRotationByGesture: false,
                    zoomOption: ZoomOption(
                      initZoom: 12,
                      minZoomLevel: 8,
                      maxZoomLevel: 18,
                      stepZoom: 1.0,
                    ),
                  )),
            ),
          ),
          MapFilterWidget(),
          Align(
              alignment: Alignment.bottomRight,
              child: FittedBox(
                  fit: BoxFit.cover,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: BackgroundColor,
                    ),
                    margin: EdgeInsets.all(20),
                    child: IconButton(
                        onPressed: () {
                          controller.enableTracking();
                          controller.setZoom(zoomLevel: 15);
                          controller.centerMap;
                        },
                        icon: const Icon(Icons.near_me_outlined)),
                  )))
        ],
      ),
    );
  }
}

class MapWidget extends StatefulWidget {
  final MapWidgetController controller;
  const MapWidget({super.key, required this.controller});

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  @override
  Widget build(BuildContext context) {
    return OSMFlutter(
        onMapIsReady: (isReady) {
          if (isReady) {
            widget.controller.mapController.enableTracking();
            widget.controller.mapController.currentLocation();
          }
        },
        controller: widget.controller.mapController,
        osmOption: OSMOption(
          userTrackingOption: UserTrackingOption(
            enableTracking: true,
          ),
          userLocationMarker: UserLocationMaker(
            personMarker: MarkerIcon(
              iconWidget: SizedBox(
                height: 20,
                width: 20,
                child: Container(
                  color: Colors.black,
                ),
              ),
            ),
            directionArrowMarker: MarkerIcon(
              iconWidget: SizedBox(
                height: 20,
                width: 20,
                child: Container(
                  color: Colors.black,
                ),
              ),
            ),
          ),
          enableRotationByGesture: false,
          zoomOption: ZoomOption(
            initZoom: 12,
            minZoomLevel: 8,
            maxZoomLevel: 18,
            stepZoom: 1.0,
          ),
        ));
  }
}

class MapFilterWidget extends StatefulWidget {
  const MapFilterWidget({super.key});

  @override
  State<MapFilterWidget> createState() => _MapFilterWidgetState();
}

class _MapFilterWidgetState extends State<MapFilterWidget> {
  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.all(10),
      height: isExpanded ? screenHeight : 70,
      decoration: BoxDecoration(
        color: PrimaryColor,
        border: Border.all(
          color: Colors.white,
        ),
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          isExpanded
              ? Flexible(
                  child: Container(
                  color: BackgroundColor,
                ))
              : Container(),
          Container(
            alignment: Alignment.center,
            margin: EdgeInsets.all(10),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13.0), //???
                  side: const BorderSide(color: Colors.white, width: 2.0),
                ),
                backgroundColor: BackgroundColor,
              ),
              onPressed: () {
                setState(() {
                  isExpanded = !isExpanded;
                });
              },
              child: Text(
                style: const TextStyle(color: Colors.white),
                isExpanded ? "Свернуть фильтр" : "Открыть фильтр",
              ),
            ),
          ),
        ],
      ),
    );
  }
}
