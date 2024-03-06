import 'package:flutter/material.dart';

class UserMarkerWidget extends StatelessWidget {
  const UserMarkerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Positioned.fill(
          child: Container(
            padding:
                const EdgeInsets.only(left: 0, right: 0, bottom: 2, top: 0),
            margin: const EdgeInsets.only(
                left: 4.5,
                right: 5,
                bottom: 6,
                top: 6), // Modify this till it fills the color properly
            color: Colors.cyan[300],
            child: const Text(
              'SL',
              textAlign: TextAlign.justify,
              style: TextStyle(fontFamily: 'Magnolia', color: Colors.black),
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
    );
  }
}
