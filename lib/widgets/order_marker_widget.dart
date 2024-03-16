import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

class OrderMarkerWidget extends StatelessWidget {
  final List<Marker> markers;
  const OrderMarkerWidget({super.key, required this.markers});

  @override
  Widget build(BuildContext context) {
    bool isClaster = markers.isNotEmpty;
    return Stack(
      children: <Widget>[
        if (isClaster)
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
            margin: isClaster
                ? const EdgeInsets.only(left: 6, right: 18, bottom: 18, top: 6)
                : const EdgeInsets.only(left: 6, right: 0, bottom: 0, top: 6),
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
  }
}
